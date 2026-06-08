export type AskSetuPortal = "finance" | "discover" | "customer" | "media" | "referral" | "support";

type ManualTopic = {
  id: string;
  title: string;
  keywords: string[];
  answer: string;
};

type PortalManual = {
  title: string;
  subtitle: string;
  placeholder: string;
  suggestions: string[];
  topics: ManualTopic[];
};

function normalizeText(value: string) {
  return String(value || "")
    .toLowerCase()
    .replace(/[^a-z0-9@\s]/g, " ")
    .replace(/\s+/g, " ")
    .trim();
}

function portalSummary(portal: AskSetuPortal) {
  const manual = ASK_SETU_MANUALS[portal];
  return `${manual.title}: ${manual.subtitle}`;
}

const commonTopics: ManualTopic[] = [
  {
    id: "setu-systems",
    title: "Setu Systems",
    keywords: ["setu systems", "what is setu", "product suite", "suite", "portals", "all portals", "which portal"],
    answer:
      "Setu Systems is one unified product suite with specialized portals. Finance manages contracts, billing, payments, settings, audit, and customer records. Discover manages profile-building opportunities, client matching, sources, refresh, and review. Customer lets clients maintain profile evidence and documents. Media lets writers work assigned article briefs. Referral captures public referrals and routes them to finance review. Support manages IT tickets, controlled AIOps triage, KB answers, human-gated PR/remediation flow, and cloud health/cost visibility.",
  },
  {
    id: "profile-build-education",
    title: "Profile Build Education",
    keywords: [
      "education",
      "profile build",
      "eb1a",
      "criteria",
      "evidence",
      "authorship",
      "judging",
      "awards",
      "speaking",
      "media",
      "published material",
      "membership",
      "original contribution",
    ],
    answer:
      "Profile Build work organizes evidence for categories such as authorship, judging, awards, speaking, published material, memberships, original contributions, leading roles, and related proof. Setu helps teams collect, match, and track supporting materials, but it does not guarantee immigration outcomes or replace attorney review.",
  },
  {
    id: "data-security",
    title: "Data And Access",
    keywords: ["security", "privacy", "access", "data", "who can see", "permission", "safe", "customer data"],
    answer:
      "Each portal is role-scoped. Finance admins see financial operations and Customer 360. Discover users see clients, opportunities, matching, and approved customer profile summaries. Customer users see only their own profile after OTP verification. Media writers see only assigned article briefs and work logs. Public referral users do not need a login and only submit referral intake data.",
  },
  {
    id: "asksetu",
    title: "AskSetu",
    keywords: ["asksetu", "ask setu", "assistant", "help", "manual", "guide", "what can you do", "how do i use"],
    answer:
      "AskSetu is a read-only guide. It can explain portal functions, recommend where to click next, and answer operational questions from available portal state when a live-state assistant is present. It cannot submit forms, change settings, send email, approve referrals, or mutate records for you.",
  },
];

