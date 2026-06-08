CREATE TABLE IF NOT EXISTS customer_otp (
  id TEXT PRIMARY KEY,
  customer_id TEXT NOT NULL REFERENCES customers(id) ON DELETE CASCADE,
  code_hash TEXT NOT NULL,
  purpose TEXT NOT NULL DEFAULT 'login',
  attempts INTEGER NOT NULL DEFAULT 0,
  max_attempts INTEGER NOT NULL DEFAULT 5,
  expires_at TIMESTAMPTZ NOT NULL,
  consumed_at TIMESTAMPTZ,
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE INDEX IF NOT EXISTS customer_otp_customer_idx
  ON customer_otp (customer_id, created_at DESC);

CREATE TABLE IF NOT EXISTS customer_session (
  id TEXT PRIMARY KEY,
  customer_id TEXT NOT NULL REFERENCES customers(id) ON DELETE CASCADE,
  token_hash TEXT NOT NULL,
  csrf_token_hash TEXT NOT NULL,
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  last_seen_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  expires_at TIMESTAMPTZ NOT NULL,
  revoked_at TIMESTAMPTZ
);

CREATE INDEX IF NOT EXISTS customer_session_customer_idx
  ON customer_session (customer_id, expires_at DESC);

CREATE TABLE IF NOT EXISTS customer_profile (
  customer_id TEXT PRIMARY KEY REFERENCES customers(id) ON DELETE CASCADE,
  full_name TEXT,
  preferred_name TEXT,
  date_of_birth DATE,
  gender TEXT,
  country_of_residence TEXT,
  nationality TEXT,
  city TEXT,
  contact_phone TEXT,
  current_title TEXT,
  current_employer TEXT,
  field_of_expertise TEXT,
  years_experience INTEGER,
  professional_summary TEXT,
  highest_degree TEXT,
  field_of_study TEXT,
  institution TEXT,
  graduation_year INTEGER,
  linkedin_url TEXT,
  personal_website TEXT,
  scholar_url TEXT,
  orcid TEXT,
  github_url TEXT,
  other_url TEXT,
  areas_of_expertise TEXT[] NOT NULL DEFAULT '{}',
  achievements_summary TEXT,
  extra JSONB NOT NULL DEFAULT '{}'::jsonb,
  completeness INTEGER NOT NULL DEFAULT 0,
  updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE TABLE IF NOT EXISTS customer_education (
  id TEXT PRIMARY KEY,
  customer_id TEXT NOT NULL REFERENCES customers(id) ON DELETE CASCADE,
  degree TEXT,
  field TEXT,
  institution TEXT,
  year INTEGER,
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE INDEX IF NOT EXISTS customer_education_customer_idx
  ON customer_education (customer_id, created_at DESC);

CREATE TABLE IF NOT EXISTS customer_document (
  id TEXT PRIMARY KEY,
  customer_id TEXT NOT NULL REFERENCES customers(id) ON DELETE CASCADE,
  kind TEXT NOT NULL CHECK (kind IN ('resume', 'cv', 'other')),
  storage_ref TEXT NOT NULL,
  filename TEXT NOT NULL,
  content_type TEXT,
  size_bytes INTEGER,
  uploaded_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE INDEX IF NOT EXISTS customer_document_customer_idx
  ON customer_document (customer_id, uploaded_at DESC);

CREATE TABLE IF NOT EXISTS customer_profile_audit (
  id TEXT PRIMARY KEY,
  customer_id TEXT NOT NULL REFERENCES customers(id) ON DELETE CASCADE,
  section TEXT NOT NULL,
  action TEXT NOT NULL,
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE INDEX IF NOT EXISTS customer_profile_audit_customer_idx
  ON customer_profile_audit (customer_id, created_at DESC);
