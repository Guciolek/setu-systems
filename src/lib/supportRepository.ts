import { makeId, pool, query } from "@/lib/db";
import type { PoolClient } from "pg";

export type SupportTicket = {
  id: string;
  ticket_number: string;
  source_portal: string;
  source_url: string | null;
  app_version: string | null;
  correlation_id: string | null;
  reporter_type: string;
  reporter_ref: string | null;
  title: string;
  description_redacted: string;
  category_hint: string;
  ai_type: string;
  ai_severity: string;
  priority: string;
  confidence: string | number;
  affected_system: string | null;
  suspected_area: string | null;
  status: string;
  sla_first_response_due: string | null;
  sla_resolution_due: string | null;
  email_opt_in: boolean;
  created_at: string;
  updated_at: string;
  resolved_at: string | null;
  closed_at: string | null;
};

export type SupportTicketEvent = {
  id: string;
  ticket_id: string;
  actor_type: "user" | "ai" | "admin" | "system";
  step: string;
  kind: string;
  from_status: string | null;
  to_status: string | null;
  detail: string;
  created_at: string;
};

export type SupportTicketMessage = {
  id: string;
  ticket_id: string;
  direction: "to_user" | "from_user" | "internal";
  body: string;
  created_at: string;
};

export type SupportPrLink = {
  id: string;
  ticket_id: string;
  repo: string;
  pr_number: string | null;
  branch: string;
  state: string;
  url: string | null;
  created_at: string;
};

export type SupportRemediation = {
  id: string;
  ticket_id: string;
  summary: string;
  script_ref: string | null;
  status: "proposed" | "approved" | "applied" | "declined";
  approved_by: string | null;
  applied_at: string | null;
  before_after_ref: string | null;
  created_at: string;
};

export type SupportKbArticle = {
  id: string;
  title: string;
  body: string;
  tags: string[];
  portal: string;
  version: number;
  created_at: string;
  updated_at: string;
};

export type SupportProblem = {
  id: string;
  summary: string;
  root_cause: string | null;
  ticket_count: number;
  status: string;
  created_at: string;
  updated_at: string;
};

export type SupportKnownError = {
  id: string;
  signature: string;
  summary: string;
  workaround: string;
  linked_problem_id: string | null;
};

export type SupportMetricSnapshot = {
  id: string;
  metric_group: string;
  metric_key: string;
  portal: string | null;
  label: string;
  value_numeric: number | null;
  value_text: string | null;
  detail: string | null;
  captured_at: string;
};

const allowedPortals = new Set(["finance", "discover", "customer", "media", "referral", "support", "systems"]);

function sanitizeText(value: unknown, fallback = "") {
  return String(value ?? fallback)
    .replace(/\b[A-Z0-9._%+-]+@[A-Z0-9.-]+\.[A-Z]{2,}\b/gi, "[email]")
    .replace(/\b(?:password|token|secret|api[_-]?key)\s*[:=]\s*\S+/gi, "[secret redacted]")
    .replace(/\b\d{3}[-.\s]?\d{2}[-.\s]?\d{4}\b/g, "[sensitive id]")
    .trim();
}

function normalizePortal(value: unknown) {
  const portal = String(value ?? "systems").toLowerCase().trim();
  return allowedPortals.has(portal) ? portal : "systems";
}

function inferType(category: string, description: string) {
  const text = `${category} ${description}`.toLowerCase();
  if (text.includes("how do") || text.includes("question")) return "question";
  if (text.includes("data") || text.includes("reconciliation") || text.includes("payment") || text.includes("match")) {
    return "data_issue";
  }
  if (text.includes("access") || text.includes("grant") || text.includes("permission")) return "service_request";
  if (text.includes("missing") || text.includes("feature") || text.includes("not supported")) return "limitation";
  return "incident";
}

function priorityFromSeverity(value: unknown) {
  const severity = String(value ?? "").toLowerCase();
  if (severity.includes("blocked") || severity.includes("p1") || severity.includes("critical")) return "P1";
  if (severity.includes("high") || severity.includes("major")) return "P2";
  if (severity.includes("minor") || severity.includes("low")) return "P4";
  return "P3";
}

function slaForPriority(priority: string) {
  if (priority === "P1") return { first: "15 minutes", resolution: "4 hours" };
  if (priority === "P2") return { first: "2 hours", resolution: "1 day" };
  if (priority === "P3") return { first: "1 day", resolution: "3 days" };
  return { first: null, resolution: null };
}

