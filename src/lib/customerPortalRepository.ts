import crypto from "node:crypto";
import nodemailer from "nodemailer";
import type { PoolClient } from "pg";
import { makeId, pool, query, toTextArray } from "@/lib/db";

export type CustomerIdentity = {
  customer_id: string;
  customer_code: string | null;
  full_name: string;
  email_on_file: string;
};

export type CustomerSession = {
  id: string;
  customer_id: string;
  token: string;
  csrfToken: string;
  full_name: string;
  customer_code: string | null;
};

type OtpRecord = {
  id: string;
  customer_id: string;
  code_hash: string;
  attempts: number;
  max_attempts: number;
  expires_at: string;
  consumed_at: string | null;
};

type CustomerSessionRow = {
  id: string;
  customer_id: string;
  token_hash: string;
  csrf_token_hash: string;
  expires_at: string;
  revoked_at: string | null;
  full_name: string;
  customer_code: string | null;
};

type CustomerProfileRow = {
  customer_id: string;
  full_name: string | null;
  preferred_name: string | null;
  date_of_birth: string | null;
  gender: string | null;
  country_of_residence: string | null;
  nationality: string | null;
  city: string | null;
  contact_phone: string | null;
  current_title: string | null;
  current_employer: string | null;
  field_of_expertise: string | null;
  years_experience: number | null;
  professional_summary: string | null;
  highest_degree: string | null;
  field_of_study: string | null;
  institution: string | null;
  graduation_year: number | null;
  linkedin_url: string | null;
  personal_website: string | null;
  scholar_url: string | null;
  orcid: string | null;
  github_url: string | null;
  other_url: string | null;
  areas_of_expertise: string[];
  achievements_summary: string | null;
  completeness: number;
  updated_at: string;
};

export class CustomerPortalError extends Error {
  status: number;

  constructor(message: string, status = 400) {
    super(message);
    this.status = status;
  }
}

const identifyRateLimits = new Map<string, { count: number; resetAt: number }>();
const verifyRateLimits = new Map<string, { count: number; resetAt: number }>();

const identityMethods = new Set(["customer_id", "email"]);
const profileSectionFields: Record<string, string[]> = {
  personal: [
    "preferred_name",
    "date_of_birth",
    "gender",
    "country_of_residence",
    "nationality",
    "city",
    "contact_phone",
  ],
  professional: [
    "current_title",
    "current_employer",
    "field_of_expertise",
    "years_experience",
    "professional_summary",
  ],
  education: ["highest_degree", "field_of_study", "institution", "graduation_year"],
  online: ["linkedin_url", "personal_website", "scholar_url", "orcid", "github_url", "other_url"],
  expertise: ["areas_of_expertise", "achievements_summary"],
};

const completenessFields = [
  "full_name",
  "preferred_name",
  "country_of_residence",
  "city",
  "contact_phone",
  "current_title",
  "current_employer",
  "field_of_expertise",
  "years_experience",
  "professional_summary",
  "highest_degree",
  "field_of_study",
  "institution",
  "graduation_year",
  "linkedin_url",
  "areas_of_expertise",
  "achievements_summary",
];

function secret() {
  return (
    process.env.CUSTOMER_PORTAL_SECRET ||
    process.env.AUTH_SESSION_SECRET ||
    process.env.SESSION_SECRET ||
    "setu-customer-local-dev-secret"
  );
}

function hmac(value: string) {
  return crypto.createHmac("sha256", secret()).update(value).digest("hex");
}

function randomToken(bytes = 24) {
  return crypto.randomBytes(bytes).toString("base64url");
}

async function readSavedOtpEmailSettings() {
  const settingsPath =
    process.env.EMAIL_SETTINGS_PATH?.trim() || "server/credentials/email-settings.json";
  try {
    const { readFile } = await import("node:fs/promises");
    const parsed = JSON.parse(await readFile(settingsPath, "utf8"));
    return parsed.channels?.otp ?? {};
  } catch {
    return {};
  }
}

