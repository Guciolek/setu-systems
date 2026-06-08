"use client";

import {
  Activity,
  AlertTriangle,
  BarChart3,
  BookOpen,
  CheckCircle2,
  Clock3,
  Cloud,
  Database,
  GitPullRequest,
  LifeBuoy,
  LockKeyhole,
  LogOut,
  Search,
  ShieldCheck,
  Ticket,
} from "lucide-react";
import { FormEvent, useEffect, useMemo, useState } from "react";
import { AskSetuManualWidget } from "@/components/AskSetuManualWidget";
import { ReportIssueButton } from "@/components/ReportIssueButton";
import type {
  SupportKbArticle,
  SupportKnownError,
  SupportMetricSnapshot,
  SupportPrLink,
  SupportProblem,
  SupportRemediation,
  SupportTicket,
  SupportTicketEvent,
  SupportTicketMessage,
} from "@/lib/supportRepository";

type SupportUser = {
  id: string;
  name: string;
  email: string;
  role: "admin" | "team";
};

type SupportState = {
  tickets: SupportTicket[];
  events: SupportTicketEvent[];
  messages: SupportTicketMessage[];
  prLinks: SupportPrLink[];
  remediations: SupportRemediation[];
  kbArticles: SupportKbArticle[];
  knownErrors: SupportKnownError[];
  problems: SupportProblem[];
  metrics: SupportMetricSnapshot[];
};

type SupportPayload = {
  user: SupportUser;
  state: SupportState;
};

type TabId = "overview" | "tickets" | "cost" | "health" | "knowledge" | "audit";

const navItems: Array<{ id: TabId; label: string; icon: typeof Activity }> = [
  { id: "overview", label: "Overview", icon: BarChart3 },
  { id: "tickets", label: "Tickets", icon: Ticket },
  { id: "cost", label: "Cloud cost", icon: Cloud },
  { id: "health", label: "System health", icon: Activity },
  { id: "knowledge", label: "Knowledge", icon: BookOpen },
  { id: "audit", label: "Audit", icon: Clock3 },
];

const tabPathById: Record<TabId, string> = {
  overview: "/support",
  tickets: "/support/tickets",
  cost: "/support/cost",
  health: "/support/health",
  knowledge: "/support/knowledge",
  audit: "/support/audit",
};

const tabIdByPath: Record<string, TabId> = {
  "/": "overview",
  "/tickets": "tickets",
  "/cost": "cost",
  "/health": "health",
  "/knowledge": "knowledge",
  "/audit": "audit",
};

function tabFromPathname(pathname: string): TabId {
  const withoutBase = pathname.startsWith("/support") ? pathname.slice("/support".length) || "/" : pathname;
  const normalized = withoutBase.replace(/\/+$/, "") || "/";
  return tabIdByPath[normalized] ?? "overview";
}

async function supportRequestJson<T>(url: string, options?: RequestInit): Promise<T> {
  const response = await fetch(url, {
    ...options,
    headers: {
      "Content-Type": "application/json",
      ...(options?.headers ?? {}),
    },
  });
  const payload = await response.json().catch(() => ({}));
  if (!response.ok) {
    throw new Error(payload.error ?? response.statusText);
  }
  return payload as T;
}

function statusTone(status: string) {
  if (["resolved", "answered", "closed"].includes(status)) return "success";
  if (["pr_open", "remediation_proposed", "triaging", "queued"].includes(status)) return "warn";
  if (status === "escalated") return "purple";
  return "gray";
}

function typeTone(type: string) {
  if (type === "incident") return "danger";
  if (type === "data_issue") return "warn";
  if (type === "question") return "blue";
  if (type === "limitation") return "purple";
  return "gray";
}

function priorityTone(priority: string) {
  if (priority === "P1") return "danger";
  if (priority === "P2") return "warn";
  if (priority === "P3") return "blue";
  return "gray";
}

function labelize(value?: string | null) {
  return String(value || "not captured").replaceAll("_", " ");
}

function formatDateTime(value?: string | null) {
  if (!value) return "Not set";
  const parsed = new Date(value);
  if (Number.isNaN(parsed.getTime())) return "Not set";
  return new Intl.DateTimeFormat("en-US", {
    month: "short",
    day: "numeric",
    hour: "numeric",
    minute: "2-digit",
  }).format(parsed);
}

