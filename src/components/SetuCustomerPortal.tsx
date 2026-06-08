"use client";

import {
  ArrowRight,
  CheckCircle2,
  Download,
  FileText,
  GraduationCap,
  LinkIcon,
  LogOut,
  MailCheck,
  ShieldCheck,
  Trash2,
  Upload,
  UserRound,
} from "lucide-react";
import { FormEvent, useEffect, useMemo, useState } from "react";
import { AskSetuManualWidget } from "@/components/AskSetuManualWidget";
import { ReportIssueButton } from "@/components/ReportIssueButton";

type CustomerSession = {
  customer_id: string;
  name: string;
  customer_code: string | null;
};

type CustomerProfile = Record<string, unknown> & {
  customer_id: string;
  full_name: string | null;
  preferred_name: string | null;
  completeness: number;
  areas_of_expertise: string[];
  education: EducationRecord[];
  documents: CustomerDocument[];
};

type EducationRecord = {
  id: string;
  degree: string | null;
  field: string | null;
  institution: string | null;
  year: number | null;
};

type CustomerDocument = {
  id: string;
  kind: string;
  filename: string;
  content_type: string | null;
  size_bytes: number | null;
  uploaded_at: string;
};

type ReferralRecord = {
  id: string;
  referral_code?: string | null;
  status: string;
  direction: string;
  referred_name?: string | null;
  referrer_name?: string | null;
  relationship?: string | null;
  relationship_label?: string | null;
  reward_label?: string | null;
  created_at?: string | null;
  referred_on?: string | null;
};

const API_BASE = "/api/customer";
const tabs = [
  { id: "personal", label: "Personal", icon: UserRound },
  { id: "professional", label: "Professional", icon: ShieldCheck },
  { id: "education", label: "Education", icon: GraduationCap },
  { id: "online", label: "Online presence", icon: LinkIcon },
  { id: "documents", label: "Documents", icon: FileText },
  { id: "expertise", label: "Expertise", icon: ShieldCheck },
  { id: "referrals", label: "My referrals", icon: ArrowRight },
] as const;

type TabId = (typeof tabs)[number]["id"];