async function getOtpEmailConfig() {
  const saved = await readSavedOtpEmailSettings();
  const config = {
    host: process.env.OTP_SMTP_HOST?.trim() || "",
    port: process.env.OTP_SMTP_PORT?.trim() || "",
    secure: String(process.env.OTP_SMTP_SECURE || "").toLowerCase() === "true",
    user: process.env.OTP_SMTP_USER?.trim() || "",
    password: process.env.OTP_SMTP_PASS || "",
    from: process.env.OTP_SMTP_FROM?.trim() || "",
    ...saved,
  };
  config.secure = Boolean(
    saved.updatedAt ? saved.secure : String(process.env.OTP_SMTP_SECURE || "").toLowerCase() === "true",
  );

  if (!config.host || !config.port || !config.user || !config.password || !config.from) {
    throw new Error("OTP email is not configured.");
  }

  return config;
}

async function sendCustomerOtpEmail({ to, code }: { to: string; code: string }) {
  const config = await getOtpEmailConfig();
  const user = String(config.user || "").trim();
  const password = String(config.password || "").trim();
  const transporter = nodemailer.createTransport({
    host: String(config.host || "").trim(),
    port: Number(config.port),
    secure: Boolean(config.secure),
    auth: {
      user,
      pass: user.toLowerCase().endsWith("@gmail.com") ? password.replace(/\s+/g, "") : password,
    },
  });

  await transporter.sendMail({
    from: String(config.from || "").trim(),
    to,
    subject: "Setu Customer login code",
    text: `Your Setu Customer login code is ${code}. It expires in 10 minutes. If this was not you, ignore this email.`,
    html: `<p>Your Setu Customer login code is <strong>${code}</strong>.</p><p>It expires in 10 minutes. If this was not you, ignore this email.</p>`,
  });
}

function normalizeEmail(value: unknown) {
  return String(value ?? "").trim().toLowerCase();
}

function cleanText(value: unknown, max = 240) {
  return String(value ?? "").replace(/\s+/g, " ").trim().slice(0, max);
}

function nullableText(value: unknown, max = 240) {
  const text = cleanText(value, max);
  return text || null;
}

function cleanUrl(value: unknown) {
  const text = cleanText(value, 500);
  if (!text) return null;
  try {
    const url = new URL(text);
    if (!["http:", "https:"].includes(url.protocol)) {
      throw new Error("Unsupported protocol");
    }
    return url.toString();
  } catch {
    throw new CustomerPortalError("Enter a valid website URL beginning with http:// or https://.", 422);
  }
}

function cleanYear(value: unknown) {
  if (value === null || value === undefined || value === "") return null;
  const year = Number(value);
  const currentYear = new Date().getFullYear() + 8;
  if (!Number.isInteger(year) || year < 1940 || year > currentYear) {
    throw new CustomerPortalError("Enter a valid year.", 422);
  }
  return year;
}

function cleanNonNegativeInt(value: unknown, max = 80) {
  if (value === null || value === undefined || value === "") return null;
  const parsed = Number(value);
  if (!Number.isInteger(parsed) || parsed < 0 || parsed > max) {
    throw new CustomerPortalError("Enter a valid whole number.", 422);
  }
  return parsed;
}

function cleanDate(value: unknown) {
  const text = cleanText(value, 40);
  if (!text) return null;
  if (!/^\d{4}-\d{2}-\d{2}$/.test(text)) {
    throw new CustomerPortalError("Use a valid date.", 422);
  }
  return text;
}

function cleanProfileValue(field: string, value: unknown) {
  if (field === "years_experience") return cleanNonNegativeInt(value);
  if (field === "graduation_year") return cleanYear(value);
  if (field === "date_of_birth") return cleanDate(value);
  if (field.endsWith("_url") || field === "linkedin_url" || field === "github_url" || field === "scholar_url") {
    return cleanUrl(value);
  }
  if (field === "areas_of_expertise") return toTextArray(value).slice(0, 12).map((item) => item.slice(0, 80));
  if (field === "professional_summary" || field === "achievements_summary") return nullableText(value, 1800);
  return nullableText(value, 180);
}

function calculateCompleteness(profile: Record<string, unknown>) {
  const completeCount = completenessFields.filter((field) => {
    const value = profile[field];
    if (Array.isArray(value)) return value.length > 0;
    return value !== null && value !== undefined && value !== "";
  }).length;
  return Math.round((completeCount / completenessFields.length) * 100);
}

function signPreAuth(otpId: string) {
  return `${otpId}.${hmac(`preauth:${otpId}`)}`;
}