function metricValue(metrics: SupportMetricSnapshot[], key: string, fallback: string) {
  return metrics.find((metric) => metric.metric_key === key)?.value_text ?? fallback;
}

export function SetuSupportPortal() {
  const [payload, setPayload] = useState<SupportPayload | null>(null);
  const [loading, setLoading] = useState(true);
  const [loginError, setLoginError] = useState("");
  const [toast, setToast] = useState("");
  const [activeTab, setActiveTab] = useState<TabId>(() =>
    typeof window === "undefined" ? "overview" : tabFromPathname(window.location.pathname),
  );
  const [query, setQuery] = useState("");
  const [filter, setFilter] = useState("open");
  const [selectedTicketNumber, setSelectedTicketNumber] = useState("");

  const state = payload?.state;
  const tickets = useMemo(() => state?.tickets ?? [], [state?.tickets]);
  const openTickets = tickets.filter((ticket) => !["resolved", "answered", "closed"].includes(ticket.status));
  const p1Count = tickets.filter((ticket) => ticket.priority === "P1" && !["resolved", "closed"].includes(ticket.status)).length;
  const selectedTicket = tickets.find((ticket) => ticket.ticket_number === selectedTicketNumber) ?? null;

  const filteredTickets = useMemo(() => {
    const normalized = query.trim().toLowerCase();
    return tickets.filter((ticket) => {
      const filterMatch = filter === "all"
        ? true
        : filter === "open"
          ? !["resolved", "answered", "closed"].includes(ticket.status)
          : ticket.status === filter || ticket.ai_type === filter || ticket.source_portal === filter;
      const haystack = [
        ticket.ticket_number,
        ticket.title,
        ticket.source_portal,
        ticket.ai_type,
        ticket.status,
        ticket.reporter_ref,
      ].join(" ").toLowerCase();
      return filterMatch && (!normalized || haystack.includes(normalized));
    });
  }, [tickets, filter, query]);

  const refresh = async () => {
    try {
      const nextPayload = await supportRequestJson<SupportPayload>("/api/support/admin/state");
      setPayload(nextPayload);
    } catch {
      setPayload(null);
    } finally {
      setLoading(false);
    }
  };

  useEffect(() => {
    void refresh();
  }, []);

  useEffect(() => {
    document.title = activeTab === "overview" ? "setu support" : `setu support - ${activeTab}`;
  }, [activeTab]);

  useEffect(() => {
    const onPopState = () => setActiveTab(tabFromPathname(window.location.pathname));
    window.addEventListener("popstate", onPopState);
    return () => window.removeEventListener("popstate", onPopState);
  }, []);

  function navigateToTab(tab: TabId) {
    setActiveTab(tab);
    setSelectedTicketNumber("");
    if (typeof window !== "undefined" && window.location.pathname !== tabPathById[tab]) {
      window.history.pushState({ tab }, "", tabPathById[tab]);
    }
  }

  function showToast(message: string) {
    setToast(message);
    window.setTimeout(() => setToast(""), 2600);
  }

  async function login(event: FormEvent<HTMLFormElement>) {
    event.preventDefault();
    const form = new FormData(event.currentTarget);
    setLoginError("");
    try {
      await supportRequestJson("/api/support/auth/login", {
        method: "POST",
        body: JSON.stringify({
          email: form.get("email"),
          password: form.get("password"),
        }),
      });
      await refresh();
      showToast("Signed in");
    } catch (error) {
      setLoginError(error instanceof Error ? error.message : "Could not sign in");
    }
  }

  async function logout() {
    await supportRequestJson("/api/support/auth/logout", { method: "POST" }).catch(() => undefined);
    setPayload(null);
    showToast("Signed out");
  }

  async function runTicketAction(ticket: SupportTicket, action: string, note?: string) {
    await supportRequestJson(`/api/support/admin/tickets/${encodeURIComponent(ticket.ticket_number)}`, {
      method: "PATCH",
      body: JSON.stringify({ action, note }),
    });
    await refresh();
    showToast("Support action recorded");
  }

  if (loading) {
    return <div className="support-loading">Loading setu support...</div>;
  }

  if (!payload) {
    return (
      <>
        <div className="discover-shell support-shell">
          <div className="auth-shell">
            <div className="auth-grid">
              <section className="auth-hero">
                <div className="wordmark discover-login-logo" aria-label="setu support">
                  <span className="letters">setu</span>
                  <span className="deck" />
                  <span className="brand-sub">setu support</span>
                </div>
                <div className="auth-kicker">setu support</div>
                <h1>Controlled IT support and AIOps.</h1>
                <p className="auth-copy">
                  Ticket operations, human-gated AI reasoning, KB answers, PR review handoff, and cloud health in one admin portal.
                </p>
                <div className="auth-points">
                  <div className="auth-point"><LifeBuoy size={18} /> One intake queue for every portal.</div>
                  <div className="auth-point"><GitPullRequest size={18} /> AI can draft PRs, never merge them.</div>
                  <div className="auth-point"><ShieldCheck size={18} /> Data remediation stays admin-approved.</div>
                </div>
              </section>
              <form className="auth-card" onSubmit={login}>
                <div className="card-label">Support admin login</div>
                <h2>Sign in</h2>
                <p className="auth-note">Use the suite admin account for setu support.</p>
                <div className="field">
                  <label htmlFor="support-email">Email</label>
                  <input id="support-email" name="email" type="email" defaultValue="admin@discover.local" />
                </div>
                <div className="field">
                  <label htmlFor="support-password">Password</label>
                  <input id="support-password" name="password" type="password" defaultValue="discover123" />
                </div>
                {loginError ? <div className="pill danger">{loginError}</div> : null}
                <button className="btn btn-primary" style={{ width: "100%", justifyContent: "center", marginTop: 14 }} type="submit">
                  <LockKeyhole size={15} />
                  Sign in
                </button>
              </form>
            </div>
          </div>
          {toast ? <div className="toast">{toast}</div> : null}
        </div>
        <AskSetuManualWidget portal="support" meta={["Admin guide"]} />
        <ReportIssueButton portal="support" />
      </>
    );
  }

  return (
    <div className="discover-shell support-shell">
      <div className="app">
        <aside className="sidebar">
          <div className="logo-wrap">
            <button className="wordmark logo-home" onClick={() => navigateToTab("overview")} type="button">
              <span className="letters">setu</span>
              <span className="deck" />
              <span className="brand-sub">setu support</span>
            </button>
          </div>
          <div className="nav-label">IT support</div>
          {navItems.map((item) => {
            const Icon = item.icon;
            return (
              <button
                className={`nav-item ${activeTab === item.id ? "active" : ""}`}
                key={item.id}
                onClick={() => navigateToTab(item.id)}
                type="button"
              >
                <Icon size={16} />
                {item.label}
                {item.id === "tickets" ? <span className="badge">{openTickets.length}</span> : null}
              </button>
            );
          })}
          <div className="sidebar-foot">
            <div className="chip"><CheckCircle2 size={14} /> Pipeline controlled</div>
            <div style={{ marginTop: 8 }}>{payload.user.name}</div>
          </div>
        </aside>

        <main className="main">
          <div className="topbar">
            <div>
              <h1>{selectedTicket ? selectedTicket.ticket_number : topbarTitle(activeTab)}</h1>
              <div className="sub">{selectedTicket ? selectedTicket.title : topbarSubtitle(activeTab)}</div>
            </div>
            <div className="topbar-right">
              {p1Count ? <span className="chip danger"><AlertTriangle size={14} /> {p1Count} P1</span> : null}
              <span className="chip"><Database size={14} /> Lean DB queue</span>
              <button className="btn btn-ghost" type="button" onClick={logout}>
                <LogOut size={15} />
                Sign out
              </button>
            </div>
          </div>

          <div className="content">
            {selectedTicket ? (
              <TicketDetail
                ticket={selectedTicket}
                events={state?.events.filter((event) => event.ticket_id === selectedTicket.id) ?? []}
                messages={state?.messages.filter((message) => message.ticket_id === selectedTicket.id) ?? []}
                prLinks={state?.prLinks.filter((link) => link.ticket_id === selectedTicket.id) ?? []}
                remediations={state?.remediations.filter((remediation) => remediation.ticket_id === selectedTicket.id) ?? []}
                onBack={() => setSelectedTicketNumber("")}
                onAction={runTicketAction}
              />
            ) : null}

            {!selectedTicket && activeTab === "overview" ? (
              <OverviewView state={state} openTickets={openTickets} onOpenTickets={() => navigateToTab("tickets")} />
            ) : null}

            {!selectedTicket && activeTab === "tickets" ? (
              <TicketsView
                tickets={filteredTickets}
                filter={filter}
                query={query}
                onFilter={setFilter}
                onQuery={setQuery}
                onOpen={(ticket) => setSelectedTicketNumber(ticket.ticket_number)}
              />
            ) : null}

            {!selectedTicket && activeTab === "cost" ? <CostView metrics={state?.metrics ?? []} /> : null}
            {!selectedTicket && activeTab === "health" ? <HealthView metrics={state?.metrics ?? []} /> : null}
            {!selectedTicket && activeTab === "knowledge" ? (
              <KnowledgeView
                articles={state?.kbArticles ?? []}
                knownErrors={state?.knownErrors ?? []}
                problems={state?.problems ?? []}
              />
            ) : null}
            {!selectedTicket && activeTab === "audit" ? <AuditView events={state?.events ?? []} tickets={tickets} /> : null}
          </div>
        </main>
        <AskSetuManualWidget portal="support" meta={[`${openTickets.length} open`, `${state?.kbArticles.length ?? 0} KB`]} />
        <ReportIssueButton portal="support" />
        {toast ? <div className="toast">{toast}</div> : null}
      </div>
    </div>
  );
}

