import express from "express";
import { randomBytes } from "node:crypto";
import { pathToFileURL } from "node:url";
import {
  applyReferralRewardToInvoice,
  convertReferralSubmissionToRelationship,
  confirmPendingPaymentRecord,
  createCustomerOnboardingRecord,
  createEmployeeRecord,
  createInvoiceRecord,
  deleteArchivedExceptionRecord,
  dismissReferralSubmission,
  generateEmployeePayslip,
  listDueInvoiceIds,
  loadBusinessContractDownloadRecord,
  loadContractDownloadRecord,
  loadEmployeePayslipDownloadRecord,
  loadFeedbackAttachmentRecord,
  loadPublicReferralProgramState,
  listPendingPaymentIds,
  loadState,
  markReferralIntakeQualified,
  prepareStateStore,
  recordEmployeePayment,
  recordManualPaymentRecord,
  recordOtherExpense,
  resolvePublicReferralReferrer,
  resolveReferralIntakeIdentity,
  resolveExceptionRecord,
  sendReceiptForPaymentRecord,
  sendQueuedInvoice,
  setReferralIntakeReviewStatus,
  submitReferralIntake,
  submitPublicFeedbackEntry,
  submitPublicReferralEntry,
  updateFeedbackSubmissionStatus,
  updateGmailAutoSyncSettings,
  updateReferralProgramSettings,
  uploadEmployeeContractRecord,
} from "./stateStore.js";
import {
  authenticatePortalUser,
  clearAuthCookie,
  getPortalAuthStatus,
  readAuthenticatedSession,
  setAuthCookie,
} from "./services/auth.js";
import { query as financeDbQuery } from "./db/pool.js";
import { parseContractUpload } from "./services/contractParser.js";
import {
  getGmailAutoSyncStatus,
  refreshGmailAutoSyncSchedule,
  runGmailSyncOnce,
  startGmailAutoSync,
} from "./services/gmailAutoSync.js";
import { buildGmailClientStatus } from "./services/gmailSync.js";
import {
  createGmailAuthorizationUrl,
  deleteGmailCredentialsFromPortal,
  exchangeGmailAuthorizationCode,
  saveGmailCredentialsFromPortal,
} from "./services/gmailAuth.js";
import {
  clearEmailTransportCache,
  getEmailIntegrationStatus,
  sendInvoiceEmail,
  sendReceiptEmail,
} from "./services/email.js";
import { deleteEmailChannelSettings, updateEmailChannelSettings } from "./services/emailSettings.js";
import integrationRouter from "./routes/integration.js";
import { recordAuthAuditEvent } from "./services/authAudit.js";

const app = express();
const port = Number(process.env.FINANCE_API_PORT || process.env.PORT || 8787);
const gmailOAuthStates = new Map();

app.use(express.json({ limit: "18mb" }));
app.use("/api", (_request, response, next) => {
  response.setHeader("Cache-Control", "no-store");
  next();
});

function createHttpError(statusCode, message) {
  const error = new Error(message);
  error.statusCode = statusCode;
  return error;
}

function requireRecentPassword(request, password) {
  const session = request.portalUser;
  if (!session?.username || !authenticatePortalUser(session.username, password)) {
    throw createHttpError(403, "Enter the current finance admin password to save email settings.");
  }
}

function getRequestBaseUrl(request) {
  const forwardedProto = request.headers["x-forwarded-proto"];
  const protocol = Array.isArray(forwardedProto) ? forwardedProto[0] : forwardedProto || request.protocol;
  return `${protocol}://${request.get("host")}`;
}

function getGmailOAuthRedirectUri(request) {
  return process.env.GMAIL_OAUTH_REDIRECT_URI?.trim() || `${getRequestBaseUrl(request)}/api/gmail/oauth/callback`;
}

