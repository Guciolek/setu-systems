CREATE SEQUENCE IF NOT EXISTS support_ticket_number_seq START WITH 201;

CREATE TABLE IF NOT EXISTS support_ticket (
  id TEXT PRIMARY KEY,
  ticket_number TEXT UNIQUE NOT NULL,
  source_portal TEXT NOT NULL,
  source_url TEXT,
  app_version TEXT,
  correlation_id TEXT,
  reporter_type TEXT NOT NULL DEFAULT 'portal_user',
  reporter_ref TEXT,
  title TEXT NOT NULL,
  description_redacted TEXT NOT NULL,
  category_hint TEXT NOT NULL DEFAULT 'other',
  ai_type TEXT NOT NULL DEFAULT 'incident',
  ai_severity TEXT NOT NULL DEFAULT 'medium',
  priority TEXT NOT NULL DEFAULT 'P3',
  confidence NUMERIC(5, 2) NOT NULL DEFAULT 0,
  affected_system TEXT,
  suspected_area TEXT,
  status TEXT NOT NULL DEFAULT 'queued',
  sla_first_response_due TIMESTAMPTZ,
  sla_resolution_due TIMESTAMPTZ,
  email_opt_in BOOLEAN NOT NULL DEFAULT FALSE,
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  resolved_at TIMESTAMPTZ,
  closed_at TIMESTAMPTZ
);

CREATE INDEX IF NOT EXISTS support_ticket_status_idx
  ON support_ticket (status, priority, created_at DESC);

CREATE INDEX IF NOT EXISTS support_ticket_portal_idx
  ON support_ticket (source_portal, created_at DESC);

CREATE TABLE IF NOT EXISTS support_ticket_context (
  ticket_id TEXT NOT NULL REFERENCES support_ticket(id) ON DELETE CASCADE,
  key TEXT NOT NULL,
  value TEXT NOT NULL,
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  PRIMARY KEY (ticket_id, key)
);