function topbarTitle(tab: TabId) {
  const titles: Record<TabId, string> = {
    overview: "Overview",
    tickets: "Tickets",
    cost: "Cloud cost",
    health: "System health",
    knowledge: "Knowledge",
    audit: "Audit",
  };
  return titles[tab];
}

function topbarSubtitle(tab: TabId) {
  const subtitles: Record<TabId, string> = {
    overview: "Ticket operations, controlled AI pipeline, and support health at a glance.",
    tickets: "One queue across Finance, Discover, Customer, Media, and Referral.",
    cost: "Cloud spend placeholders designed for Cost Explorer and CUR integration.",
    health: "Availability, latency, alarms, queue health, and deploy correlation.",
    knowledge: "KB articles, known errors, and recurring problem records.",
    audit: "Append-only AI, system, and admin trail.",
  };
  return subtitles[tab];
}

function OverviewView({ state, openTickets, onOpenTickets }: { state?: SupportState; openTickets: SupportTicket[]; onOpenTickets: () => void }) {
  const metrics = state?.metrics ?? [];
  const tickets = state?.tickets ?? [];
  const p1 = tickets.filter((ticket) => ticket.priority === "P1" && !["closed", "resolved"].includes(ticket.status)).length;
  const escalated = tickets.filter((ticket) => ticket.status === "escalated").length;

  return (
    <>
      <div className="support-metrics-grid">
        <SupportMetric label="Open tickets" value={openTickets.length} detail={`${p1} P1 active`} tone="warn" />
        <SupportMetric label="SLA at risk" value={p1 + escalated} detail="P1 + escalations" tone="danger" />
        <SupportMetric label="Auto-resolved" value={metricValue(metrics, "auto_resolved", "64%")} detail="last 30 days" tone="success" />
        <SupportMetric label="MTD cloud spend" value={metricValue(metrics, "mtd_spend", "$4,820")} detail="Cost Explorer target" tone="ink" />
      </div>
      <div className="support-two-col">
        <section className="card support-card">
          <div className="section-head">
            <h2>Live queue</h2>
            <button className="btn btn-ghost" type="button" onClick={onOpenTickets}>Open tickets</button>
          </div>
          <SupportTicketRows tickets={tickets.slice(0, 5)} onOpen={onOpenTickets} compact />
        </section>
        <section className="card support-card">
          <div className="section-head">
            <h2>Controlled pipeline</h2>
            <span className="chip">Lean now</span>
          </div>
          <div className="support-pipeline">
            {["Ingest", "Classify", "Enrich", "Route", "Human gate", "Close and learn"].map((step, index) => (
              <div className="support-pipeline-step" key={step}>
                <span>{index + 1}</span>
                <strong>{step}</strong>
              </div>
            ))}
          </div>
          <p className="support-copy">
            This build starts with a DB-backed queue and human-gated admin console. The AWS scale target is SQS FIFO, Step Functions, Lambda, Bedrock, CloudWatch, X-Ray, Cost Explorer, and CUR.
          </p>
        </section>
      </div>
      <section className="card support-card">
        <div className="section-head">
          <h2>Guardrails</h2>
          <span className="chip"><ShieldCheck size={14} /> Human authority</span>
        </div>
        <div className="support-guardrail-grid">
          <div><strong>No autonomous merge</strong><span>AI can draft PRs, but humans review and merge.</span></div>
          <div><strong>No production data mutation</strong><span>Data remediation requires admin approval and audit.</span></div>
          <div><strong>Read-only enrichment</strong><span>Logs, code, metrics, and KB are used as evidence, not open-ended tooling.</span></div>
          <div><strong>Confidence gated</strong><span>Low-confidence or access requests escalate to support admins.</span></div>
        </div>
      </section>
    </>
  );
}