function escapeHtml(value) {
  return String(value ?? "")
    .replace(/&/g, "&amp;")
    .replace(/</g, "&lt;")
    .replace(/>/g, "&gt;")
    .replace(/"/g, "&quot;");
}

const publicReferralRateLimit = new Map();

function publicReferralRateLimiter(request, _response, next) {
  const key = request.ip || request.headers["x-forwarded-for"] || "local";
  const now = Date.now();
  const windowMs = 60 * 60 * 1000;
  const entry = publicReferralRateLimit.get(key) ?? { count: 0, resetAt: now + windowMs };
  if (entry.resetAt <= now) {
    entry.count = 0;
    entry.resetAt = now + windowMs;
  }
  entry.count += 1;
  publicReferralRateLimit.set(key, entry);
  if (entry.count > 20) {
    next(createHttpError(429, "Too many referral attempts. Please wait and try again."));
    return;
  }
  next();
}

function formatApiState(state) {
  return {
    ...state,
    integrationStatus: {
      email: getEmailIntegrationStatus(),
      gmail: {
        ...buildGmailClientStatus(state),
        autoSync: getGmailAutoSyncStatus(),
      },
    },
  };
}

function setContractFileResponseHeaders(response, file, disposition = "attachment") {
  response.setHeader("Content-Type", file.mimeType || "application/octet-stream");
  response.setHeader(
    "Content-Disposition",
    `${disposition}; filename="${file.fileName.replace(/"/g, "")}"`,
  );
  response.setHeader("Cache-Control", "private, no-store");
}

function getProviderToken() {
  return (
    process.env.CUSTOMER_IDENTITY_PROVIDER_TOKEN?.trim() ||
    process.env.INTEGRATION_API_KEY?.trim() ||
    ""
  );
}

function requireProviderToken(request) {
  const configuredToken = getProviderToken();
  const suppliedToken = String(request.headers["x-setu-provider-token"] || "").trim();
  return Boolean(configuredToken && suppliedToken && suppliedToken === configuredToken);
}

function normalizeIdentityEmail(value) {
  return String(value || "").trim().toLowerCase();
}

async function resolveCustomerIdentity(method, value) {
  const normalizedMethod = String(method || "").trim();
  const rawValue = String(value || "").trim();
  if (!rawValue || !["customer_id", "email"].includes(normalizedMethod)) {
    return null;
  }

  if (normalizedMethod === "email") {
    const result = await financeDbQuery(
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
         pe.email AS email_on_file
       FROM matched_customers mc
       JOIN customers c ON c.id = mc.id
       JOIN primary_email pe ON pe.customer_id = c.id`,
      [normalizeIdentityEmail(rawValue)],
    );
    return result.rows.length === 1 ? result.rows[0] : null;
  }

  const result = await financeDbQuery(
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
       pe.email AS email_on_file
     FROM matched_customer mc
     JOIN primary_email pe ON pe.customer_id = mc.id`,
    [rawValue],
  );
  return result.rows.length === 1 ? result.rows[0] : null;
}

app.get("/api/auth/status", (request, response) => {
  const session = readAuthenticatedSession(request);
  response.json({
    authenticated: Boolean(session),
    username: session?.username ?? null,
    auth: getPortalAuthStatus(),
  });
});

app.post("/api/auth/login", async (request, response, next) => {
  try {
    const { username, password } = request.body ?? {};
    const account = authenticatePortalUser(username, password);

    if (!account) {
      await recordAuthAuditEvent({
        request,
        eventType: "login_failed",
        outcome: "failure",
        username,
        metadata: {
          reason: "invalid_credentials",
        },
      });
      throw createHttpError(401, "Incorrect username or password.");
    }

    setAuthCookie(response, account.username);
    await recordAuthAuditEvent({
      request,
      eventType: "login_success",
      outcome: "success",
      username: account.username,
      actorUsername: account.username,
    });
    response.json({
      message: "Signed in.",
      authenticated: true,
      username: account.username,
      auth: getPortalAuthStatus(),
    });
  } catch (error) {
    next(error);
  }
});

app.post("/api/auth/logout", async (request, response, next) => {
  try {
    const session = readAuthenticatedSession(request);
    clearAuthCookie(response);
    await recordAuthAuditEvent({
      request,
      eventType: "logout",
      outcome: "success",
      username: session?.username ?? null,
      actorUsername: session?.username ?? null,
    });
    response.json({
      message: "Signed out.",
      authenticated: false,
      username: null,
      auth: getPortalAuthStatus(),
    });
  } catch (error) {
    next(error);
  }
});

app.get("/api/gmail/oauth/callback", async (request, response) => {
  const { code, state, error } = request.query ?? {};
  const pending = gmailOAuthStates.get(String(state || ""));
  gmailOAuthStates.delete(String(state || ""));

  response.setHeader("Cache-Control", "no-store");
  response.type("html");

  if (error) {
    response.status(400).send(`
      <main style="font-family: system-ui; padding: 32px;">
        <h1>Gmail authorization was not completed</h1>
        <p>${escapeHtml(error)}</p>
        <p>You can close this tab and return to Setu Finance Settings.</p>
      </main>
    `);
    return;
  }

  if (!pending || Date.now() - pending.createdAt > 10 * 60 * 1000) {
    response.status(400).send(`
      <main style="font-family: system-ui; padding: 32px;">
        <h1>Gmail authorization expired</h1>
        <p>Start the authorization again from Setu Finance Settings.</p>
      </main>
    `);
    return;
  }

  if (!code) {
    response.status(400).send(`
      <main style="font-family: system-ui; padding: 32px;">
        <h1>Gmail authorization code missing</h1>
        <p>Start the authorization again from Setu Finance Settings.</p>
      </main>
    `);
    return;
  }

  try {
    const metadata = await exchangeGmailAuthorizationCode({
      code: String(code),
      redirectUri: pending.redirectUri,
    });
    await refreshGmailAutoSyncSchedule();
    response.send(`
      <main style="font-family: system-ui; padding: 32px;">
        <h1>Gmail authorization complete</h1>
        <p>Setu Finance can now sync Zelle receivables from ${escapeHtml(metadata.accountEmail || "the authorized mailbox")}.</p>
        <p>You can close this tab and return to Settings.</p>
      </main>
    `);
  } catch (callbackError) {
    response.status(400).send(`
      <main style="font-family: system-ui; padding: 32px;">
        <h1>Gmail authorization failed</h1>
        <p>${escapeHtml(callbackError.message || "The authorization could not be saved.")}</p>
        <p>Confirm the OAuth redirect URI in Google Cloud and try again.</p>
      </main>
    `);
  }
});

app.use("/api/integration", integrationRouter);

app.get("/api/finance/customer-identity", async (request, response, next) => {
  try {
    if (!requireProviderToken(request)) {
      throw createHttpError(401, "Provider token required.");
    }

    const identity = await resolveCustomerIdentity(request.query.method, request.query.value);
    if (!identity) {
      response.json({ found: false });
      return;
    }

    response.json({
      found: true,
      customer_id: identity.customer_id,
      customer_code: identity.customer_code,
      full_name: identity.full_name,
      email_on_file: identity.email_on_file,
    });
  } catch (error) {
    next(error);
  }
});

app.use("/api", (request, _response, next) => {
  if (request.path.startsWith("/auth") || request.path.startsWith("/public")) {
    next();
    return;
  }

  const session = readAuthenticatedSession(request);
  if (!session) {
    next(createHttpError(401, "Please sign in to access the portal."));
    return;
  }

  request.portalUser = session;
  next();
});

app.get("/api/public/referral-program", async (_request, response, next) => {
  try {
    const data = await loadPublicReferralProgramState();
    response.json(data);
  } catch (error) {
    next(error);
  }
});

app.post("/api/public/referral/resolve", publicReferralRateLimiter, async (request, response, next) => {
  try {
    const result = await resolvePublicReferralReferrer(request.body ?? {});
    response.json(result);
  } catch (error) {
    next(error);
  }
});

app.post("/api/public/referral", publicReferralRateLimiter, async (request, response, next) => {
  try {
    const result = await submitReferralIntake(request.body ?? {}, {
      ip: request.ip,
      userAgent: request.headers["user-agent"],
    });
    response.json(result);
  } catch (error) {
    next(error);
  }
});

app.post("/api/public/referrals", async (request, response, next) => {
  try {
    const result = await submitPublicReferralEntry(request.body ?? {});
    response.json(result);
  } catch (error) {
    next(error);
  }
});

app.post("/api/public/feedback", async (request, response, next) => {
  try {
    const result = await submitPublicFeedbackEntry(request.body ?? {});
    response.json(result);
  } catch (error) {
    next(error);
  }
});

app.get("/api/state", async (_request, response, next) => {
  try {
    const state = await loadState();
    response.json({
      state: formatApiState(state),
    });
  } catch (error) {
    next(error);
  }
});

app.post("/api/invoices/:invoiceId/send", async (request, response, next) => {
  try {
    const result = await sendQueuedInvoice(request.params.invoiceId, ({ customer, invoice, recipient }) =>
      sendInvoiceEmail({
        customer,
        invoice,
        to: recipient,
      }),
    );

    response.json({
      message: result.message,
      state: formatApiState(result.state),
    });
  } catch (error) {
    next(error);
  }
});

app.post("/api/invoices/send-all", async (_request, response, next) => {
  try {
    const queue = await listDueInvoiceIds();
    if (!queue.length) {
      const state = await loadState();
      response.json({
        message: "No invoices were waiting to be sent.",
        state: formatApiState(state),
      });
      return;
    }

    let latestState = null;
    let sentCount = 0;

    for (const invoiceId of queue) {
      const result = await sendQueuedInvoice(invoiceId, ({ customer, invoice, recipient }) =>
        sendInvoiceEmail({
          customer,
          invoice,
          to: recipient,
        }),
      );
      latestState = result.state;
      sentCount += 1;
    }

    response.json({
      message: `${sentCount} invoice${sentCount === 1 ? "" : "s"} sent.`,
      state: formatApiState(latestState ?? (await loadState())),
    });
  } catch (error) {
    next(error);
  }
});

app.post("/api/invoices", async (request, response, next) => {
  try {
    const { form, sendNow } = request.body ?? {};

    if (!form) {
      throw new Error("Invoice form data is required.");
    }

    const result = await createInvoiceRecord({
      form,
      sendNow: Boolean(sendNow),
      deliverInvoice: ({ customer, invoice, recipient }) =>
        sendInvoiceEmail({
          customer,
          invoice,
          to: recipient,
        }),
    });

    response.json({
      message: result.message,
      state: formatApiState(result.state),
    });
  } catch (error) {
    next(error);
  }
});

app.post("/api/customers", async (request, response, next) => {
  try {
    const { form } = request.body ?? {};

    if (!form) {
      throw new Error("Client onboarding data is required.");
    }

    const result = await createCustomerOnboardingRecord({
      form,
      actingUsername: request.portalUser?.username ?? "unknown",
    });

    response.json({
      message: result.message,
      state: formatApiState(result.state),
    });
  } catch (error) {
    next(error);
  }
});

app.post("/api/contracts/preview", async (request, response, next) => {
  try {
    const { fileName, mimeType, contentBase64 } = request.body ?? {};
    if (!fileName || !contentBase64) {
      throw new Error("Contract file content is required for preview.");
    }

    const normalizedBase64 = String(contentBase64).includes(",")
      ? String(contentBase64).slice(String(contentBase64).indexOf(",") + 1)
      : String(contentBase64);
    const buffer = Buffer.from(normalizedBase64, "base64");
    if (!buffer.length) {
      throw new Error("Uploaded contract could not be read.");
    }

    const preview = await parseContractUpload({
      fileName: String(fileName),
      mimeType: String(mimeType || "application/octet-stream"),
      buffer,
    });

    response.json({
      message: `Contract preview ready for ${fileName}.`,
      preview,
    });
  } catch (error) {
    next(error);
  }
});

app.get("/api/contracts/:contractId/download", async (request, response, next) => {
  try {
    const result = await loadContractDownloadRecord(request.params.contractId);
    setContractFileResponseHeaders(response, result.file, "inline");
    response.send(result.file.buffer);
  } catch (error) {
    next(error);
  }
});

app.get("/api/contracts/:contractId/preview", async (request, response, next) => {
  try {
    const result = await loadContractDownloadRecord(request.params.contractId);
    setContractFileResponseHeaders(response, result.file, "inline");
    response.send(result.file.buffer);
  } catch (error) {
    next(error);
  }
});

app.get("/api/business-contracts/:contractId/download", async (request, response, next) => {
  try {
    const result = await loadBusinessContractDownloadRecord(request.params.contractId);
    setContractFileResponseHeaders(response, result.file, "attachment");
    response.send(result.file.buffer);
  } catch (error) {
    next(error);
  }
});

app.get("/api/business-contracts/:contractId/preview", async (request, response, next) => {
  try {
    const result = await loadBusinessContractDownloadRecord(request.params.contractId);
    setContractFileResponseHeaders(response, result.file, "inline");
    response.send(result.file.buffer);
  } catch (error) {
    next(error);
  }
});

app.post("/api/admin/referral-program", async (request, response, next) => {
  try {
    const { config } = request.body ?? {};
    if (!config) {
      throw new Error("Referral program settings are required.");
    }

    const result = await updateReferralProgramSettings(
      config,
      request.portalUser?.username ?? "unknown",
    );
    response.json({
      message: result.message,
      state: formatApiState(result.state),
    });
  } catch (error) {
    next(error);
  }
});

app.post("/api/admin/gmail-sync", async (request, response, next) => {
  try {
    const { config, adminPassword } = request.body ?? {};
    if (!config) {
      throw new Error("Gmail sync settings are required.");
    }
    requireRecentPassword(request, adminPassword);

    const result = await updateGmailAutoSyncSettings(
      config,
      request.portalUser?.username ?? "unknown",
    );
    await refreshGmailAutoSyncSchedule();
    response.json({
      message: result.message,
      state: formatApiState(result.state),
    });
  } catch (error) {
    next(error);
  }
});

app.post("/api/admin/gmail-oauth/credentials", async (request, response, next) => {
  try {
    const { credentialsJson, adminPassword } = request.body ?? {};
    requireRecentPassword(request, adminPassword);

    if (!credentialsJson) {
      throw new Error("Upload or paste the Google OAuth JSON before saving.");
    }

    const result = await saveGmailCredentialsFromPortal(credentialsJson);
    await refreshGmailAutoSyncSchedule();
    const state = await loadState();
    response.json({
      message: result.clientChanged
        ? "Gmail OAuth JSON saved. Reauthorize Gmail because the OAuth client changed."
        : "Gmail OAuth JSON saved.",
      oauth: {
        credentialsType: result.credentialsType,
        redirectUris: result.redirectUris,
        callbackUrl: getGmailOAuthRedirectUri(request),
      },
      state: formatApiState(state),
    });
  } catch (error) {
    next(error);
  }
});

app.post("/api/admin/gmail-oauth/start", async (request, response, next) => {
  try {
    const { adminPassword } = request.body ?? {};
    requireRecentPassword(request, adminPassword);

    const oauthState = randomBytes(24).toString("base64url");
    const redirectUri = getGmailOAuthRedirectUri(request);
    gmailOAuthStates.set(oauthState, {
      createdAt: Date.now(),
      username: request.portalUser?.username ?? "unknown",
      redirectUri,
    });
    const authorizationUrl = await createGmailAuthorizationUrl({
      state: oauthState,
      redirectUri,
    });

    response.json({
      authorizationUrl,
      callbackUrl: redirectUri,
      message: "Open the Google authorization link to connect the Zelle receivables mailbox.",
    });
  } catch (error) {
    next(error);
  }
});

app.post("/api/admin/gmail-oauth/delete", async (request, response, next) => {
  try {
    const { adminPassword, confirmationText } = request.body ?? {};
    requireRecentPassword(request, adminPassword);

    if (String(confirmationText ?? "").trim() !== "DELETE GMAIL") {
      throw createHttpError(400, "Type DELETE GMAIL to clear the saved Gmail sync settings.");
    }

    await deleteGmailCredentialsFromPortal();
    await refreshGmailAutoSyncSchedule();
    const state = await loadState();

    response.json({
      message: "Saved Gmail OAuth JSON, token, and mailbox metadata cleared.",
      state: formatApiState(state),
    });
  } catch (error) {
    next(error);
  }
});

app.post("/api/admin/email-settings/:channelKey", async (request, response, next) => {
  try {
    const { config, adminPassword } = request.body ?? {};
    requireRecentPassword(request, adminPassword);

    if (!config) {
      throw new Error("Email settings are required.");
    }

    const result = await updateEmailChannelSettings(
      request.params.channelKey,
      config,
      request.portalUser?.username ?? "unknown",
    );
    clearEmailTransportCache(request.params.channelKey);
    const state = await loadState();

    response.json({
      message: result.message,
      state: formatApiState(state),
    });
  } catch (error) {
    next(error);
  }
});

app.post("/api/admin/email-settings/:channelKey/delete", async (request, response, next) => {
  try {
    const { adminPassword, confirmationText } = request.body ?? {};
    requireRecentPassword(request, adminPassword);

    if (String(confirmationText ?? "").trim() !== "DELETE SETTINGS") {
      throw createHttpError(400, "Type DELETE SETTINGS to clear saved email settings.");
    }

    const result = await deleteEmailChannelSettings(request.params.channelKey);
    clearEmailTransportCache(request.params.channelKey);
    const state = await loadState();

    response.json({
      message: result.message,
      state: formatApiState(state),
    });
  } catch (error) {
    next(error);
  }
});

app.post("/api/admin/referral-rewards/:rewardId/apply", async (request, response, next) => {
  try {
    const result = await applyReferralRewardToInvoice(
      request.params.rewardId,
      request.portalUser?.username ?? "unknown",
    );
    response.json({
      message: result.message,
      state: formatApiState(result.state),
    });
  } catch (error) {
    next(error);
  }
});

app.post("/api/admin/referral-submissions/:submissionId/convert", async (request, response, next) => {
  try {
    const result = await convertReferralSubmissionToRelationship(
      request.params.submissionId,
      request.portalUser?.username ?? "unknown",
    );

    response.json({
      message: result.message,
      state: formatApiState(result.state),
    });
  } catch (error) {
    next(error);
  }
});

app.post("/api/admin/referral-submissions/:submissionId/dismiss", async (request, response, next) => {
  try {
    const result = await dismissReferralSubmission(
      request.params.submissionId,
      request.portalUser?.username ?? "unknown",
    );

    response.json({
      message: result.message,
      state: formatApiState(result.state),
    });
  } catch (error) {
    next(error);
  }
});

app.post("/api/admin/referral-intake/:intakeId/resolve-identity", async (request, response, next) => {
  try {
    const { partyType, partyId } = request.body ?? {};
    const result = await resolveReferralIntakeIdentity({
      intakeId: request.params.intakeId,
      partyType,
      partyId,
      actingUsername: request.portalUser?.username ?? "unknown",
    });
    response.json({
      message: result.message,
      state: formatApiState(result.state),
    });
  } catch (error) {
    next(error);
  }
});

app.post("/api/admin/referral-intake/:intakeId/review", async (request, response, next) => {
  try {
    const { action, notes = "" } = request.body ?? {};
    const result = await setReferralIntakeReviewStatus({
      intakeId: request.params.intakeId,
      action,
      notes,
      actingUsername: request.portalUser?.username ?? "unknown",
    });
    response.json({
      message: result.message,
      state: formatApiState(result.state),
    });
  } catch (error) {
    next(error);
  }
});

app.post("/api/admin/referral-intake/:intakeId/qualify", async (request, response, next) => {
  try {
    const result = await markReferralIntakeQualified({
      intakeId: request.params.intakeId,
      actingUsername: request.portalUser?.username ?? "unknown",
    });
    response.json({
      message: result.message,
      state: formatApiState(result.state),
    });
  } catch (error) {
    next(error);
  }
});

app.post("/api/admin/employees", async (request, response, next) => {
  try {
    const result = await createEmployeeRecord({
      form: request.body?.form ?? {},
      actingUsername: request.portalUser?.username ?? "unknown",
    });
    response.json({
      message: result.message,
      state: formatApiState(result.state),
    });
  } catch (error) {
    next(error);
  }
});

app.post("/api/admin/employee-payments", async (request, response, next) => {
  try {
    const result = await recordEmployeePayment({
      form: request.body?.form ?? {},
      actingUsername: request.portalUser?.username ?? "unknown",
    });
    response.json({
      message: result.message,
      state: formatApiState(result.state),
    });
  } catch (error) {
    next(error);
  }
});

app.post("/api/admin/employee-payslips", async (request, response, next) => {
  try {
    const result = await generateEmployeePayslip({
      form: request.body?.form ?? {},
      actingUsername: request.portalUser?.username ?? "unknown",
    });
    response.json({
      message: result.message,
      state: formatApiState(result.state),
    });
  } catch (error) {
    next(error);
  }
});

app.get("/api/admin/employee-payslips/:payslipId/download", async (request, response, next) => {
  try {
    const result = await loadEmployeePayslipDownloadRecord(request.params.payslipId);
    response.setHeader("Content-Type", result.mimeType);
    response.setHeader(
      "Content-Disposition",
      `attachment; filename="${result.fileName.replace(/"/g, "")}"`,
    );
    response.send(result.buffer);
  } catch (error) {
    next(error);
  }
});

app.post("/api/admin/employees/:employeeId/contracts", async (request, response, next) => {
  try {
    const result = await uploadEmployeeContractRecord({
      employeeId: request.params.employeeId,
      form: request.body?.form ?? {},
      actingUsername: request.portalUser?.username ?? "unknown",
    });
    response.json({
      message: result.message,
      state: formatApiState(result.state),
    });
  } catch (error) {
    next(error);
  }
});

app.post("/api/admin/other-expenses", async (request, response, next) => {
  try {
    const result = await recordOtherExpense({
      form: request.body?.form ?? {},
      actingUsername: request.portalUser?.username ?? "unknown",
    });
    response.json({
      message: result.message,
      state: formatApiState(result.state),
    });
  } catch (error) {
    next(error);
  }
});

app.post("/api/admin/feedback/:feedbackId/review", async (request, response, next) => {
  try {
    const result = await updateFeedbackSubmissionStatus(
      request.params.feedbackId,
      "reviewed",
      request.portalUser?.username ?? "unknown",
    );

    response.json({
      message: result.message,
      state: formatApiState(result.state),
    });
  } catch (error) {
    next(error);
  }
});

app.post("/api/admin/feedback/:feedbackId/archive", async (request, response, next) => {
  try {
    const result = await updateFeedbackSubmissionStatus(
      request.params.feedbackId,
      "archived",
      request.portalUser?.username ?? "unknown",
    );

    response.json({
      message: result.message,
      state: formatApiState(result.state),
    });
  } catch (error) {
    next(error);
  }
});

app.get("/api/admin/feedback/:feedbackId/attachments/:attachmentId", async (request, response, next) => {
  try {
    const result = await loadFeedbackAttachmentRecord(
      request.params.feedbackId,
      request.params.attachmentId,
    );
    response.setHeader("Content-Type", result.mimeType || "application/octet-stream");
    response.setHeader(
      "Content-Disposition",
      `inline; filename="${result.fileName.replace(/"/g, "")}"`,
    );
    response.send(result.buffer);
  } catch (error) {
    next(error);
  }
});

app.post("/api/payments/:paymentId/confirm", async (request, response, next) => {
  try {
    const result = await confirmPendingPaymentRecord(request.params.paymentId);

    response.json({
      message: result.message,
      state: formatApiState(result.state),
    });
  } catch (error) {
    next(error);
  }
});

app.post("/api/payments/manual", async (request, response, next) => {
  try {
    const result = await recordManualPaymentRecord({
      form: request.body?.form,
      actingUsername: request.portalUser?.username ?? "unknown",
    });

    response.json({
      message: result.message,
      state: formatApiState(result.state),
    });
  } catch (error) {
    next(error);
  }
});

app.post("/api/payments/confirm-all", async (_request, response, next) => {
  try {
    const queue = await listPendingPaymentIds();
    if (!queue.length) {
      const state = await loadState();
      response.json({
        message: "No pending payments were waiting to be applied.",
        state: formatApiState(state),
      });
      return;
    }

    let latestState = null;
    let appliedCount = 0;
    let blockedCount = 0;

    for (const paymentId of queue) {
      const result = await confirmPendingPaymentRecord(paymentId);
      latestState = result.state;
      if (result.applied === false) {
        blockedCount += 1;
      } else {
        appliedCount += 1;
      }
    }

    response.json({
      message:
        blockedCount > 0
          ? `${appliedCount} payment${appliedCount === 1 ? "" : "s"} applied. ${blockedCount} moved to exceptions as possible duplicates.`
          : "All pending payments were applied.",
      state: formatApiState(latestState ?? (await loadState())),
    });
  } catch (error) {
    next(error);
  }
});

app.post("/api/payments/:paymentId/send-receipt", async (request, response, next) => {
  try {
    const result = await sendReceiptForPaymentRecord(
      request.params.paymentId,
      ({ customer, payment, invoice, recipient }) =>
        sendReceiptEmail({
          customer,
          payment,
          invoice,
          to: recipient,
        }),
    );

    response.json({
      message: result.message,
      state: formatApiState(result.state),
    });
  } catch (error) {
    next(error);
  }
});

app.post("/api/exceptions/:exceptionId/resolve", async (request, response, next) => {
  try {
    const { actionType, candidateCustomerId, saveAlias = false } = request.body ?? {};
    const result = await resolveExceptionRecord({
      exceptionId: request.params.exceptionId,
      actionType,
      candidateCustomerId,
      saveAlias,
      actingUsername: request.portalUser?.username ?? "unknown",
    });

    response.json({
      message: result.message,
      state: formatApiState(result.state),
    });
  } catch (error) {
    next(error);
  }
});

app.post("/api/exceptions/:exceptionId/delete-archived", async (request, response, next) => {
  try {
    const { confirmationText, understood = false, reason = "" } = request.body ?? {};
    const result = await deleteArchivedExceptionRecord({
      exceptionId: request.params.exceptionId,
      confirmationText,
      understood,
      reason,
      actingUsername: request.portalUser?.username ?? "unknown",
    });

    response.json({
      message: result.message,
      state: formatApiState(result.state),
    });
  } catch (error) {
    next(error);
  }
});

app.post("/api/gmail/sync", async (_request, response, next) => {
  try {
    const result = await runGmailSyncOnce({ trigger: "manual" });
    if (result.skipped) {
      const state = await loadState();
      response.json({
        message: result.reason,
        state: formatApiState(state),
      });
      return;
    }

    const { syncResult, state } = result;
    response.json({
      message: syncResult.message,
      state: formatApiState(state),
    });
  } catch (error) {
    next(error);
  }
});

app.use((error, _request, response, _next) => {
  response.status(error.statusCode || error.status || 400).json({
    error: error.message || "Something went wrong.",
  });
});

export function getFinanceApiApp() {
  return app;
}

export async function prepareFinanceApi() {
  await prepareStateStore();
  await startGmailAutoSync();
}

export async function startFinanceApiServer() {
  await prepareFinanceApi();

  app.listen(port, () => {
    console.log(`Setu backend listening on http://127.0.0.1:${port}`);
  });
}

if (process.argv[1] && import.meta.url === pathToFileURL(process.argv[1]).href) {
  startFinanceApiServer().catch((error) => {
    console.error("Failed to start Setu backend", error);
    process.exit(1);
  });
}