function normalizeConfidence(type: string) {
  if (type === "question") return 0.9;
  if (type === "service_request") return 0.88;
  if (type === "limitation") return 0.82;
  if (type === "data_issue") return 0.74;
  return 0.68;
}

async function nextTicketNumber(client: PoolClient) {
  const result = await client.query<{ value: string }>("SELECT nextval('support_ticket_number_seq')::text AS value");
  const value = result.rows[0]?.value ?? "1";
  return `IT-${new Date().getFullYear()}-${value.padStart(6, "0")}`;
}

export async function listSupportAdminState() {
  const [tickets, events, messages, prLinks, remediations, kbArticles, knownErrors, problems, metrics] = await Promise.all([
    query<SupportTicket>(
      `SELECT *
       FROM support_ticket
       ORDER BY
         CASE priority WHEN 'P1' THEN 0 WHEN 'P2' THEN 1 WHEN 'P3' THEN 2 ELSE 3 END,
         created_at DESC
       LIMIT 120`,
    ),
    query<SupportTicketEvent>(
      `SELECT *
       FROM support_ticket_event
       ORDER BY created_at ASC
       LIMIT 400`,
    ),
    query<SupportTicketMessage>(
      `SELECT *
       FROM support_ticket_message
       ORDER BY created_at ASC
       LIMIT 200`,
    ),
    query<SupportPrLink>(`SELECT * FROM support_pr_link ORDER BY created_at DESC LIMIT 80`),
    query<SupportRemediation>(`SELECT * FROM support_remediation ORDER BY created_at DESC LIMIT 80`),
    query<SupportKbArticle>(`SELECT * FROM support_kb_article ORDER BY portal ASC, title ASC LIMIT 100`),
    query<SupportKnownError>(`SELECT * FROM support_known_error ORDER BY id ASC LIMIT 100`),
    query<SupportProblem>(`SELECT * FROM support_problem ORDER BY ticket_count DESC, created_at DESC LIMIT 80`),
    query<SupportMetricSnapshot>(
      `SELECT DISTINCT ON (metric_group, metric_key, portal)
         *
       FROM support_metric_snapshot
       ORDER BY metric_group, metric_key, portal, captured_at DESC`,
    ),
  ]);

  return {
    tickets,
    events,
    messages,
    prLinks,
    remediations,
    kbArticles,
    knownErrors,
    problems,
    metrics,
  };
}

export async function createSupportTicket(payload: Record<string, unknown>) {
  const portal = normalizePortal(payload.sourcePortal);
  const title = sanitizeText(payload.title, "Support request").slice(0, 180);
  const description = sanitizeText(payload.description, "No description supplied.").slice(0, 4000);
  const category = sanitizeText(payload.categoryHint, "Other").slice(0, 80);
  const inferredType = inferType(category, description);
  const priority = priorityFromSeverity(payload.severity);
  const sla = slaForPriority(priority);
  const ticketId = makeId("sup_tkt");
  const eventId = makeId("sup_evt");
  const messageId = makeId("sup_msg");
  const reporterRef = sanitizeText(payload.reporterRef, "").slice(0, 160) || null;
  const client = await pool.connect();

  try {
    await client.query("BEGIN");
    const ticketNumber = await nextTicketNumber(client);
    const ticketRows = await client.query<SupportTicket>(
      `INSERT INTO support_ticket (
         id, ticket_number, source_portal, source_url, app_version, correlation_id,
         reporter_type, reporter_ref, title, description_redacted, category_hint,
         ai_type, ai_severity, priority, confidence, affected_system, suspected_area,
         status, sla_first_response_due, sla_resolution_due, email_opt_in
       )
       VALUES (
         $1, $2, $3, $4, $5, $6,
         $7, $8, $9, $10, $11,
         $12, $13, $14, $15, $16, $17,
         'queued',
         CASE WHEN $18::text IS NULL THEN NULL ELSE now() + ($18::text)::interval END,
         CASE WHEN $19::text IS NULL THEN NULL ELSE now() + ($19::text)::interval END,
         $20
       )
       RETURNING *`,
      [
        ticketId,
        ticketNumber,
        portal,
        sanitizeText(payload.sourceUrl, "").slice(0, 500) || null,
        sanitizeText(payload.appVersion, "local-dev").slice(0, 80),
        sanitizeText(payload.correlationId, makeId("corr")).slice(0, 120),
        sanitizeText(payload.reporterType, reporterRef ? "portal_user" : "anonymous").slice(0, 60),
        reporterRef,
        title,
        description,
        category,
        inferredType,
        priority === "P1" || priority === "P2" ? "high" : priority === "P4" ? "low" : "medium",
        priority,
        normalizeConfidence(inferredType),
        portal,
        category.toLowerCase(),
        sla.first,
        sla.resolution,
        Boolean(payload.emailOptIn),
      ],
    );

    await client.query(
      `INSERT INTO support_ticket_event (id, ticket_id, actor_type, step, kind, from_status, to_status, detail)
       VALUES ($1, $2, 'system', 'ingest', 'ticket_created', NULL, 'queued', $3)`,
      [
        eventId,
        ticketId,
        `Ticket ${ticketNumber} created from ${portal}. Lean queue accepted it for controlled triage.`,
      ],
    );

    await client.query(
      `INSERT INTO support_ticket_message (id, ticket_id, direction, body)
       VALUES ($1, $2, 'from_user', $3)`,
      [messageId, ticketId, description],
    );

    const context = payload.context && typeof payload.context === "object" ? payload.context as Record<string, unknown> : {};
    for (const [key, value] of Object.entries(context).slice(0, 20)) {
      await client.query(
        `INSERT INTO support_ticket_context (ticket_id, key, value)
         VALUES ($1, $2, $3)
         ON CONFLICT (ticket_id, key) DO UPDATE SET value = EXCLUDED.value`,
        [ticketId, sanitizeText(key).slice(0, 80), sanitizeText(value).slice(0, 500)],
      );
    }

    await client.query("COMMIT");
    return ticketRows.rows[0];
  } catch (error) {
    await client.query("ROLLBACK");
    throw error;
  } finally {
    client.release();
  }
}