function TicketsView({
  tickets,
  filter,
  query,
  onFilter,
  onQuery,
  onOpen,
}: {
  tickets: SupportTicket[];
  filter: string;
  query: string;
  onFilter: (filter: string) => void;
  onQuery: (query: string) => void;
  onOpen: (ticket: SupportTicket) => void;
}) {
  const filters = [
    ["open", "Open"],
    ["all", "All"],
    ["incident", "Incidents"],
    ["data_issue", "Data"],
    ["question", "Questions"],
    ["limitation", "Limitations"],
    ["escalated", "Escalated"],
  ];

  return (
    <section className="section">
      <div className="section-head">
        <h2>Support queue</h2>
        <span className="chip">{tickets.length} visible</span>
      </div>
      <div className="support-filter-row">
        <div className="search-wrap">
          <Search size={19} />
          <input value={query} onChange={(event) => onQuery(event.target.value)} placeholder="Search tickets, portals, status, reporter" />
          <span>ENTER</span>
        </div>
        <div className="support-segments">
          {filters.map(([value, label]) => (
            <button className={filter === value ? "active" : ""} key={value} type="button" onClick={() => onFilter(value)}>
              {label}
            </button>
          ))}
        </div>
      </div>
      <div className="card sheet-wrap">
        <SupportTicketRows tickets={tickets} onOpen={onOpen} />
      </div>
    </section>
  );
}

