"use client";

import { AlertCircle, CheckCircle2, LifeBuoy, X } from "lucide-react";
import { FormEvent, useMemo, useState } from "react";

type ReportIssueButtonProps = {
  portal: "finance" | "discover" | "customer" | "media" | "referral" | "support" | "systems";
};

const categoryOptions = [
  "Technical issue",
  "Data or reconciliation",
  "Question - how do I",
  "Access",
  "Billing-data",
  "Other",
];

export function ReportIssueButton({ portal }: ReportIssueButtonProps) {
  const [open, setOpen] = useState(false);
  const [title, setTitle] = useState("");
  const [description, setDescription] = useState("");
  const [categoryHint, setCategoryHint] = useState("Technical issue");
  const [severity, setSeverity] = useState("minor");
  const [reporterRef, setReporterRef] = useState("");
  const [emailOptIn, setEmailOptIn] = useState(false);
  const [submitting, setSubmitting] = useState(false);
  const [error, setError] = useState("");
  const [ticketNumber, setTicketNumber] = useState("");

  const canSubmit = useMemo(() => title.trim().length >= 4 && description.trim().length >= 10, [title, description]);

  async function submitIssue(event: FormEvent<HTMLFormElement>) {
    event.preventDefault();
    if (!canSubmit) return;

    setSubmitting(true);
    setError("");
    setTicketNumber("");
    try {
      const sourceUrl = typeof window === "undefined" ? "" : window.location.href;
      const response = await fetch("/api/support/tickets", {
        method: "POST",
        headers: { "Content-Type": "application/json" },
        body: JSON.stringify({
          sourcePortal: portal,
          sourceUrl,
          appVersion: "local-dev",
          correlationId: crypto.randomUUID(),
          reporterType: reporterRef.trim() ? "portal_user" : "anonymous",
          reporterRef,
          title,
          description,
          categoryHint,
          severity,
          emailOptIn,
          context: {
            path: typeof window === "undefined" ? "" : window.location.pathname,
            title: typeof document === "undefined" ? "" : document.title,
            language: typeof navigator === "undefined" ? "" : navigator.language,
          },
        }),
      });
      const payload = await response.json().catch(() => ({}));
      if (!response.ok) throw new Error(payload.error ?? "Unable to create ticket.");
      setTicketNumber(payload.ticket_number);
      setTitle("");
      setDescription("");
    } catch (nextError) {
      setError(nextError instanceof Error ? nextError.message : "Unable to create ticket.");
    } finally {
      setSubmitting(false);
    }
  }

  return (
    <div className={`support-report-shell ${open ? "open" : ""}`}>
      {open ? (
        <section className="support-report-panel">
          <div className="support-report-head">
            <div>
              <div className="ask-setu-kicker">Support intake</div>
              <h3>Report an issue</h3>
              <p>Creates a ticket number immediately; triage stays human-gated for fixes and data changes.</p>
            </div>
            <button className="ask-setu-close" type="button" onClick={() => setOpen(false)} aria-label="Close support intake">
              <X size={16} />
            </button>
          </div>

          {ticketNumber ? (
            <div className="support-ticket-confirmation">
              <CheckCircle2 size={24} />
              <div>
                <span>Ticket created</span>
                <strong>{ticketNumber}</strong>
                <p>Save this reference. Admins can track it in setu support.</p>
              </div>
            </div>
          ) : null}

          {error ? (
            <div className="support-report-error">
              <AlertCircle size={16} />
              {error}
            </div>
          ) : null}

          <form className="support-report-form" onSubmit={submitIssue}>
            <label>
              <span>Short title</span>
              <input value={title} onChange={(event) => setTitle(event.target.value)} placeholder="Example: Invoice email failed" />
            </label>
            <label>
              <span>Description</span>
              <textarea
                rows={4}
                value={description}
                onChange={(event) => setDescription(event.target.value)}
                placeholder="What happened, what did you expect, and which page were you on?"
              />
            </label>
            <div className="support-report-row">
              <label>
                <span>Category</span>
                <select value={categoryHint} onChange={(event) => setCategoryHint(event.target.value)}>
                  {categoryOptions.map((option) => <option key={option}>{option}</option>)}
                </select>
              </label>
              <label>
                <span>Severity</span>
                <select value={severity} onChange={(event) => setSeverity(event.target.value)}>
                  <option value="minor">Minor</option>
                  <option value="normal">Normal</option>
                  <option value="high">High</option>
                  <option value="blocked">I&apos;m blocked</option>
                </select>
              </label>
            </div>
            <label>
              <span>Email or reference</span>
              <input value={reporterRef} onChange={(event) => setReporterRef(event.target.value)} placeholder="Optional, for follow-up" />
            </label>
            <label className="support-report-check">
              <input type="checkbox" checked={emailOptIn} onChange={(event) => setEmailOptIn(event.target.checked)} />
              Send confirmation if email is available
            </label>
            <button className="support-report-submit" type="submit" disabled={!canSubmit || submitting}>
              {submitting ? "Creating ticket..." : "Create ticket"}
            </button>
          </form>
        </section>
      ) : null}

      <button className="support-report-toggle" type="button" onClick={() => setOpen(!open)}>
        <LifeBuoy size={17} />
        <span>Report issue</span>
      </button>
    </div>
  );
}