const sectionFields: Record<string, string[]> = {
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

async function requestJson<T>(url: string, options?: RequestInit): Promise<T> {
  const response = await fetch(url, {
    ...options,
    headers: {
      ...(options?.body instanceof FormData ? {} : { "Content-Type": "application/json" }),
      ...(options?.headers ?? {}),
    },
  });

  if (!response.ok) {
    const payload = await response.json().catch(() => ({ error: response.statusText }));
    throw new Error(payload.error || response.statusText);
  }

  return response.json() as Promise<T>;
}

function emptyProfile(): CustomerProfile {
  return {
    customer_id: "",
    full_name: "",
    preferred_name: "",
    completeness: 0,
    areas_of_expertise: [],
    education: [],
    documents: [],
  };
}

function formatDate(value?: string | null) {
  if (!value) return "Not captured";
  const parsed = new Date(value.includes("T") ? value : `${value}T12:00:00`);
  if (Number.isNaN(parsed.getTime())) return "Not captured";
  return new Intl.DateTimeFormat("en-US", {
    month: "short",
    day: "numeric",
    year: "numeric",
  }).format(parsed);
}

function formatBytes(value?: number | null) {
  if (!value) return "0 KB";
  if (value < 1024 * 1024) return `${Math.round(value / 1024)} KB`;
  return `${(value / (1024 * 1024)).toFixed(1)} MB`;
}

function titleCase(value?: string | null) {
  return String(value || "not captured")
    .replaceAll("_", " ")
    .replace(/\b\w/g, (letter) => letter.toUpperCase());
}

export function SetuCustomerPortal() {
  const [loading, setLoading] = useState(true);
  const [customer, setCustomer] = useState<CustomerSession | null>(null);
  const [csrfToken, setCsrfToken] = useState("");
  const [authStep, setAuthStep] = useState<"identify" | "verify">("identify");
  const [method, setMethod] = useState<"customer_id" | "email">("customer_id");
  const [identifier, setIdentifier] = useState("");
  const [otp, setOtp] = useState("");
  const [authMessage, setAuthMessage] = useState("");
  const [authError, setAuthError] = useState("");
  const [profile, setProfile] = useState<CustomerProfile>(emptyProfile());
  const [draft, setDraft] = useState<Record<string, string>>({});
  const [activeTab, setActiveTab] = useState<TabId>("personal");
  const [saveState, setSaveState] = useState("");
  const [error, setError] = useState("");
  const [educationForm, setEducationForm] = useState({
    degree: "",
    field: "",
    institution: "",
    year: "",
  });
  const [documentKind, setDocumentKind] = useState("resume");
  const [documentFile, setDocumentFile] = useState<File | null>(null);
  const [referrals, setReferrals] = useState<ReferralRecord[]>([]);

  const csrfHeaders = useMemo(() => ({ "x-customer-csrf": csrfToken }), [csrfToken]);

  const syncDraft = (nextProfile: CustomerProfile) => {
    setDraft(
      Object.fromEntries(
        Object.entries(nextProfile).map(([key, value]) => [
          key,
          Array.isArray(value) ? value.join(", ") : value === null || value === undefined ? "" : String(value),
        ]),
      ),
    );
  };

  const refreshProfile = async () => {
    const [{ profile: nextProfile }, referralPayload] = await Promise.all([
      requestJson<{ profile: CustomerProfile }>(`${API_BASE}/profile`),
      requestJson<{ referrals: ReferralRecord[] }>(`${API_BASE}/referrals`),
    ]);
    setProfile(nextProfile);
    syncDraft(nextProfile);
    setReferrals(referralPayload.referrals);
  };

  const refreshSession = async () => {
    try {
      const payload = await requestJson<{ customer: CustomerSession | null; csrfToken?: string }>(
        `${API_BASE}/auth/session`,
      );
      setCustomer(payload.customer);
      setCsrfToken(payload.csrfToken ?? "");
      if (payload.customer) {
        await refreshProfile();
      }
    } finally {
      setLoading(false);
    }
  };

  useEffect(() => {
    document.title = "setu customer";
    void refreshSession();
    // Session bootstrap is intentionally mount-only.
    // eslint-disable-next-line react-hooks/exhaustive-deps
  }, []);

  const identify = async (event: FormEvent<HTMLFormElement>) => {
    event.preventDefault();
    setAuthError("");
    setAuthMessage("");
    try {
      await requestJson<{ status: string }>(`${API_BASE}/auth/identify`, {
        method: "POST",
        body: JSON.stringify({ method, value: identifier }),
      });
      setAuthStep("verify");
      setAuthMessage("If the details match a Setu customer, a code was sent to the email on file.");
    } catch (nextError) {
      setAuthError(nextError instanceof Error ? nextError.message : "Unable to send code.");
    }
  };

  const verify = async (event: FormEvent<HTMLFormElement>) => {
    event.preventDefault();
    setAuthError("");
    try {
      const payload = await requestJson<{ customer: CustomerSession; csrfToken: string }>(
        `${API_BASE}/auth/verify`,
        {
          method: "POST",
          body: JSON.stringify({ otp }),
        },
      );
      setCustomer(payload.customer);
      setCsrfToken(payload.csrfToken);
      await refreshProfile();
    } catch (nextError) {
      setAuthError(nextError instanceof Error ? nextError.message : "The code is invalid or expired.");
    }
  };

  const saveSection = async (section: Exclude<TabId, "documents" | "referrals">) => {
    setSaveState(section);
    setError("");
    try {
      const payload = Object.fromEntries((sectionFields[section] ?? []).map((field) => [field, draft[field] ?? ""]));
      const result = await requestJson<{ profile: CustomerProfile }>(`${API_BASE}/profile/${section}`, {
        method: "PATCH",
        headers: csrfHeaders,
        body: JSON.stringify(payload),
      });
      setProfile(result.profile);
      syncDraft(result.profile);
    } catch (nextError) {
      setError(nextError instanceof Error ? nextError.message : "Unable to save profile.");
    } finally {
      setSaveState("");
    }
  };

  const addEducationRow = async () => {
    setSaveState("education");
    setError("");
    try {
      const result = await requestJson<{ profile: CustomerProfile }>(`${API_BASE}/profile/education`, {
        method: "POST",
        headers: csrfHeaders,
        body: JSON.stringify(educationForm),
      });
      setProfile(result.profile);
      syncDraft(result.profile);
      setEducationForm({ degree: "", field: "", institution: "", year: "" });
    } catch (nextError) {
      setError(nextError instanceof Error ? nextError.message : "Unable to add education.");
    } finally {
      setSaveState("");
    }
  };

  const removeEducationRow = async (id: string) => {
    await requestJson(`${API_BASE}/profile/education/${id}`, {
      method: "DELETE",
      headers: csrfHeaders,
    });
    await refreshProfile();
  };

  const uploadDocument = async () => {
    if (!documentFile) return;
    setSaveState("documents");
    setError("");
    try {
      const form = new FormData();
      form.set("kind", documentKind);
      form.set("file", documentFile);
      const result = await requestJson<{ documents: CustomerDocument[] }>(`${API_BASE}/documents`, {
        method: "POST",
        headers: csrfHeaders,
        body: form,
      });
      setProfile((current) => ({ ...current, documents: result.documents }));
      setDocumentFile(null);
    } catch (nextError) {
      setError(nextError instanceof Error ? nextError.message : "Unable to upload document.");
    } finally {
      setSaveState("");
    }
  };

  const removeDocumentRow = async (id: string) => {
    await requestJson(`${API_BASE}/documents/${id}`, {
      method: "DELETE",
      headers: csrfHeaders,
    });
    await refreshProfile();
  };

  const logout = async () => {
    await requestJson(`${API_BASE}/auth/logout`, {
      method: "POST",
      headers: csrfHeaders,
      body: JSON.stringify({}),
    }).catch(() => undefined);
    setCustomer(null);
    setCsrfToken("");
    setAuthStep("identify");
    setOtp("");
  };

  const updateDraft = (field: string, value: string) => {
    setDraft((current) => ({ ...current, [field]: value }));
  };

  if (loading) {
    return (
      <main className="customer-auth-shell">
        <div className="customer-auth-card">Loading setu customer...</div>
      </main>
    );
  }

  if (!customer) {
    return (
      <>
        <main className="customer-auth-shell">
          <section className="customer-auth-panel">
            <div className="customer-auth-hero">
              <SetuCustomerWordmark />
              <div className="customer-auth-copy">
                <span>setu customer</span>
                <h1>Secure access to your Setu profile.</h1>
                <p>
                  Use your customer ID or on-file email. Setu sends a one-time code to the email
                  already saved in your customer record.
                </p>
              </div>
              <div className="customer-auth-summary-grid" aria-label="Customer portal access flow">
                <div className="customer-auth-summary-item">
                  <UserRound size={15} />
                  <strong>Identify</strong>
                  <span>Customer ID or email</span>
                </div>
                <div className="customer-auth-summary-item">
                  <MailCheck size={15} />
                  <strong>Verify</strong>
                  <span>Code sent to email</span>
                </div>
                <div className="customer-auth-summary-item">
                  <FileText size={15} />
                  <strong>Manage</strong>
                  <span>Profile and files</span>
                </div>
              </div>
              <div className="customer-auth-trust">
                <ShieldCheck size={16} />
                <span>Your portal only shows your own profile, documents, and referral history.</span>
              </div>
            </div>
            <div className="customer-auth-card">
              <div className="customer-login-head">
                <div>
                  <span className="customer-login-badge">Passwordless access</span>
                  <h2>{authStep === "identify" ? "Open your portal" : "Enter verification code"}</h2>
                </div>
                <CheckCircle2 size={18} />
              </div>
              {authStep === "identify" ? (
                <form onSubmit={identify}>
                  <div className="customer-segmented" role="tablist" aria-label="Identify method">
                    <button
                      className={method === "customer_id" ? "active" : ""}
                      type="button"
                      onClick={() => setMethod("customer_id")}
                    >
                      Customer ID
                    </button>
                    <button
                      className={method === "email" ? "active" : ""}
                      type="button"
                      onClick={() => setMethod("email")}
                    >
                      Email
                    </button>
                  </div>
                  <label className="customer-field">
                    <span>{method === "customer_id" ? "Customer ID" : "Email on file"}</span>
                    <input
                      value={identifier}
                      onChange={(event) => setIdentifier(event.target.value)}
                      placeholder={method === "customer_id" ? "100004 or customer id" : "name@example.com"}
                      required
                    />
                  </label>
                  <button className="customer-primary-btn" type="submit">
                    Send me a code
                    <ArrowRight size={16} />
                  </button>
                  <p className="customer-auth-helper">
                    Codes are sent only to the email already connected to your Setu customer record.
                  </p>
                </form>
              ) : (
                <form onSubmit={verify}>
                  <div className="customer-auth-note">Code sent to your email on file.</div>
                  <label className="customer-field">
                    <span>6-digit code</span>
                    <input
                      inputMode="numeric"
                      maxLength={6}
                      value={otp}
                      onChange={(event) => setOtp(event.target.value.replace(/\D/g, "").slice(0, 6))}
                      placeholder="000000"
                      required
                    />
                  </label>
                  <button className="customer-primary-btn" type="submit">
                    Verify and open portal
                    <ArrowRight size={16} />
                  </button>
                  <button className="customer-text-btn" type="button" onClick={() => setAuthStep("identify")}>
                    Use a different customer ID or email
                  </button>
                </form>
              )}
              {authMessage ? <div className="customer-success">{authMessage}</div> : null}
              {authError ? <div className="customer-error">{authError}</div> : null}
            </div>
          </section>
        </main>
        <AskSetuManualWidget portal="customer" meta={["OTP guide"]} />
        <ReportIssueButton portal="customer" />
      </>
    );
  }

  const ActiveIcon = tabs.find((tab) => tab.id === activeTab)?.icon ?? UserRound;

  return (
    <>
      <main className="customer-portal-shell">
        <aside className="customer-sidebar">
        <a className="customer-logo-link" href="/customer">
          <SetuCustomerWordmark />
        </a>
        <div className="customer-session-card">
          <div className="customer-avatar">{(profile.preferred_name || customer.name || "C").slice(0, 1)}</div>
          <div>
            <strong>{String(profile.preferred_name || customer.name)}</strong>
            <span>{customer.customer_code || customer.customer_id}</span>
          </div>
        </div>
        <nav className="customer-tabs" aria-label="Customer profile tabs">
          {tabs.map((tab) => {
            const Icon = tab.icon;
            return (
              <button
                className={activeTab === tab.id ? "active" : ""}
                key={tab.id}
                type="button"
                onClick={() => setActiveTab(tab.id)}
              >
                <Icon size={15} />
                {tab.label}
              </button>
            );
          })}
        </nav>
        <button className="customer-logout" type="button" onClick={logout}>
          <LogOut size={15} />
          Logout
        </button>
      </aside>

      <section className="customer-workspace">
        <header className="customer-topbar">
          <div>
            <span className="customer-kicker">setu customer</span>
            <h1>{String(profile.full_name || customer.name)}</h1>
            <p>Manage your profile, documents, and referral tracking for Setu services.</p>
          </div>
          <div className="customer-completeness">
            <span>{profile.completeness}%</span>
            <strong>Profile complete</strong>
            <div>
              <i style={{ width: `${profile.completeness}%` }} />
            </div>
          </div>
        </header>

        {error ? <div className="customer-error customer-page-error">{error}</div> : null}

        <div className="customer-sheet-tabs">
          {tabs.map((tab) => (
            <button
              className={activeTab === tab.id ? "active" : ""}
              key={tab.id}
              type="button"
              onClick={() => setActiveTab(tab.id)}
            >
              {tab.label}
            </button>
          ))}
        </div>

        <section className="customer-tab-panel">
          <div className="customer-panel-head">
            <span><ActiveIcon size={18} /></span>
            <div>
              <h2>{tabs.find((tab) => tab.id === activeTab)?.label}</h2>
              <p>{tabDescription(activeTab)}</p>
            </div>
          </div>

          {activeTab === "personal" ? (
            <CustomerFieldGrid
              fields={[
                ["preferred_name", "Preferred name"],
                ["date_of_birth", "Date of birth", "date"],
                ["gender", "Gender"],
                ["country_of_residence", "Country of residence"],
                ["nationality", "Nationality"],
                ["city", "City"],
                ["contact_phone", "Contact phone"],
              ]}
              draft={draft}
              onChange={updateDraft}
            />
          ) : null}

          {activeTab === "professional" ? (
            <CustomerFieldGrid
              fields={[
                ["current_title", "Current title"],
                ["current_employer", "Current employer"],
                ["field_of_expertise", "Field of expertise"],
                ["years_experience", "Years of experience", "number"],
                ["professional_summary", "Professional summary", "textarea"],
              ]}
              draft={draft}
              onChange={updateDraft}
            />
          ) : null}

          {activeTab === "education" ? (
            <>
              <CustomerFieldGrid
                fields={[
                  ["highest_degree", "Highest degree"],
                  ["field_of_study", "Field of study"],
                  ["institution", "Institution"],
                  ["graduation_year", "Graduation year", "number"],
                ]}
                draft={draft}
                onChange={updateDraft}
              />
              <div className="customer-subsection">
                <h3>Additional education</h3>
                <div className="customer-inline-form">
                  <input placeholder="Degree" value={educationForm.degree} onChange={(event) => setEducationForm((current) => ({ ...current, degree: event.target.value }))} />
                  <input placeholder="Field" value={educationForm.field} onChange={(event) => setEducationForm((current) => ({ ...current, field: event.target.value }))} />
                  <input placeholder="Institution" value={educationForm.institution} onChange={(event) => setEducationForm((current) => ({ ...current, institution: event.target.value }))} />
                  <input placeholder="Year" value={educationForm.year} onChange={(event) => setEducationForm((current) => ({ ...current, year: event.target.value }))} />
                  <button className="customer-secondary-btn" type="button" onClick={addEducationRow}>Add row</button>
                </div>
                <CustomerMiniTable
                  empty="No additional education rows yet."
                  rows={profile.education.map((row) => ({
                    id: row.id,
                    title: [row.degree, row.field].filter(Boolean).join(" in ") || "Education row",
                    detail: [row.institution, row.year].filter(Boolean).join(" · "),
                    action: () => removeEducationRow(row.id),
                  }))}
                />
              </div>
            </>
          ) : null}

          {activeTab === "online" ? (
            <CustomerFieldGrid
              fields={[
                ["linkedin_url", "LinkedIn URL"],
                ["personal_website", "Personal website"],
                ["scholar_url", "Google Scholar URL"],
                ["orcid", "ORCID"],
                ["github_url", "GitHub URL"],
                ["other_url", "Other URL"],
              ]}
              draft={draft}
              onChange={updateDraft}
            />
          ) : null}

          {activeTab === "expertise" ? (
            <CustomerFieldGrid
              fields={[
                ["areas_of_expertise", "Areas of expertise"],
                ["achievements_summary", "Achievements summary", "textarea"],
              ]}
              draft={draft}
              onChange={updateDraft}
            />
          ) : null}

          {activeTab === "documents" ? (
            <div className="customer-subsection">
              <div className="customer-document-uploader">
                <select value={documentKind} onChange={(event) => setDocumentKind(event.target.value)}>
                  <option value="resume">Resume</option>
                  <option value="cv">CV</option>
                  <option value="other">Other</option>
                </select>
                <input
                  accept=".pdf,.doc,.docx,application/pdf,application/msword,application/vnd.openxmlformats-officedocument.wordprocessingml.document"
                  type="file"
                  onChange={(event) => setDocumentFile(event.target.files?.[0] ?? null)}
                />
                <button className="customer-secondary-btn" disabled={!documentFile || saveState === "documents"} type="button" onClick={uploadDocument}>
                  <Upload size={15} />
                  Upload
                </button>
              </div>
              <div className="customer-document-list">
                {profile.documents.length ? (
                  profile.documents.map((document) => (
                    <div className="customer-document-row" key={document.id}>
                      <FileText size={18} />
                      <div>
                        <strong>{document.filename}</strong>
                        <span>{titleCase(document.kind)} · {formatBytes(document.size_bytes)} · {formatDate(document.uploaded_at)}</span>
                      </div>
                      <a className="customer-icon-btn" href={`${API_BASE}/documents/${document.id}/download`}>
                        <Download size={15} />
                      </a>
                      <button className="customer-icon-btn danger" type="button" onClick={() => removeDocumentRow(document.id)}>
                        <Trash2 size={15} />
                      </button>
                    </div>
                  ))
                ) : (
                  <div className="customer-empty">No documents uploaded yet.</div>
                )}
              </div>
            </div>
          ) : null}

          {activeTab === "referrals" ? (
            <div className="customer-referral-list">
              {referrals.length ? (
                referrals.map((referral) => (
                  <div className="customer-referral-row" key={referral.id}>
                    <div>
                      <strong>{referral.referred_name || referral.referrer_name || "Referral"}</strong>
                      <span>
                        {referral.referral_code || "Referral record"} · {titleCase(referral.direction)} · {formatDate(referral.referred_on || referral.created_at)}
                      </span>
                    </div>
                    <span className="customer-status-pill">{titleCase(referral.status)}</span>
                    <span>{titleCase(referral.reward_label || "invoice discount")}</span>
                  </div>
                ))
              ) : (
                <div className="customer-empty">No referral history is linked to your customer record yet.</div>
              )}
            </div>
          ) : null}

          {sectionFields[activeTab] ? (
            <div className="customer-panel-actions">
              <button
                className="customer-primary-btn"
                type="button"
                onClick={() => saveSection(activeTab as Exclude<TabId, "documents" | "referrals">)}
                disabled={Boolean(saveState)}
              >
                {saveState === activeTab ? "Saving..." : "Save this tab"}
              </button>
            </div>
          ) : null}
        </section>
        </section>
      </main>
      <AskSetuManualWidget portal="customer" meta={[`${profile.completeness}% complete`]} />
      <ReportIssueButton portal="customer" />
    </>
  );
}

function SetuCustomerWordmark() {
  return (
    <div className="customer-wordmark" aria-label="setu customer">
      <span>setu</span>
      <i />
      <strong>setu customer</strong>
    </div>
  );
}

function tabDescription(tab: TabId) {
  const descriptions: Record<TabId, string> = {
    personal: "Basic personal details used to keep your Setu record accurate.",
    professional: "Current role and professional summary used for profile-building context.",
    education: "Highest education and additional academic rows for your customer profile.",
    online: "Public links that support your professional presence and evidence profile.",
    documents: "Resume and CV files are stored privately and downloaded only through this portal.",
    expertise: "Expertise tags and achievement notes that help Setu understand your profile.",
    referrals: "Referral tracking only, including lifecycle status and reward type without finance amounts.",
  };
  return descriptions[tab];
}

function CustomerFieldGrid({
  fields,
  draft,
  onChange,
}: {
  fields: [string, string, string?][];
  draft: Record<string, string>;
  onChange: (field: string, value: string) => void;
}) {
  return (
    <div className="customer-field-grid">
      {fields.map(([field, label, type]) => (
        <label className={type === "textarea" ? "customer-field wide" : "customer-field"} key={field}>
          <span>{label}</span>
          {type === "textarea" ? (
            <textarea rows={5} value={draft[field] ?? ""} onChange={(event) => onChange(field, event.target.value)} />
          ) : (
            <input
              type={type || "text"}
              value={draft[field] ?? ""}
              onChange={(event) => onChange(field, event.target.value)}
            />
          )}
        </label>
      ))}
    </div>
  );
}

function CustomerMiniTable({
  empty,
  rows,
}: {
  empty: string;
  rows: { id: string; title: string; detail: string; action: () => void }[];
}) {
  if (!rows.length) return <div className="customer-empty">{empty}</div>;
  return (
    <div className="customer-mini-table">
      {rows.map((row) => (
        <div className="customer-mini-row" key={row.id}>
          <div>
            <strong>{row.title}</strong>
            <span>{row.detail || "Detail not captured"}</span>
          </div>
          <button className="customer-icon-btn danger" type="button" onClick={row.action}>
            <Trash2 size={15} />
          </button>
        </div>
      ))}
    </div>
  );
}