function SupportTicketRows({
  tickets,
  onOpen,
  compact = false,
}: {
  tickets: SupportTicket[];
  onOpen: (ticket: SupportTicket) => void;
  compact?: boolean;
}) {
  if (!tickets.length) return <div className="empty">No tickets in this view.</div>;

  return (
    <div className={compact ? "support-compact-sheet" : "sheet"}>
      {!compact ? (
        <div className="trow head support-ticket-grid">
          <span>Priority</span>
          <span>Ticket</span>
          <span>Portal</span>
          <span>Type</span>
          <span>Status</span>
          <span>SLA</span>
        </div>
      ) : null}
      {tickets.map((ticket) => {
        if (compact) {
          return (
            <button className="support-compact-ticket-row" key={ticket.id} type="button" onClick={() => onOpen(ticket)}>
              <span className={`pill ${priorityTone(ticket.priority)}`}>{ticket.priority}</span>
              <span>
                <span className="mono">{ticket.ticket_number}</span>
                <span className="sub">{ticket.title}</span>
              </span>
              <span className="pill gray">{ticket.source_portal}</span>
            </button>
          );
        }

        return (
          <button className="trow support-ticket-grid support-ticket-row" key={ticket.id} type="button" onClick={() => onOpen(ticket)}>
            <span className={`pill ${priorityTone(ticket.priority)}`}>{ticket.priority}</span>
            <span>
              <span className="mono">{ticket.ticket_number}</span>
              <span className="sub">{ticket.title}</span>
            </span>
            <span className="pill gray">{ticket.source_portal}</span>
            <span className={`pill ${typeTone(ticket.ai_type)}`}>{labelize(ticket.ai_type)}</span>
            <span className={`pill ${statusTone(ticket.status)}`}>{labelize(ticket.status)}</span>
            <span className="mono sub">{ticket.sla_first_response_due ? formatDateTime(ticket.sla_first_response_due) : "No SLA"}</span>
          </button>
        );
      })}
    </div>
  );
}