export function parsePreAuthCookie(value?: string | null) {
  const [otpId, signature] = String(value ?? "").split(".");
  if (!otpId || !signature) return null;
  const expected = hmac(`preauth:${otpId}`);
  const actual = Buffer.from(signature);
  const wanted = Buffer.from(expected);
  if (actual.length !== wanted.length || !crypto.timingSafeEqual(actual, wanted)) return null;
  return otpId;
}

export function parseSessionCookie(value?: string | null) {
  const [id, token, csrfToken] = String(value ?? "").split(".");
  if (!id || !token || !csrfToken) return null;
  return { id, token, csrfToken };
}

export function makeSessionCookieValue(session: CustomerSession) {
  return `${session.id}.${session.token}.${session.csrfToken}`;
}

function rateLimit(map: Map<string, { count: number; resetAt: number }>, key: string, max: number, windowMs: number) {
  const now = Date.now();
  const current = map.get(key) ?? { count: 0, resetAt: now + windowMs };
  if (current.resetAt <= now) {
    current.count = 0;
    current.resetAt = now + windowMs;
  }
  current.count += 1;
  map.set(key, current);
  if (current.count > max) {
    throw new CustomerPortalError("Too many attempts. Please wait and try again.", 429);
  }
}

export async function resolveFinanceCustomerIdentity(method: string, value: string): Promise<CustomerIdentity | null> {
  const normalizedMethod = cleanText(method, 40);
  const rawValue = cleanText(value, 320);
  if (!identityMethods.has(normalizedMethod) || !rawValue) return null;

  if (normalizedMethod === "email") {
    const rows = await query<CustomerIdentity>(
      `WITH matched_customers AS (
         SELECT DISTINCT c.id
         FROM customers c
         JOIN customer_emails ce ON ce.customer_id = c.id
         WHERE ce.normalized_email = $1 OR lower(ce.email) = $1
       ),
       primary_email AS (
         SELECT DISTINCT ON (ce.customer_id)
           ce.customer_id,
           ce.email
         FROM customer_emails ce
         JOIN matched_customers mc ON mc.id = ce.customer_id
         ORDER BY ce.customer_id, ce.is_primary DESC, ce.created_at ASC, ce.id ASC
       )
       SELECT
         c.id AS customer_id,
         c.customer_code,
         c.full_name,
         COALESCE(pe.email, '') AS email_on_file
       FROM matched_customers mc
       JOIN customers c ON c.id = mc.id
       JOIN primary_email pe ON pe.customer_id = c.id`,
      [normalizeEmail(rawValue)],
    );
    return rows.length === 1 && rows[0].email_on_file ? rows[0] : null;
  }

  const rows = await query<CustomerIdentity>(
    `WITH matched_customer AS (
       SELECT c.id, c.customer_code, c.full_name
       FROM customers c
       WHERE lower(c.id) = lower($1) OR lower(COALESCE(c.customer_code, '')) = lower($1)
       LIMIT 2
     ),
     primary_email AS (
       SELECT DISTINCT ON (ce.customer_id)
         ce.customer_id,
         ce.email
       FROM customer_emails ce
       JOIN matched_customer mc ON mc.id = ce.customer_id
       ORDER BY ce.customer_id, ce.is_primary DESC, ce.created_at ASC, ce.id ASC
     )
     SELECT
       mc.id AS customer_id,
       mc.customer_code,
       mc.full_name,
       COALESCE(pe.email, '') AS email_on_file
     FROM matched_customer mc
     LEFT JOIN primary_email pe ON pe.customer_id = mc.id`,
    [rawValue],
  );
  return rows.length === 1 && rows[0].email_on_file ? rows[0] : null;
}

async function ensureProfile(customerId: string, client?: PoolClient) {
  await query(
    `INSERT INTO customer_profile (customer_id, full_name, completeness, updated_at)
     SELECT id, full_name, 6, NOW()
     FROM customers
     WHERE id = $1
     ON CONFLICT (customer_id) DO NOTHING`,
    [customerId],
    client,
  );
}

async function auditCustomerAction(customerId: string, section: string, action: string, client?: PoolClient) {
  await query(
    `INSERT INTO customer_profile_audit (id, customer_id, section, action)
     VALUES ($1, $2, $3, $4)`,
    [makeId("cpa"), customerId, section, action],
    client,
  );
}