CREATE TABLE IF NOT EXISTS support_ticket_event (
  id TEXT PRIMARY KEY,
  ticket_id TEXT NOT NULL REFERENCES support_ticket(id) ON DELETE CASCADE,
  actor_type TEXT NOT NULL CHECK (actor_type IN ('user', 'ai', 'admin', 'system')),
  step TEXT NOT NULL,
  kind TEXT NOT NULL,
  from_status TEXT,
  to_status TEXT,
  detail TEXT NOT NULL,
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE INDEX IF NOT EXISTS support_ticket_event_ticket_idx
  ON support_ticket_event (ticket_id, created_at ASC);

CREATE TABLE IF NOT EXISTS support_ticket_message (
  id TEXT PRIMARY KEY,
  ticket_id TEXT NOT NULL REFERENCES support_ticket(id) ON DELETE CASCADE,
  direction TEXT NOT NULL CHECK (direction IN ('to_user', 'from_user', 'internal')),
  body TEXT NOT NULL,
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE TABLE IF NOT EXISTS support_pr_link (
  id TEXT PRIMARY KEY,
  ticket_id TEXT NOT NULL REFERENCES support_ticket(id) ON DELETE CASCADE,
  repo TEXT NOT NULL,
  pr_number TEXT,
  branch TEXT NOT NULL,
  state TEXT NOT NULL DEFAULT 'drafted',
  url TEXT,
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE TABLE IF NOT EXISTS support_remediation (
  id TEXT PRIMARY KEY,
  ticket_id TEXT NOT NULL REFERENCES support_ticket(id) ON DELETE CASCADE,
  summary TEXT NOT NULL,
  script_ref TEXT,
  status TEXT NOT NULL DEFAULT 'proposed' CHECK (status IN ('proposed', 'approved', 'applied', 'declined')),
  approved_by TEXT,
  applied_at TIMESTAMPTZ,
  before_after_ref TEXT,
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE TABLE IF NOT EXISTS support_kb_article (
  id TEXT PRIMARY KEY,
  title TEXT NOT NULL,
  body TEXT NOT NULL,
  tags TEXT[] NOT NULL DEFAULT '{}',
  portal TEXT NOT NULL DEFAULT 'suite',
  version INTEGER NOT NULL DEFAULT 1,
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE TABLE IF NOT EXISTS support_known_error (
  id TEXT PRIMARY KEY,
  signature TEXT UNIQUE NOT NULL,
  summary TEXT NOT NULL,
  workaround TEXT NOT NULL,
  linked_problem_id TEXT
);

CREATE TABLE IF NOT EXISTS support_problem (
  id TEXT PRIMARY KEY,
  summary TEXT NOT NULL,
  root_cause TEXT,
  ticket_count INTEGER NOT NULL DEFAULT 0,
  status TEXT NOT NULL DEFAULT 'open',
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE TABLE IF NOT EXISTS support_metric_snapshot (
  id TEXT PRIMARY KEY,
  metric_group TEXT NOT NULL,
  metric_key TEXT NOT NULL,
  portal TEXT,
  label TEXT NOT NULL,
  value_numeric NUMERIC,
  value_text TEXT,
  detail TEXT,
  captured_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE INDEX IF NOT EXISTS support_metric_group_idx
  ON support_metric_snapshot (metric_group, portal, captured_at DESC);

INSERT INTO support_ticket (
  id, ticket_number, source_portal, source_url, app_version, correlation_id,
  reporter_type, reporter_ref, title, description_redacted, category_hint,
  ai_type, ai_severity, priority, confidence, affected_system, suspected_area,
  status, sla_first_response_due, sla_resolution_due, email_opt_in, created_at, updated_at
) VALUES
  (
    'sup_tkt_000118', 'IT-2026-000118', 'discover', '/discover',
    'local-dev', 'corr_discover_500', 'team', 'teammate@discover.local',
    'Discover page returns 500 for all users',
    'The Discover dashboard shows an error after a recent deploy.',
    'Technical issue', 'incident', 'high', 'P1', 0.81, 'discover', 'match api',
    'triaging', now() + interval '12 minutes', now() + interval '2 hours', FALSE,
    now() - interval '3 minutes', now() - interval '2 minutes'
  ),
  (
    'sup_tkt_000112', 'IT-2026-000112', 'finance', '/finance/receivables',
    'local-dev', 'corr_invoice_email', 'admin', 'admin',
    'Invoice email not sending to a client',
    'Invoice send failed for a client with no email on file.',
    'Technical issue', 'incident', 'medium', 'P2', 0.86, 'finance', 'invoice email',
    'pr_open', now() + interval '1 hour', now() + interval '8 hours', FALSE,
    now() - interval '2 hours', now() - interval '1 hour'
  ),
  (
    'sup_tkt_000114', 'IT-2026-000114', 'finance', '/finance/receivables',
    'local-dev', 'corr_payment_dup', 'admin', 'admin',
    'Payment does not match invoice',
    'A customer balance looks off because a payment appears counted twice.',
    'Data or reconciliation', 'data_issue', 'medium', 'P2', 0.74, 'finance', 'payment reconciliation',
    'remediation_proposed', now() + interval '3 hours', now() + interval '1 day', FALSE,
    now() - interval '4 hours', now() - interval '3 hours'
  ),
  (
    'sup_tkt_000113', 'IT-2026-000113', 'referral', '/referral',
    'local-dev', 'corr_referral_question', 'public', 'aanya@ascend.co',
    'How do I add a country code to a client phone?',
    'On the referral form the user cannot find where to set the country code.',
    'Question - how do I', 'question', 'low', 'P4', 0.93, 'referral', 'client phone',
    'answered', NULL, NULL, TRUE,
    now() - interval '5 hours', now() - interval '5 hours'
  ),
  (
    'sup_tkt_000116', 'IT-2026-000116', 'media', '/media',
    'local-dev', 'corr_media_pdf', 'media', 'writer1@media.local',
    'Export media report to PDF is missing',
    'The user wants a PDF export option in setu media.',
    'Other', 'limitation', 'low', 'P4', 0.88, 'media', 'report export',
    'escalated', NULL, NULL, FALSE,
    now() - interval '6 hours', now() - interval '5 hours'
  )
ON CONFLICT (ticket_number) DO NOTHING;

INSERT INTO support_ticket_event (
  id, ticket_id, actor_type, step, kind, from_status, to_status, detail, created_at
) VALUES
  ('sup_evt_118_1', 'sup_tkt_000118', 'ai', 'classify', 'classification', 'queued', 'triaging', 'Incident · Discover · 81% confidence.', now() - interval '2 minutes'),
  ('sup_evt_118_2', 'sup_tkt_000118', 'system', 'correlate', 'deploy_correlation', NULL, NULL, 'Matches a recent Discover deploy and an active 5xx alarm.', now() - interval '2 minutes'),
  ('sup_evt_112_1', 'sup_tkt_000112', 'ai', 'reason', 'pr_draft', 'triaging', 'pr_open', 'Root cause hypothesis: missing no-email guard on invoice send route. PR drafted; no merge.', now() - interval '70 minutes'),
  ('sup_evt_114_1', 'sup_tkt_000114', 'ai', 'diagnose', 'read_only_diagnostics', 'triaging', 'remediation_proposed', 'Read-only diagnostics found duplicate Zelle message ingestion; human approval required.', now() - interval '3 hours'),
  ('sup_evt_113_1', 'sup_tkt_000113', 'ai', 'answer', 'kb_answer', 'triaging', 'answered', 'Answered from KB-018 client phone and country code.', now() - interval '5 hours'),
  ('sup_evt_116_1', 'sup_tkt_000116', 'ai', 'route', 'limitation', 'triaging', 'escalated', 'PDF export is not available in Media yet; escalated as roadmap request.', now() - interval '5 hours')
ON CONFLICT (id) DO NOTHING;

INSERT INTO support_ticket_message (id, ticket_id, direction, body, created_at) VALUES
  ('sup_msg_113_1', 'sup_tkt_000113', 'to_user', 'Use the country-code dropdown next to the client phone field, then enter the phone number. Email or phone is enough to continue.', now() - interval '5 hours')
ON CONFLICT (id) DO NOTHING;

INSERT INTO support_pr_link (id, ticket_id, repo, pr_number, branch, state, url) VALUES
  ('sup_pr_112_1', 'sup_tkt_000112', 'dlk710/setu-systems', '#214', 'fix/invoice-email-guard', 'open', 'https://github.com/dlk710/setu-systems/pull/214')
ON CONFLICT (id) DO NOTHING;

INSERT INTO support_remediation (id, ticket_id, summary, script_ref, status, before_after_ref) VALUES
  ('sup_rem_114_1', 'sup_tkt_000114', 'Void duplicate payment PAY-2210 after human approval; affects one row.', 'runbooks/remediate-duplicate-payment.md', 'proposed', 'snapshots/payment-PAY-2210-before-after')
ON CONFLICT (id) DO NOTHING;

INSERT INTO support_kb_article (id, title, body, tags, portal, version) VALUES
  ('KB-018', 'Client phone and country code', 'On the referral client step, choose the country code next to the phone field, then enter the number. Email or phone is enough to continue.', ARRAY['referral','phone','country-code'], 'referral', 1),
  ('KB-007', 'Sending and resending invoices', 'Finance users can send invoice receipts from Receivables after outbound SMTP is configured in Settings.', ARRAY['finance','invoice','email'], 'finance', 1),
  ('KB-052', 'Assigning a media writer', 'Discover admins assign media briefs to writers from the Media panel. Writers see only assignment scoped data.', ARRAY['discover','media','assignment'], 'media', 1),
  ('KB-061', 'AskSetu read-only boundaries', 'AskSetu can explain workflows and summarize available portal state. It cannot mutate data, merge code, grant access, or send production emails autonomously.', ARRAY['asksetu','security','manual'], 'suite', 1)
ON CONFLICT (id) DO NOTHING;

INSERT INTO support_problem (id, summary, root_cause, ticket_count, status) VALUES
  ('PRB-004', 'Duplicate Zelle ingestion causes double-count', 'Duplicate provider message identifiers are not always deduped before payment apply.', 3, 'open'),
  ('PRB-002', 'Discover match latency under load', 'Opportunity scoring queries need pagination and cached match evidence for large inventories.', 5, 'investigating')
ON CONFLICT (id) DO NOTHING;

INSERT INTO support_known_error (id, signature, summary, workaround, linked_problem_id) VALUES
  ('KE-004', 'duplicate-zelle-message-id', 'Duplicate Zelle message id can create duplicate reconciliation rows.', 'Escalate to Finance admin; do not auto-apply data changes.', 'PRB-004'),
  ('KE-002', 'discover-match-slow-p95', 'Discover match API p95 can cross 1s during high inventory volume.', 'Use filters and prioritize active inventory while fix is reviewed.', 'PRB-002')
ON CONFLICT (signature) DO NOTHING;

INSERT INTO support_metric_snapshot (id, metric_group, metric_key, portal, label, value_numeric, value_text, detail) VALUES
  ('sup_met_cost_mtd', 'cost', 'mtd_spend', NULL, 'Spend MTD', 4820, '$4,820', 'Cost Explorer/CUR placeholder for current month'),
  ('sup_met_cost_forecast', 'cost', 'forecast', NULL, 'Forecast', 7100, '$7,100', 'Projected month-end spend'),
  ('sup_met_cost_bedrock', 'cost', 'bedrock', NULL, 'AI / Bedrock', 612, '$612', '13% of cloud spend'),
  ('sup_met_health_availability', 'health', 'availability', NULL, 'Availability', 99.94, '99.94%', '30-day service availability'),
  ('sup_met_health_p95', 'health', 'p95_latency', NULL, 'p95 latency', 412, '412 ms', 'All portal p95 latency'),
  ('sup_met_health_error_rate', 'health', 'error_rate', NULL, 'Error rate', 0.6, '0.6%', '4xx and 5xx aggregate'),
  ('sup_met_queue_depth', 'support', 'queue_depth', NULL, 'Ticket queue depth', 3, '3', 'Lean DB queue depth placeholder'),
  ('sup_met_ticket_auto', 'support', 'auto_resolved', NULL, 'Auto-resolved', 64, '64%', 'Last 30 days')
ON CONFLICT (id) DO NOTHING;