export async function getSupportTicketStatus(ticketNumber: string) {
  const rows = await query<Pick<SupportTicket, "ticket_number" | "status" | "priority" | "source_portal" | "title" | "created_at" | "updated_at">>(
    `SELECT ticket_number, status, priority, source_portal, title, created_at, updated_at
     FROM support_ticket
     WHERE ticket_number = $1
     LIMIT 1`,
    [ticketNumber],
  );
  return rows[0] ?? null;
}

export async function updateSupportTicketAction(payload: {
  ticketNumber: string;
  action: string;
  note?: string;
  actor?: string;
}) {
  const ticketRows = await query<SupportTicket>(
    `SELECT *
     FROM support_ticket
     WHERE ticket_number = $1
     LIMIT 1`,
    [payload.ticketNumber],
  );
  const ticket = ticketRows[0];
  if (!ticket) return null;

  const action = payload.action;
  const nextStatusByAction: Record<string, string> = {
    approve_remediation: "resolved",
    decline_remediation: "escalated",
    escalate: "escalated",
    close: "closed",
    reopen: "queued",
    mark_answered: "answered",
  };
  const nextStatus = nextStatusByAction[action] ?? ticket.status;
  const detail = sanitizeText(
    payload.note,
    action === "approve_remediation"
      ? "Admin approved remediation for supervised apply."
      : action === "decline_remediation"
        ? "Admin declined remediation and escalated."
        : `Admin action: ${action}.`,
  );

  await query(
    `UPDATE support_ticket
     SET status = $1,
         updated_at = now(),
         resolved_at = CASE WHEN $1 IN ('resolved', 'answered') THEN now() ELSE resolved_at END,
         closed_at = CASE WHEN $1 = 'closed' THEN now() ELSE closed_at END
     WHERE id = $2`,
    [nextStatus, ticket.id],
  );

  await query(
    `INSERT INTO support_ticket_event (id, ticket_id, actor_type, step, kind, from_status, to_status, detail)
     VALUES ($1, $2, 'admin', 'admin_action', $3, $4, $5, $6)`,
    [makeId("sup_evt"), ticket.id, action, ticket.status, nextStatus, detail],
  );

  if (action === "approve_remediation" || action === "decline_remediation") {
    await query(
      `UPDATE support_remediation
       SET status = $1,
           approved_by = $2,
           applied_at = CASE WHEN $1 = 'applied' THEN now() ELSE applied_at END
       WHERE ticket_id = $3 AND status = 'proposed'`,
      [action === "approve_remediation" ? "applied" : "declined", payload.actor ?? "admin", ticket.id],
    );
  }

  return getSupportTicketStatus(payload.ticketNumber);
}