async function createOtp(customerId: string, code: string, client?: PoolClient) {
  const id = makeId("cotp");
  await query(
    `INSERT INTO customer_otp (id, customer_id, code_hash, expires_at)
     VALUES ($1, $2, $3, NOW() + interval '10 minutes')`,
    [id, customerId, hmac(`otp:${id}:${code}`)],
    client,
  );
  return id;
}

export async function identifyCustomer(payload: {
  method: string;
  value: string;
  ipKey?: string;
}) {
  const method = cleanText(payload.method, 40);
  const value = cleanText(payload.value, 320);
  rateLimit(identifyRateLimits, `${payload.ipKey ?? "local"}:${method}:${value.toLowerCase()}`, 5, 60 * 60 * 1000);

  const identity = await resolveFinanceCustomerIdentity(method, value);
  if (!identity) {
    return { status: "otp_sent_if_match" as const, preAuthCookie: null };
  }

  const code = String(crypto.randomInt(0, 1_000_000)).padStart(6, "0");
  const otpId = await createOtp(identity.customer_id, code);

  try {
    await sendCustomerOtpEmail({ to: identity.email_on_file, code });
  } catch (error) {
    console.info(
      `[setu customer] OTP for ${identity.customer_id} (${identity.customer_code ?? "no-code"}): ${code}`,
    );
    console.warn("[setu customer] OTP email was not delivered by SMTP; code logged for local verification.", error);
  }

  return {
    status: "otp_sent_if_match" as const,
    preAuthCookie: signPreAuth(otpId),
  };
}

export async function verifyCustomerOtp(otpId: string, otp: string, ipKey?: string) {
  const code = cleanText(otp, 16);
  rateLimit(verifyRateLimits, `${ipKey ?? "local"}:${otpId}`, 8, 10 * 60 * 1000);
  if (!/^\d{6}$/.test(code)) {
    throw new CustomerPortalError("Enter the 6-digit code sent to your email on file.", 422);
  }

  const client = await pool.connect();
  try {
    await client.query("BEGIN");
    const rows = await query<OtpRecord>(
      `SELECT *
       FROM customer_otp
       WHERE id = $1
       FOR UPDATE`,
      [otpId],
      client,
    );
    const record = rows[0];
    if (!record || record.consumed_at || new Date(record.expires_at).getTime() <= Date.now()) {
      throw new CustomerPortalError("The code is invalid or expired.", 401);
    }
    if (record.attempts >= record.max_attempts) {
      throw new CustomerPortalError("The code is invalid or expired.", 401);
    }

    const expected = Buffer.from(record.code_hash);
    const actual = Buffer.from(hmac(`otp:${otpId}:${code}`));
    const valid = expected.length === actual.length && crypto.timingSafeEqual(expected, actual);
    if (!valid) {
      await query(
        `UPDATE customer_otp
         SET attempts = attempts + 1
         WHERE id = $1`,
        [otpId],
        client,
      );
      throw new CustomerPortalError("The code is invalid or expired.", 401);
    }

    await query(
      `UPDATE customer_otp
       SET consumed_at = NOW()
       WHERE id = $1`,
      [otpId],
      client,
    );

    await ensureProfile(record.customer_id, client);
    await auditCustomerAction(record.customer_id, "auth", "login", client);
    const session = await createCustomerSession(record.customer_id, client);
    await client.query("COMMIT");
    return session;
  } catch (error) {
    await client.query("ROLLBACK");
    throw error;
  } finally {
    client.release();
  }
}

async function createCustomerSession(customerId: string, client?: PoolClient): Promise<CustomerSession> {
  const id = makeId("cses");
  const token = randomToken();
  const csrfToken = randomToken(18);
  await query(
    `INSERT INTO customer_session (id, customer_id, token_hash, csrf_token_hash, expires_at)
     VALUES ($1, $2, $3, $4, NOW() + interval '14 days')`,
    [id, customerId, hmac(`session:${id}:${token}`), hmac(`csrf:${id}:${csrfToken}`)],
    client,
  );
  const rows = await query<CustomerIdentity>(
    `SELECT c.id AS customer_id, c.customer_code, c.full_name, '' AS email_on_file
     FROM customers c
     WHERE c.id = $1`,
    [customerId],
    client,
  );
  const customer = rows[0];
  return {
    id,
    customer_id: customerId,
    token,
    csrfToken,
    full_name: customer?.full_name ?? "Customer",
    customer_code: customer?.customer_code ?? null,
  };
}