export const ASK_SETU_MANUALS: Record<AskSetuPortal, PortalManual> = {
  finance: {
    title: "setu finance",
    subtitle: "Contract-to-cash operations, customer records, payments, settings, audit, and referral finance controls.",
    placeholder: "Ask about invoices, Zelle sync, settings, customers, audit, or referrals",
    suggestions: [
      "What does Finance do?",
      "How do I use Customer 360?",
      "Explain Zelle sync settings",
      "How do invoice receipts work?",
      "What should I check in Audit?",
    ],
    topics: [
      {
        id: "finance-overview",
        title: "Finance Overview",
        keywords: ["finance", "what does finance do", "overview", "dashboard"],
        answer:
          "setu finance is the operating portal for contracts, onboarding, invoices, Zelle and manual payments, receipts, payables, people, referrals, settings, and audit. Use it when the question is about money, customer finance records, access controls, or operational history.",
      },
      {
        id: "finance-customer-360",
        title: "Customer 360",
        keywords: ["customer 360", "customer profile", "client profile", "comprehensive", "profile button"],
        answer:
          "Customer 360 is the finance staff view for one customer. It brings together identity, services, invoice status, payment status, referrals, contracts, and a read-only Customer Portal Profile button when the customer has submitted profile details through setu customer.",
      },
      {
        id: "finance-receivables",
        title: "Receivables",
        keywords: ["invoice", "receivable", "payment", "payments to confirm", "exceptions", "receipt", "manual payment"],
        answer:
          "Receivables separates invoices, payments to confirm, exceptions, receipts, and inbox sync. Confirm high-confidence payments, resolve mismatches or ambiguous senders in exceptions, and use manual payment only for funds verified outside Gmail sync.",
      },
      {
        id: "finance-settings",
        title: "Settings",
        keywords: ["settings", "gmail", "zelle", "oauth", "smtp", "app password", "otp", "invoice receipt", "delete settings"],
        answer:
          "Finance Settings stores email configuration by function: OTP, Invoice Receipt, Zelle Sync, and Referrals. Gmail OAuth JSON is used for inbox sync. SMTP app passwords are provider-generated app codes, not the raw Gmail password. Saved configurations show the email user and can be deleted before a new admin adds replacement credentials.",
      },
      {
        id: "finance-audit",
        title: "Audit",
        keywords: ["audit", "activity", "history", "search audit", "auth events", "resolved exceptions"],
        answer:
          "Audit is the operational history area. Use it to search finance activity, auth events, referral events, and resolved exception history. It is designed to answer who did what, when, and which record was affected.",
      },
      {
        id: "finance-referrals",
        title: "Referral Finance Controls",
        keywords: ["referral", "reward", "bonus", "discount", "approve referral", "qualification"],
        answer:
          "Finance reviews referral intake, checks legitimacy, tracks qualification, and approves rewards. Customer rewards are usually invoice discounts; employee or team rewards follow the configured payout rules. Rewards are not automatic until review and qualification are complete.",
      },
    ],
  },
  discover: {
    title: "setu discover",
    subtitle: "Profile-building opportunity inventory, source refresh, client matching, review, and outreach workflow.",
    placeholder: "Ask about inventory, clients, matching, sources, refresh, review, or media handoff",
    suggestions: [
      "What does Discover do?",
      "How does Match & send work?",
      "Explain source registry",
      "What is the review queue?",
      "How does Discover use customer profile data?",
    ],
    topics: [
      {
        id: "discover-overview",
        title: "Discover Overview",
        keywords: ["discover", "what does discover do", "overview", "profile build"],
        answer:
          "setu discover helps the team maintain a structured opportunity inventory, map opportunities to client profile-building goals, review source quality, and send suitable opportunities only when the client is eligible to receive them.",
      },
      {
        id: "discover-inventory",
        title: "Inventory",
        keywords: ["inventory", "opportunity", "opportunities", "deadline", "category", "criteria", "fee"],
        answer:
          "Inventory is the operating list of profile-building opportunities. Each row can include category, EB-1A-style criteria tags, field, location, credibility tier, fee context, deadline, source URL, and notes for staff review.",
      },
      {
        id: "discover-match-send",
        title: "Match And Send",
        keywords: ["match", "send", "matching", "score", "push", "email", "finance gate"],
        answer:
          "Match & send ranks opportunities against a selected client using field, keywords, preferred categories, and coverage gaps. The send workflow stays gated by Finance engagement status so staff avoid sending opportunities to inactive or stale clients.",
      },
      {
        id: "discover-clients",
        title: "Clients",
        keywords: ["client", "clients", "customer profile", "customer portal profile", "profile button", "customer 360"],
        answer:
          "Discover Clients stores profile-building context such as field, location, target criteria, covered criteria, keywords, preferred categories, and notes. When a matching Finance customer has submitted setu customer details, staff can open the Customer profile button for a read-only comprehensive profile.",
      },
      {
        id: "discover-sources",
        title: "Source Registry And Refresh",
        keywords: ["source", "registry", "daily refresh", "ingestion", "review queue", "source page"],
        answer:
          "Source Registry defines where Discover looks for opportunities. Daily Refresh checks source pages and stages candidate changes. Review Queue keeps generated or imported items human-reviewed before they become part of the trusted inventory.",
      },
      {
        id: "discover-media",
        title: "Media Handoff",
        keywords: ["media", "writer", "assignment", "article", "brief"],
        answer:
          "Discover admins create media assignments for writers when an article or published-material workflow is needed. The media handoff includes client name, criterion, brief, due date, and assignment status without exposing finance data.",
      },
    ],
  },
  customer: {
    title: "setu customer",
    subtitle: "Customer self-service for profile details, education, public links, documents, expertise, and referral history.",
    placeholder: "Ask about OTP login, profile tabs, documents, education, or referrals",
    suggestions: [
      "How do I use setu customer?",
      "Which profile tabs should I complete?",
      "What documents can I upload?",
      "Who can see my customer profile?",
      "How do referrals appear here?",
    ],
    topics: [
      {
        id: "customer-overview",
        title: "Customer Overview",
        keywords: ["customer", "what does customer do", "profile", "my profile", "portal"],
        answer:
          "setu customer lets a client securely maintain their own Setu profile. After OTP verification, the client can update personal, professional, education, online presence, expertise, document, and referral-history sections.",
      },
      {
        id: "customer-login",
        title: "OTP Login",
        keywords: ["otp", "login", "code", "customer id", "email", "verify"],
        answer:
          "Use your Customer ID or on-file email to request a one-time code. The code is sent only to the email already stored with Setu. If the entered identity does not match, the portal uses the same generic response so customer records are not exposed.",
      },
      {
        id: "customer-tabs",
        title: "Profile Tabs",
        keywords: ["tab", "tabs", "personal", "professional", "education", "online", "expertise", "save"],
        answer:
          "Each customer profile tab saves independently. Personal keeps contact context. Professional captures title, employer, field, years, and summary. Education captures degrees and institutions. Online presence stores public URLs. Expertise captures tags and achievement notes.",
      },
      {
        id: "customer-documents",
        title: "Documents",
        keywords: ["document", "documents", "upload", "resume", "cv", "delete", "download"],
        answer:
          "Documents supports resume, CV, and other profile-supporting files. Uploaded files are private to the customer portal and staff read-only profile views. Staff can see metadata and profile context; downloads stay controlled by the portal APIs.",
      },
      {
        id: "customer-staff-visibility",
        title: "Staff Visibility",
        keywords: ["who can see", "finance", "discover", "customer 360", "profile build", "visibility"],
        answer:
          "Details submitted in setu customer can appear read-only in Finance Customer 360 and Discover client/profile-build views when staff are authorized and the customer identity matches. Staff views are for review and support; they do not edit the customer's self-managed profile.",
      },
      {
        id: "customer-referrals",
        title: "Referral History",
        keywords: ["referral", "referrals", "reward", "history", "discount"],
        answer:
          "Referral history shows referral records linked to the customer. It focuses on lifecycle status and reward type, not private finance amounts. Reward decisions still happen through Finance review and qualification rules.",
      },
    ],
  },
  media: {
    title: "setu media",
    subtitle: "Writer workspace for assigned article briefs, drafts, work logs, submission, and publication handoff.",
    placeholder: "Ask about assignments, briefs, work logs, drafts, or submission",
    suggestions: [
      "What does Media do?",
      "How do I start an assignment?",
      "What should I save in the work log?",
      "What can writers see?",
      "How do I submit an article?",
    ],
    topics: [
      {
        id: "media-overview",
        title: "Media Overview",
        keywords: ["media", "what does media do", "writer", "article", "published material"],
        answer:
          "setu media is the writer portal for assigned article or publication-support work. It keeps briefs, status, drafts, notes, submission links, and history in one place for Discover-admin review.",
      },
      {
        id: "media-assignments",
        title: "Assignments",
        keywords: ["assignment", "assignments", "brief", "criterion", "due date", "client"],
        answer:
          "Assignments show the client display name, article title, evidence criterion, due date, and current status. Open Detail to read the brief and see the work log for that assignment.",
      },
      {
        id: "media-work-log",
        title: "Work Log",
        keywords: ["work log", "draft", "note", "save work", "submission link", "draft url"],
        answer:
          "Use Save work while an assignment is active to record notes, draft text, external document links, or submission links. This creates an auditable history for Discover admins without sharing unrelated finance data.",
      },
      {
        id: "media-submit",
        title: "Start And Submit",
        keywords: ["start", "submit", "status", "active", "submitted", "published", "closed"],
        answer:
          "Start moves an assigned brief into active work. Submit sends the completed work back for Discover-admin review. Published, closed, and incomplete-closed assignments move into History.",
      },
      {
        id: "media-boundaries",
        title: "Writer Access Boundaries",
        keywords: ["access", "boundaries", "privacy", "finance data", "what can writers see"],
        answer:
          "Writers only see assignment-scoped information: client display name, article brief, criterion, due date, status, and their own work log. They do not receive Finance records, payment data, customer OTP details, or broader customer files.",
      },
    ],
  },
  referral: {
    title: "setu referral",
    subtitle: "Public referral intake for customers, employees, and manual-review referrers.",
    placeholder: "Ask about referral steps, rewards, identity, duplicates, or qualification",
    suggestions: [
      "How do referrals work?",
      "Who can submit a referral?",
      "When is a reward confirmed?",
      "What if I cannot verify myself?",
      "What counts as a duplicate referral?",
    ],
    topics: [
      {
        id: "referral-overview",
        title: "Referral Overview",
        keywords: ["referral", "refer", "how do referrals work", "overview"],
        answer:
          "setu referral is a no-login intake flow for referring a prospective client. The referrer identifies themselves, selects likely services, enters client details, confirms relationship and terms, then Finance reviews the referral before any reward is created.",
      },
      {
        id: "referral-identity",
        title: "Referrer Identity",
        keywords: ["identity", "verify", "email", "phone", "employee id", "manual review", "cannot find"],
        answer:
          "Referrers can verify by email, phone, or employee ID. If the record cannot be matched, they can submit as manual review by entering their name, contact, and relationship to Setu. Manual-review submissions do not create automatic rewards until Finance resolves the identity.",
      },
      {
        id: "referral-rewards",
        title: "Rewards",
        keywords: ["reward", "bonus", "discount", "cash", "qualification", "qualify", "payment"],
        answer:
          "Potential rewards are estimates until review is complete. Employee rewards follow the configured cash-bonus rules. Customer rewards usually apply as invoice discounts. Rewards are confirmed only after legitimacy review, client onboarding, and payment or time qualification.",
      },
      {
        id: "referral-client-details",
        title: "Client Details",
        keywords: ["client", "prospect", "services", "relationship", "terms", "submit"],
        answer:
          "The referral form asks for the referred client name, at least one contact method, likely services, and how the referrer knows the client. The submitter must confirm terms and that the referral is not a self-referral or duplicate.",
      },
      {
        id: "referral-duplicates",
        title: "Duplicates",
        keywords: ["duplicate", "already referred", "self referral", "same client"],
        answer:
          "If the same client is already in the referral pipeline, the portal will return the existing reference path instead of creating a new reward trail. Finance keeps one clean review history per referred client.",
      },
    ],
  },
  support: {
    title: "setu support",
    subtitle: "Admin IT support, ticket queue, controlled AIOps triage, KB answers, PR gates, remediation gates, cloud cost, and system health.",
    placeholder: "Ask about tickets, PR gates, remediation, KB, cost, health, or the report issue button",
    suggestions: [
      "What does Support do?",
      "How does Report issue work?",
      "Can AI merge a PR?",
      "How are data issues remediated?",
      "What do cost and health tabs show?",
    ],
    topics: [
      {
        id: "support-overview",
        title: "Support Overview",
        keywords: ["support", "what does support do", "aiops", "it support", "ticket", "tickets"],
        answer:
          "setu support is the admin portal for IT tickets and controlled AIOps. It shows the queue, ticket detail, AI reasoning trail, PR links, remediation proposals, KB articles, known errors, problem records, cloud cost, system health, and audit events.",
      },
      {
        id: "support-report-issue",
        title: "Report Issue",
        keywords: ["report issue", "create ticket", "ticket number", "intake", "front door"],
        answer:
          "Every portal has a Report issue button. It opens a lightweight intake form, captures portal and route context, stores a redacted ticket, and immediately returns a ticket number. Email confirmation is optional and does not block ticket creation.",
      },
      {
        id: "support-ai-guardrails",
        title: "AI Guardrails",
        keywords: ["ai", "autonomous", "merge", "production", "guardrail", "human gate", "controlled"],
        answer:
          "Support AI is controlled by a deterministic workflow. It can classify, retrieve KB guidance, enrich with read-only evidence, draft reasoning, and propose a PR or remediation. It cannot merge code, mutate production data, grant access, or change settings without a human admin gate.",
      },
      {
        id: "support-pr-path",
        title: "PR Review Path",
        keywords: ["pr", "pull request", "defect", "code fix", "github", "review"],
        answer:
          "For likely defects, the intended path is evidence gathering, root-cause hypothesis, minimal patch and test draft, then a GitHub PR for human review. The PR is linked to the ticket and remains unmerged until a human reviewer approves and merges it.",
      },
      {
        id: "support-remediation-path",
        title: "Data Remediation",
        keywords: ["data issue", "remediation", "reconciliation", "approve", "decline", "payment duplicate"],
        answer:
          "For data or reconciliation issues, Support runs read-only diagnostics and proposes a remediation with before/after evidence. Production data is not changed until an admin approves. Declining routes the ticket to human handling.",
      },
      {
        id: "support-cost-health",
        title: "Cost And Health",
        keywords: ["cost", "cloud cost", "finops", "health", "latency", "error rate", "availability", "cloudwatch", "cost explorer"],
        answer:
          "The Support dashboard shows cloud-cost and system-health placeholders now, designed for AWS Cost Explorer, CUR/Athena, CloudWatch, X-Ray, RDS Performance Insights, queue metrics, deploy correlation, and SLA/support KPIs in production.",
      },
      {
        id: "support-knowledge",
        title: "Knowledge Base",
        keywords: ["kb", "knowledge", "known error", "problem", "rag", "article", "manual"],
        answer:
          "Knowledge holds help articles, known errors, and recurring problem records. User-education tickets should be answered from grounded KB articles; weak retrieval or low confidence escalates instead of guessing.",
      },
    ],
  },
};