function TicketDetail({
  ticket,
  events,
  messages,
  prLinks,
  remediations,
  onBack,
  onAction,
}: {
  ticket: SupportTicket;
  events: SupportTicketEvent[];
  messages: SupportTicketMessage[];
  prLinks: SupportPrLink[];
  remediations: SupportRemediation[];
  onBack: () => void;
  onAction: (ticket: SupportTicket, action: string, note?: string) => Promise<void>;
}) {
  return (
    <>
      <button className="btn btn-ghost" type="button" onClick={onBack}>Back to queue</button>
      <section className="card support-card support-detail-card">
        <div className="section-head">
          <div>
            <div className="card-label">{ticket.ticket_number}</div>
            <h2>{ticket.title}</h2>
          </div>
          <div className="support-pill-row">
            <span className={`pill ${priorityTone(ticket.priority)}`}>{ticket.priority}</span>
            <span className={`pill ${statusTone(ticket.status)}`}>{labelize(ticket.status)}</span>
          </div>
        </div>
        <div className="support-detail-grid">
          <SupportValue label="Portal" value={ticket.source_portal} />
          <SupportValue label="Type" value={labelize(ticket.ai_type)} />
          <SupportValue label="Confidence" value={`${Math.round(Number(ticket.confidence) * 100)}%`} />
          <SupportValue label="Reporter" value={ticket.reporter_ref || ticket.reporter_type} />
          <SupportValue label="SLA first response" value={formatDateTime(ticket.sla_first_response_due)} />
          <SupportValue label="Created" value={formatDateTime(ticket.created_at)} />
        </div>
        <div className="support-description">
          <strong>User report</strong>
          <p>{ticket.description_redacted}</p>
        </div>
      </section>

      <section className="card support-card">
        <div className="section-head">
          <h2>AI reasoning trail</h2>
          <span className="chip">Read-only evidence</span>
        </div>
        <div className="support-trail">
          {events.map((event) => (
            <div className={`support-trail-step ${event.actor_type}`} key={event.id}>
              <span />
              <div>
                <strong>{event.step} · {labelize(event.kind)}</strong>
                <p>{event.detail}</p>
                <small>{formatDateTime(event.created_at)}</small>
              </div>
            </div>
          ))}
          {!events.length ? <div className="empty">No reasoning events yet.</div> : null}
        </div>
      </section>

      {prLinks.length ? (
        <section className="card support-card">
          <div className="section-head">
            <h2>PR for human review</h2>
            <span className="chip warn">No auto-merge</span>
          </div>
          {prLinks.map((link) => (
            <div className="support-action-card" key={link.id}>
              <GitPullRequest size={19} />
              <div>
                <strong>{link.repo} {link.pr_number}</strong>
                <span>{link.branch} · {link.state}</span>
              </div>
              {link.url ? <a className="btn btn-ghost" href={link.url} target="_blank" rel="noreferrer">Review</a> : null}
            </div>
          ))}
        </section>
      ) : null}

      {remediations.length ? (
        <section className="card support-card">
          <div className="section-head">
            <h2>Human-gated remediation</h2>
            <span className="chip warn">Approval required</span>
          </div>
          {remediations.map((remediation) => (
            <div className="support-remediation" key={remediation.id}>
              <AlertTriangle size={19} />
              <div>
                <strong>{remediation.summary}</strong>
                <span>{remediation.script_ref || "Script reference not captured"} · {remediation.status}</span>
              </div>
              {remediation.status === "proposed" ? (
                <div className="support-remediation-actions">
                  <button className="btn btn-primary" type="button" onClick={() => void onAction(ticket, "approve_remediation")}>Approve</button>
                  <button className="btn btn-ghost" type="button" onClick={() => void onAction(ticket, "decline_remediation")}>Decline</button>
                </div>
              ) : null}
            </div>
          ))}
        </section>
      ) : null}

      <section className="card support-card">
        <div className="section-head">
          <h2>Messages and admin controls</h2>
          <span className="chip">{messages.length} messages</span>
        </div>
        <div className="support-message-list">
          {messages.map((message) => (
            <div className="support-message" key={message.id}>
              <strong>{labelize(message.direction)}</strong>
              <p>{message.body}</p>
            </div>
          ))}
          {!messages.length ? <div className="empty">No messages yet.</div> : null}
        </div>
        <div className="support-admin-actions">
          <button className="btn btn-ghost" type="button" onClick={() => void onAction(ticket, "escalate")}>Escalate</button>
          <button className="btn btn-ghost" type="button" onClick={() => void onAction(ticket, "mark_answered")}>Mark answered</button>
          <button className="btn btn-ghost" type="button" onClick={() => void onAction(ticket, "close")}>Close</button>
          <button className="btn btn-ghost" type="button" onClick={() => void onAction(ticket, "reopen")}>Reopen</button>
        </div>
      </section>
    </>
  );
}