export async function getCustomerSession(cookieValue?: string | null): Promise<CustomerSession | null> {
  const parsed = parseSessionCookie(cookieValue);
  if (!parsed) return null;
  const rows = await query<CustomerSessionRow>(
    `SELECT
       customer_session.*,
       customers.full_name,
       customers.customer_code
     FROM customer_session
     JOIN customers ON customers.id = customer_session.customer_id
     WHERE customer_session.id = $1
       AND customer_session.expires_at > NOW()
       AND customer_session.revoked_at IS NULL
     LIMIT 1`,
    [parsed.id],
  );
  const row = rows[0];
  if (!row) return null;
  const expectedToken = Buffer.from(row.token_hash);
  const actualToken = Buffer.from(hmac(`session:${parsed.id}:${parsed.token}`));
  const expectedCsrf = Buffer.from(row.csrf_token_hash);
  const actualCsrf = Buffer.from(hmac(`csrf:${parsed.id}:${parsed.csrfToken}`));
  if (
    expectedToken.length !== actualToken.length ||
    expectedCsrf.length !== actualCsrf.length ||
    !crypto.timingSafeEqual(expectedToken, actualToken) ||
    !crypto.timingSafeEqual(expectedCsrf, actualCsrf)
  ) {
    return null;
  }
  await query("UPDATE customer_session SET last_seen_at = NOW() WHERE id = $1", [parsed.id]);
  return {
    id: row.id,
    customer_id: row.customer_id,
    token: parsed.token,
    csrfToken: parsed.csrfToken,
    full_name: row.full_name,
    customer_code: row.customer_code,
  };
}

export async function revokeCustomerSession(session: CustomerSession) {
  await query(
    `UPDATE customer_session
     SET revoked_at = NOW()
     WHERE id = $1 AND customer_id = $2`,
    [session.id, session.customer_id],
  );
  await auditCustomerAction(session.customer_id, "auth", "logout");
}

export function requireValidCsrf(request: Request, session: CustomerSession) {
  const csrf = request.headers.get("x-customer-csrf") ?? "";
  if (!csrf || csrf !== session.csrfToken) {
    throw new CustomerPortalError("Refresh the page and try again.", 403);
  }
}

function formatProfile(row: CustomerProfileRow, education: unknown[], documents: unknown[]) {
  return {
    ...row,
    date_of_birth: row.date_of_birth ? String(row.date_of_birth).slice(0, 10) : null,
    education,
    documents,
  };
}

export async function getCustomerProfile(customerId: string) {
  await ensureProfile(customerId);
  const [profileRows, education, documents] = await Promise.all([
    query<CustomerProfileRow>(
      `SELECT *
       FROM customer_profile
       WHERE customer_id = $1`,
      [customerId],
    ),
    listEducation(customerId),
    listDocuments(customerId),
  ]);
  return formatProfile(profileRows[0], education, documents);
}

export async function updateCustomerProfileSection(customerId: string, section: string, payload: Record<string, unknown>) {
  const fields = profileSectionFields[section];
  if (!fields) {
    throw new CustomerPortalError("Unknown profile section.", 404);
  }

  await ensureProfile(customerId);
  const currentProfile = await getCustomerProfile(customerId);
  const updates: Record<string, unknown> = {};
  for (const field of fields) {
    if (Object.prototype.hasOwnProperty.call(payload, field)) {
      updates[field] = cleanProfileValue(field, payload[field]);
    }
  }

  const nextProfile = { ...currentProfile, ...updates };
  updates.completeness = calculateCompleteness(nextProfile);

  const setClauses = Object.keys(updates).map((field, index) => `${field} = $${index + 2}`);
  await query(
    `UPDATE customer_profile
     SET ${setClauses.join(", ")},
         updated_at = NOW()
     WHERE customer_id = $1`,
    [customerId, ...Object.values(updates)],
  );
  await auditCustomerAction(customerId, section, "updated");
  return getCustomerProfile(customerId);
}