export const ASK_SETU_PORTAL_MANUAL_SUGGESTIONS = ASK_SETU_MANUALS.finance.suggestions;

export function getAskSetuManual(portal: AskSetuPortal) {
  return ASK_SETU_MANUALS[portal];
}

export function buildAskSetuManualAnswer(portal: AskSetuPortal, question: string) {
  const trimmed = String(question || "").trim();
  const normalized = normalizeText(trimmed);
  const currentManual = ASK_SETU_MANUALS[portal];
  const allPortalNames = Object.keys(ASK_SETU_MANUALS) as AskSetuPortal[];

  if (!normalized) {
    return `I can guide you through ${currentManual.title}. Try: ${currentManual.suggestions.join("; ")}.`;
  }

  if (normalized.includes("which portal") || normalized.includes("all portals") || normalized.includes("portal list")) {
    return allPortalNames.map((name) => portalSummary(name)).join(" ");
  }

  for (const portalName of allPortalNames) {
    const explicitPortalAsk =
      normalized.includes(`setu ${portalName}`) ||
      normalized.includes(`${portalName} portal`) ||
      normalized.includes(`what is ${portalName}`) ||
      normalized.includes(`open ${portalName}`);

    if (portalName !== portal && explicitPortalAsk) {
      const overview = ASK_SETU_MANUALS[portalName].topics.find((topic) => topic.id.endsWith("overview"));
      return overview?.answer ?? portalSummary(portalName);
    }
  }

  const topics = [...currentManual.topics, ...commonTopics];
  const scored = topics
    .map((topic) => ({
      topic,
      score: topic.keywords.reduce((sum, keyword) => {
        const normalizedKeyword = normalizeText(keyword);
        if (!normalizedKeyword) return sum;
        if (normalized.includes(normalizedKeyword)) return sum + Math.max(3, normalizedKeyword.split(" ").length * 2);
        return normalizedKeyword
          .split(" ")
          .filter((token) => token.length > 2 && normalized.includes(token)).length + sum;
      }, 0),
    }))
    .filter((item) => item.score > 0)
    .sort((left, right) => right.score - left.score);

  if (scored.length) {
    return scored[0].topic.answer;
  }

  if (
    normalized === "help" ||
    normalized.includes("what can you do") ||
    normalized.includes("manual") ||
    normalized.includes("guide")
  ) {
    const topicList = currentManual.topics.map((topic) => topic.title).join(", ");
    return `I can explain ${currentManual.title} workflows and education topics. Common areas: ${topicList}. You can also ask which portal to use, what data is visible, or how profile-building evidence is organized.`;
  }

  return `I can answer education and functionality questions for ${currentManual.title}, but I did not find a direct manual match. Try asking about: ${currentManual.suggestions.join("; ")}.`;
}