function CostView({ metrics }: { metrics: SupportMetricSnapshot[] }) {
  const rows: Array<[string, string, number]> = [
    ["ECS Fargate", "$1,840", 100],
    ["RDS Postgres", "$1,260", 68],
    ["Bedrock / AI", metricValue(metrics, "bedrock", "$612"), 33],
    ["Data transfer", "$410", 22],
    ["CloudWatch", "$320", 17],
    ["S3 + SES", "$378", 20],
  ];
  const portalRows: Array<[string, string, number]> = [
    ["Finance", "$1,900", 100],
    ["Discover", "$1,420", 75],
    ["Referral", "$480", 25],
    ["Media", "$360", 19],
    ["Customer", "$300", 16],
    ["Support", "$260", 14],
  ];

  return (
    <>
      <div className="support-metrics-grid">
        <SupportMetric label="Spend MTD" value={metricValue(metrics, "mtd_spend", "$4,820")} detail="current month" tone="ink" />
        <SupportMetric label="Forecast" value={metricValue(metrics, "forecast", "$7,100")} detail="month-end" tone="warn" />
        <SupportMetric label="Cost / ticket" value="$3.10" detail="AI + infra placeholder" tone="success" />
        <SupportMetric label="AI / Bedrock" value={metricValue(metrics, "bedrock", "$612")} detail="budget tracked" tone="purple" />
      </div>
      <div className="support-two-col">
        <BarCard title="By AWS service" rows={rows} />
        <BarCard title="By portal tag" rows={portalRows} />
      </div>
      <section className="card support-card">
        <div className="section-head">
          <h2>AWS target integration</h2>
          <span className="chip">Cost Explorer + CUR</span>
        </div>
        <p className="support-copy">
          Production should source these tiles from Cost Explorer API and CUR delivered to S3/Athena, with cost-allocation tags per portal and explicit AI pipeline spend.
        </p>
      </section>
    </>
  );
}

function HealthView({ metrics }: { metrics: SupportMetricSnapshot[] }) {
  const rows = [
    ["Finance", "p50 120 · p95 410 · p99 880 ms", 54, false],
    ["Discover", "p50 90 · p95 520 · p99 1200 ms", 82, true],
    ["Referral", "p50 60 · p95 150 · p99 300 ms", 26, false],
    ["Media", "p50 70 · p95 210 · p99 420 ms", 35, false],
    ["Customer", "p50 80 · p95 240 · p99 500 ms", 40, false],
  ] as const;

  return (
    <>
      <div className="support-metrics-grid">
        <SupportMetric label="Availability" value={metricValue(metrics, "availability", "99.94%")} detail="30-day" tone="success" />
        <SupportMetric label="p95 latency" value={metricValue(metrics, "p95_latency", "412 ms")} detail="all systems" tone="warn" />
        <SupportMetric label="Error rate" value={metricValue(metrics, "error_rate", "0.6%")} detail="4xx + 5xx" tone="danger" />
        <SupportMetric label="Queue depth" value={metricValue(metrics, "queue_depth", "3")} detail="oldest: 2 min" tone="ink" />
      </div>
      <section className="card support-card">
        <div className="section-head">
          <h2>Latency by system</h2>
          <span className="chip">p50 / p95 / p99</span>
        </div>
        {rows.map(([portal, detail, width, alert]) => (
          <div className="support-bar-row" key={portal}>
            <span>{portal}{alert ? <i>slowing</i> : null}</span>
            <div><b style={{ width: `${width}%` }} /></div>
            <strong>{detail}</strong>
          </div>
        ))}
      </section>
      <div className="support-two-col">
        <section className="card support-card">
          <div className="section-head"><h2>Active alarms</h2></div>
          <div className="support-alarm danger"><AlertTriangle size={16} /> Discover p95 over 1s · 12 min</div>
          <div className="support-alarm warn"><AlertTriangle size={16} /> Discover 5xx rate · 10 min</div>
        </section>
        <section className="card support-card">
          <div className="section-head"><h2>Queue and jobs</h2></div>
          <SupportValue label="Ticket queue depth" value={metricValue(metrics, "queue_depth", "3")} />
          <SupportValue label="Pipeline workers" value="healthy" />
          <SupportValue label="Recent deploy" value="discover@a3f9 · 8 min ago" />
        </section>
      </div>
    </>
  );
}