export async function listEducation(customerId: string) {
  return query(
    `SELECT id, degree, field, institution, year, created_at, updated_at
     FROM customer_education
     WHERE customer_id = $1
     ORDER BY year DESC NULLS LAST, created_at DESC`,
    [customerId],
  );
}

export async function addEducation(customerId: string, payload: Record<string, unknown>) {
  const record = {
    id: makeId("cedu"),
    degree: nullableText(payload.degree, 160),
    field: nullableText(payload.field, 160),
    institution: nullableText(payload.institution, 180),
    year: cleanYear(payload.year),
  };
  await query(
    `INSERT INTO customer_education (id, customer_id, degree, field, institution, year)
     VALUES ($1, $2, $3, $4, $5, $6)`,
    [record.id, customerId, record.degree, record.field, record.institution, record.year],
  );
  await auditCustomerAction(customerId, "education", "updated");
  return getCustomerProfile(customerId);
}

export async function removeEducation(customerId: string, id: string) {
  const result = await pool.query(
    `DELETE FROM customer_education
     WHERE id = $1 AND customer_id = $2`,
    [id, customerId],
  );
  if (!result.rowCount) {
    throw new CustomerPortalError("Education row not found.", 404);
  }
  await auditCustomerAction(customerId, "education", "updated");
}

function documentStorageDir() {
  return process.env.CUSTOMER_DOCUMENT_STORAGE_DIR || "server/storage/customer-documents";
}

function cleanDocumentKind(value: unknown) {
  const kind = cleanText(value, 20).toLowerCase();
  if (kind === "resume" || kind === "cv" || kind === "other") return kind;
  return "resume";
}

export async function listDocuments(customerId: string) {
  return query(
    `SELECT id, kind, filename, content_type, size_bytes, uploaded_at
     FROM customer_document
     WHERE customer_id = $1
     ORDER BY uploaded_at DESC`,
    [customerId],
  );
}

export async function addDocument(customerId: string, file: File, kindValue: unknown) {
  const allowedTypes = new Set([
    "application/pdf",
    "application/msword",
    "application/vnd.openxmlformats-officedocument.wordprocessingml.document",
  ]);
  const maxBytes = 10 * 1024 * 1024;
  if (!allowedTypes.has(file.type)) {
    throw new CustomerPortalError("Upload a PDF, DOC, or DOCX file.", 422);
  }
  if (file.size > maxBytes) {
    throw new CustomerPortalError("Upload files up to 10 MB.", 422);
  }

  const id = makeId("cdoc");
  const storageDir = documentStorageDir();
  const { mkdir, writeFile } = await import("node:fs/promises");
  await mkdir(storageDir, { recursive: true });
  const safeName = file.name.replace(/[^a-zA-Z0-9._-]/g, "_").slice(0, 160) || "document";
  const storageRef = `${storageDir.replace(/\/+$/, "")}/${customerId}-${id}-${safeName}`;
  const bytes = Buffer.from(await file.arrayBuffer());
  await writeFile(storageRef, bytes, { flag: "wx" });
  await query(
    `INSERT INTO customer_document (id, customer_id, kind, storage_ref, filename, content_type, size_bytes)
     VALUES ($1, $2, $3, $4, $5, $6, $7)`,
    [id, customerId, cleanDocumentKind(kindValue), storageRef, file.name.slice(0, 220), file.type, file.size],
  );
  await auditCustomerAction(customerId, "documents", "document_added");
  return listDocuments(customerId);
}

export async function getDocumentForDownload(customerId: string, id: string) {
  const rows = await query<{
    id: string;
    storage_ref: string;
    filename: string;
    content_type: string | null;
    size_bytes: number | null;
  }>(
    `SELECT id, storage_ref, filename, content_type, size_bytes
     FROM customer_document
     WHERE id = $1 AND customer_id = $2
     LIMIT 1`,
    [id, customerId],
  );
  const document = rows[0];
  if (!document) {
    throw new CustomerPortalError("Document not found.", 404);
  }
  return {
    ...document,
    buffer: await (await import("node:fs/promises")).readFile(document.storage_ref),
  };
}

export async function removeDocument(customerId: string, id: string) {
  const rows = await query<{ storage_ref: string }>(
    `DELETE FROM customer_document
     WHERE id = $1 AND customer_id = $2
     RETURNING storage_ref`,
    [id, customerId],
  );
  const removed = rows[0];
  if (!removed) {
    throw new CustomerPortalError("Document not found.", 404);
  }
  const { unlink } = await import("node:fs/promises");
  await unlink(removed.storage_ref).catch(() => undefined);
  await auditCustomerAction(customerId, "documents", "document_removed");
}

export async function listCustomerReferrals(customerId: string) {
  const [directReferrals, referralIntake] = await Promise.all([
    query(
      `SELECT
         cr.id,
         cr.referral_code,
         cr.status,
         cr.legitimacy_status,
         cr.relationship_label,
         cr.referred_on,
         cr.created_at,
         cr.qualified_at,
         cr.awarded_at,
         referrer.full_name AS referrer_name,
         referred.full_name AS referred_name,
         CASE
           WHEN cr.referrer_customer_id = $1 THEN 'sent'
           ELSE 'received'
         END AS direction
       FROM customer_referrals cr
       JOIN customers referrer ON referrer.id = cr.referrer_customer_id
       JOIN customers referred ON referred.id = cr.referred_customer_id
       WHERE cr.referrer_customer_id = $1 OR cr.referred_customer_id = $1
       ORDER BY COALESCE(cr.referred_on, cr.created_at::date) DESC, cr.created_at DESC`,
      [customerId],
    ),
    query(
      `SELECT
         ri.id,
         ri.ref_code AS referral_code,
         ri.status,
         ri.reward_type,
         ri.relationship,
         ri.client_name AS referred_name,
         ri.referrer_name,
         ri.created_at,
         'intake' AS direction
       FROM referral_intake ri
       LEFT JOIN referral_parties rp ON rp.id = ri.referrer_party_id OR rp.id = ri.resolved_referrer_party_id
       WHERE (rp.customer_id = $1 OR ri.resolved_referrer_party_id IN (
         SELECT id FROM referral_parties WHERE customer_id = $1
       ))
       ORDER BY ri.created_at DESC`,
      [customerId],
    ),
  ]);

  return [...directReferrals, ...referralIntake].map((record) => ({
    ...record,
    reward_type: record.reward_type ?? "invoice_discount",
    reward_label: (record.reward_type ?? "invoice_discount").replaceAll("_", " "),
  }));
}

export async function getStaffCustomerProfile(params: { customerId?: string | null; email?: string | null }) {
  const customerId = cleanText(params.customerId, 120);
  const email = normalizeEmail(params.email);
  if (!customerId && !email) {
    throw new CustomerPortalError("Provide a customer id or email.", 422);
  }

  const rows = await query<{
    customer_id: string;
    customer_code: string | null;
    full_name: string;
    primary_email: string | null;
  }>(
     `WITH matched_customer AS (
       SELECT DISTINCT c.id
       FROM customers c
       LEFT JOIN customer_emails ce ON ce.customer_id = c.id
       WHERE ($1 <> '' AND (c.id = $1 OR c.customer_code = $1))
          OR ($2 <> '' AND (ce.normalized_email = $2 OR lower(ce.email) = $2))
       LIMIT 2
     ),
     primary_email AS (
       SELECT DISTINCT ON (ce.customer_id)
         ce.customer_id,
         ce.email
       FROM customer_emails ce
       JOIN matched_customer mc ON mc.id = ce.customer_id
       ORDER BY ce.customer_id, ce.is_primary DESC, ce.created_at ASC, ce.id ASC
     )
     SELECT
       c.id AS customer_id,
       c.customer_code,
       c.full_name,
       pe.email AS primary_email
     FROM matched_customer mc
     JOIN customers c ON c.id = mc.id
     LEFT JOIN primary_email pe ON pe.customer_id = c.id`,
    [customerId, email],
  );

  if (rows.length !== 1) {
    return { found: false };
  }

  const identity = rows[0];
  const [profileRows, education, documents] = await Promise.all([
    query<CustomerProfileRow>(
      `SELECT *
       FROM customer_profile
       WHERE customer_id = $1
       LIMIT 1`,
      [identity.customer_id],
    ),
    listEducation(identity.customer_id),
    listDocuments(identity.customer_id),
  ]);

  const profile = profileRows[0] ? formatProfile(profileRows[0], education, documents) : null;
  return {
    found: true,
    identity,
    profile,
  };
}