function KnowledgeView({
  articles,
  knownErrors,
  problems,
}: {
  articles: SupportKbArticle[];
  knownErrors: SupportKnownError[];
  problems: SupportProblem[];
}) {
  return (
    <div className="support-two-col">
      <section className="card support-card">
        <div className="section-head">
          <h2>Help articles</h2>
          <span className="chip">{articles.length} KB</span>
        </div>
        {articles.map((article) => (
          <div className="support-list-row" key={article.id}>
            <div><strong>{article.id} · {article.title}</strong><span>{article.portal} · v{article.version}</span></div>
            <span className="pill gray">{article.tags.slice(0, 2).join(", ")}</span>
          </div>
        ))}
      </section>
      <section className="card support-card">
        <div className="section-head">
          <h2>Problems and known errors</h2>
          <span className="chip">{problems.length + knownErrors.length} records</span>
        </div>
        {problems.map((problem) => (
          <div className="support-list-row" key={problem.id}>
            <div><strong>{problem.id} · {problem.summary}</strong><span>{problem.ticket_count} tickets · {problem.status}</span></div>
          </div>
        ))}
        {knownErrors.map((error) => (
          <div className="support-list-row" key={error.id}>
            <div><strong>{error.id} · {error.summary}</strong><span>{error.workaround}</span></div>
          </div>
        ))}
      </section>
    </div>
  );
}

function AuditView({ events, tickets }: { events: SupportTicketEvent[]; tickets: SupportTicket[] }) {
  const ticketById = new Map(tickets.map((ticket) => [ticket.id, ticket.ticket_number]));
  return (
    <section className="card support-card">
      <div className="section-head">
        <h2>Pipeline and admin audit</h2>
        <span className="chip">{events.length} events</span>
      </div>
      <div className="sheet">
        <div className="trow head support-audit-grid">
          <span>Time</span>
          <span>Actor</span>
          <span>Ticket</span>
          <span>Step</span>
          <span>Detail</span>
        </div>
        {events.slice().reverse().map((event) => (
          <div className="trow support-audit-grid" key={event.id}>
            <span className="mono">{formatDateTime(event.created_at)}</span>
            <span className={`pill ${event.actor_type === "ai" ? "purple" : event.actor_type === "admin" ? "blue" : "gray"}`}>{event.actor_type}</span>
            <span className="mono">{ticketById.get(event.ticket_id) ?? event.ticket_id}</span>
            <span>{event.step}</span>
            <span className="sub">{event.detail}</span>
          </div>
        ))}
      </div>
    </section>
  );
}

function SupportMetric({ label, value, detail, tone }: { label: string; value: string | number; detail: string; tone: string }) {
  return (
    <div className={`support-metric ${tone}`}>
      <span>{label}</span>
      <strong>{value}</strong>
      <p>{detail}</p>
    </div>
  );
}

function SupportValue({ label, value }: { label: string; value: string }) {
  return (
    <div className="support-value">
      <span>{label}</span>
      <strong>{value}</strong>
    </div>
  );
}

function BarCard({ title, rows }: { title: string; rows: Array<[string, string, number]> }) {
  return (
    <section className="card support-card">
      <div className="section-head"><h2>{title}</h2></div>
      {rows.map(([label, value, width]) => (
        <div className="support-bar-row" key={label}>
          <span>{label}</span>
          <div><b style={{ width: `${width}%` }} /></div>
          <strong>{value}</strong>
        </div>
      ))}
    </section>
  );
}
