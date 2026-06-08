--
-- PostgreSQL database dump
--

\restrict gp7uRi36ryf8EXDQpkf12HcaApMbPC99qUeKS9TNmR5ecc6TpjF95q8xnnghrzI

-- Dumped from database version 16.14
-- Dumped by pg_dump version 16.14

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

ALTER TABLE IF EXISTS ONLY public.source_pages DROP CONSTRAINT IF EXISTS source_pages_source_id_fkey;
ALTER TABLE IF EXISTS ONLY public.sessions DROP CONSTRAINT IF EXISTS sessions_user_id_fkey;
ALTER TABLE IF EXISTS ONLY public.review_items DROP CONSTRAINT IF EXISTS review_items_source_id_fkey;
ALTER TABLE IF EXISTS ONLY public.review_items DROP CONSTRAINT IF EXISTS review_items_run_id_fkey;
ALTER TABLE IF EXISTS ONLY public.review_items DROP CONSTRAINT IF EXISTS review_items_event_id_fkey;
ALTER TABLE IF EXISTS ONLY public.referral_submissions DROP CONSTRAINT IF EXISTS referral_submissions_referrer_party_id_fkey;
ALTER TABLE IF EXISTS ONLY public.referral_submissions DROP CONSTRAINT IF EXISTS referral_submissions_referrer_customer_id_fkey;
ALTER TABLE IF EXISTS ONLY public.referral_submissions DROP CONSTRAINT IF EXISTS referral_submissions_matched_customer_id_fkey;
ALTER TABLE IF EXISTS ONLY public.referral_submissions DROP CONSTRAINT IF EXISTS referral_submissions_converted_referral_id_fkey;
ALTER TABLE IF EXISTS ONLY public.referral_submissions DROP CONSTRAINT IF EXISTS referral_submissions_converted_customer_id_fkey;
ALTER TABLE IF EXISTS ONLY public.referral_payouts DROP CONSTRAINT IF EXISTS referral_payouts_reward_ledger_id_fkey;
ALTER TABLE IF EXISTS ONLY public.referral_payouts DROP CONSTRAINT IF EXISTS referral_payouts_referral_id_fkey;
ALTER TABLE IF EXISTS ONLY public.referral_payouts DROP CONSTRAINT IF EXISTS referral_payouts_party_id_fkey;
ALTER TABLE IF EXISTS ONLY public.referral_parties DROP CONSTRAINT IF EXISTS referral_parties_customer_id_fkey;
ALTER TABLE IF EXISTS ONLY public.referral_intake_services DROP CONSTRAINT IF EXISTS referral_intake_services_intake_id_fkey;
ALTER TABLE IF EXISTS ONLY public.referral_intake_events DROP CONSTRAINT IF EXISTS referral_intake_events_intake_id_fkey;
ALTER TABLE IF EXISTS ONLY public.referral_intake DROP CONSTRAINT IF EXISTS referral_intake_duplicate_of_intake_id_fkey;
ALTER TABLE IF EXISTS ONLY public.referral_intake DROP CONSTRAINT IF EXISTS referral_intake_created_reward_id_fkey;
ALTER TABLE IF EXISTS ONLY public.referral_intake DROP CONSTRAINT IF EXISTS referral_intake_created_referral_id_fkey;
ALTER TABLE IF EXISTS ONLY public.referral_intake DROP CONSTRAINT IF EXISTS referral_intake_created_payout_id_fkey;
ALTER TABLE IF EXISTS ONLY public.referral_events DROP CONSTRAINT IF EXISTS referral_events_referral_id_fkey;
ALTER TABLE IF EXISTS ONLY public.recommendations DROP CONSTRAINT IF EXISTS recommendations_event_id_fkey;
ALTER TABLE IF EXISTS ONLY public.recommendations DROP CONSTRAINT IF EXISTS recommendations_client_id_fkey;
ALTER TABLE IF EXISTS ONLY public.payments DROP CONSTRAINT IF EXISTS payments_invoice_id_fkey;
ALTER TABLE IF EXISTS ONLY public.payments DROP CONSTRAINT IF EXISTS payments_duplicate_of_payment_id_fkey;
ALTER TABLE IF EXISTS ONLY public.payments DROP CONSTRAINT IF EXISTS payments_customer_id_fkey;
ALTER TABLE IF EXISTS ONLY public.media_work_log DROP CONSTRAINT IF EXISTS media_work_log_media_user_id_fkey;
ALTER TABLE IF EXISTS ONLY public.media_work_log DROP CONSTRAINT IF EXISTS media_work_log_assignment_id_fkey;
ALTER TABLE IF EXISTS ONLY public.media_sessions DROP CONSTRAINT IF EXISTS media_sessions_media_user_id_fkey;
ALTER TABLE IF EXISTS ONLY public.media_assignments DROP CONSTRAINT IF EXISTS media_assignments_media_user_id_fkey;
ALTER TABLE IF EXISTS ONLY public.media_assignments DROP CONSTRAINT IF EXISTS media_assignments_discover_client_id_fkey;
ALTER TABLE IF EXISTS ONLY public.media_assignment_events DROP CONSTRAINT IF EXISTS media_assignment_events_assignment_id_fkey;
ALTER TABLE IF EXISTS ONLY public.invoices DROP CONSTRAINT IF EXISTS invoices_customer_id_fkey;
ALTER TABLE IF EXISTS ONLY public.invoice_reward_applications DROP CONSTRAINT IF EXISTS invoice_reward_applications_reward_id_fkey;
ALTER TABLE IF EXISTS ONLY public.invoice_reward_applications DROP CONSTRAINT IF EXISTS invoice_reward_applications_invoice_id_fkey;
ALTER TABLE IF EXISTS ONLY public.invoice_reward_applications DROP CONSTRAINT IF EXISTS invoice_reward_applications_customer_id_fkey;
ALTER TABLE IF EXISTS ONLY public.ingestion_items DROP CONSTRAINT IF EXISTS ingestion_items_source_id_fkey;
ALTER TABLE IF EXISTS ONLY public.ingestion_items DROP CONSTRAINT IF EXISTS ingestion_items_run_id_fkey;
ALTER TABLE IF EXISTS ONLY public.ingestion_items DROP CONSTRAINT IF EXISTS ingestion_items_event_id_fkey;
ALTER TABLE IF EXISTS ONLY public.feedback_submissions DROP CONSTRAINT IF EXISTS feedback_submissions_customer_id_fkey;
ALTER TABLE IF EXISTS ONLY public.exceptions DROP CONSTRAINT IF EXISTS exceptions_invoice_id_fkey;
ALTER TABLE IF EXISTS ONLY public.exception_resolution_history DROP CONSTRAINT IF EXISTS exception_resolution_history_resolved_payment_id_fkey;
ALTER TABLE IF EXISTS ONLY public.exception_resolution_history DROP CONSTRAINT IF EXISTS exception_resolution_history_resolved_customer_id_fkey;
ALTER TABLE IF EXISTS ONLY public.exception_resolution_history DROP CONSTRAINT IF EXISTS exception_resolution_history_invoice_id_fkey;
ALTER TABLE IF EXISTS ONLY public.exception_candidates DROP CONSTRAINT IF EXISTS exception_candidates_exception_id_fkey;
ALTER TABLE IF EXISTS ONLY public.exception_candidates DROP CONSTRAINT IF EXISTS exception_candidates_customer_id_fkey;
ALTER TABLE IF EXISTS ONLY public.events DROP CONSTRAINT IF EXISTS events_source_id_fkey;
ALTER TABLE IF EXISTS ONLY public.employee_payslips DROP CONSTRAINT IF EXISTS employee_payslips_employee_id_fkey;
ALTER TABLE IF EXISTS ONLY public.employee_payments DROP CONSTRAINT IF EXISTS employee_payments_employee_id_fkey;
ALTER TABLE IF EXISTS ONLY public.email_logs DROP CONSTRAINT IF EXISTS email_logs_sent_by_fkey;
ALTER TABLE IF EXISTS ONLY public.email_logs DROP CONSTRAINT IF EXISTS email_logs_event_id_fkey;
ALTER TABLE IF EXISTS ONLY public.email_logs DROP CONSTRAINT IF EXISTS email_logs_client_id_fkey;
ALTER TABLE IF EXISTS ONLY public.dashboard_collection_series DROP CONSTRAINT IF EXISTS dashboard_collection_series_period_key_fkey;
ALTER TABLE IF EXISTS ONLY public.dashboard_aging_buckets DROP CONSTRAINT IF EXISTS dashboard_aging_buckets_period_key_fkey;
ALTER TABLE IF EXISTS ONLY public.customer_services DROP CONSTRAINT IF EXISTS customer_services_customer_id_fkey;
ALTER TABLE IF EXISTS ONLY public.customer_service_enrollments DROP CONSTRAINT IF EXISTS customer_service_enrollments_customer_id_fkey;
ALTER TABLE IF EXISTS ONLY public.customer_reward_ledger DROP CONSTRAINT IF EXISTS customer_reward_ledger_referral_id_fkey;
ALTER TABLE IF EXISTS ONLY public.customer_reward_ledger DROP CONSTRAINT IF EXISTS customer_reward_ledger_party_id_fkey;
ALTER TABLE IF EXISTS ONLY public.customer_reward_ledger DROP CONSTRAINT IF EXISTS customer_reward_ledger_customer_id_fkey;
ALTER TABLE IF EXISTS ONLY public.customer_reward_ledger DROP CONSTRAINT IF EXISTS customer_reward_ledger_applied_invoice_id_fkey;
ALTER TABLE IF EXISTS ONLY public.customer_referrals DROP CONSTRAINT IF EXISTS customer_referrals_referrer_party_id_fkey;
ALTER TABLE IF EXISTS ONLY public.customer_referrals DROP CONSTRAINT IF EXISTS customer_referrals_referrer_customer_id_fkey;
ALTER TABLE IF EXISTS ONLY public.customer_referrals DROP CONSTRAINT IF EXISTS customer_referrals_referred_customer_id_fkey;
ALTER TABLE IF EXISTS ONLY public.customer_profiles DROP CONSTRAINT IF EXISTS customer_profiles_customer_id_fkey;
ALTER TABLE IF EXISTS ONLY public.customer_phones DROP CONSTRAINT IF EXISTS customer_phones_customer_id_fkey;
ALTER TABLE IF EXISTS ONLY public.customer_emails DROP CONSTRAINT IF EXISTS customer_emails_customer_id_fkey;
ALTER TABLE IF EXISTS ONLY public.customer_contracts DROP CONSTRAINT IF EXISTS customer_contracts_customer_id_fkey;
ALTER TABLE IF EXISTS ONLY public.customer_aliases DROP CONSTRAINT IF EXISTS customer_aliases_customer_id_fkey;
ALTER TABLE IF EXISTS ONLY public.applications DROP CONSTRAINT IF EXISTS applications_event_id_fkey;
ALTER TABLE IF EXISTS ONLY public.applications DROP CONSTRAINT IF EXISTS applications_client_id_fkey;
DROP INDEX IF EXISTS public.referral_submissions_status_idx;
DROP INDEX IF EXISTS public.referral_submissions_referrer_idx;
DROP INDEX IF EXISTS public.referral_submissions_open_phone_idx;
DROP INDEX IF EXISTS public.referral_submissions_open_email_idx;
DROP INDEX IF EXISTS public.referral_intake_status_idx;
DROP INDEX IF EXISTS public.referral_intake_services_intake_idx;
DROP INDEX IF EXISTS public.referral_intake_referrer_idx;
DROP INDEX IF EXISTS public.referral_intake_phone_unique;
DROP INDEX IF EXISTS public.referral_intake_events_intake_idx;
DROP INDEX IF EXISTS public.referral_intake_email_unique;
DROP INDEX IF EXISTS public.payments_transaction_reference_idx;
DROP INDEX IF EXISTS public.payments_source_message_id_idx;
DROP INDEX IF EXISTS public.payments_review_status_idx;
DROP INDEX IF EXISTS public.payments_match_status_idx;
DROP INDEX IF EXISTS public.payments_duplicate_of_payment_id_idx;
DROP INDEX IF EXISTS public.payments_confirmed_zelle_transaction_reference_once_idx;
DROP INDEX IF EXISTS public.payments_confirmed_transaction_reference_once_idx;
DROP INDEX IF EXISTS public.payments_confirmed_invoice_once_idx;
DROP INDEX IF EXISTS public.other_expenses_region_idx;
DROP INDEX IF EXISTS public.other_expenses_direction_idx;
DROP INDEX IF EXISTS public.other_expenses_category_idx;
DROP INDEX IF EXISTS public.mwl_writer_idx;
DROP INDEX IF EXISTS public.mwl_assignment_idx;
DROP INDEX IF EXISTS public.media_sessions_user_idx;
DROP INDEX IF EXISTS public.mae_assignment_idx;
DROP INDEX IF EXISTS public.ma_writer_idx;
DROP INDEX IF EXISTS public.ma_status_idx;
DROP INDEX IF EXISTS public.ma_client_idx;
DROP INDEX IF EXISTS public.invoices_status_due_date_idx;
DROP INDEX IF EXISTS public.invoices_customer_status_idx;
DROP INDEX IF EXISTS public.invoice_reward_applications_invoice_idx;
DROP INDEX IF EXISTS public.invoice_reward_applications_customer_idx;
DROP INDEX IF EXISTS public.idx_source_pages_source;
DROP INDEX IF EXISTS public.idx_review_items_status;
DROP INDEX IF EXISTS public.idx_referral_submissions_referrer_party_id;
DROP INDEX IF EXISTS public.idx_referral_payouts_status;
DROP INDEX IF EXISTS public.idx_referral_payouts_scheduled_at;
DROP INDEX IF EXISTS public.idx_referral_payouts_reward_ledger_id;
DROP INDEX IF EXISTS public.idx_referral_payouts_referral_id;
DROP INDEX IF EXISTS public.idx_referral_payouts_party_id;
DROP INDEX IF EXISTS public.idx_referral_parties_status;
DROP INDEX IF EXISTS public.idx_referral_parties_party_type;
DROP INDEX IF EXISTS public.idx_referral_parties_email;
DROP INDEX IF EXISTS public.idx_referral_parties_customer_id;
DROP INDEX IF EXISTS public.idx_referral_events_referral_id;
DROP INDEX IF EXISTS public.idx_referral_events_referral_code;
DROP INDEX IF EXISTS public.idx_referral_events_event_type;
DROP INDEX IF EXISTS public.idx_referral_events_created_at;
DROP INDEX IF EXISTS public.idx_ingestion_items_run;
DROP INDEX IF EXISTS public.idx_events_deadline;
DROP INDEX IF EXISTS public.idx_events_category;
DROP INDEX IF EXISTS public.idx_email_logs_client;
DROP INDEX IF EXISTS public.idx_customer_reward_ledger_party_id;
DROP INDEX IF EXISTS public.idx_customer_referrals_referrer_party_id;
DROP INDEX IF EXISTS public.idx_customer_referrals_referral_code;
DROP INDEX IF EXISTS public.idx_customer_referrals_legitimacy_status;
DROP INDEX IF EXISTS public.idx_clients_lower_email;
DROP INDEX IF EXISTS public.idx_clients_email;
DROP INDEX IF EXISTS public.feedback_submissions_status_idx;
DROP INDEX IF EXISTS public.feedback_submissions_email_idx;
DROP INDEX IF EXISTS public.feedback_submissions_customer_idx;
DROP INDEX IF EXISTS public.exceptions_status_idx;
DROP INDEX IF EXISTS public.exceptions_deleted_idx;
DROP INDEX IF EXISTS public.exceptions_archived_idx;
DROP INDEX IF EXISTS public.exception_resolution_history_source_message_idx;
DROP INDEX IF EXISTS public.exception_resolution_history_resolved_at_idx;
DROP INDEX IF EXISTS public.exception_resolution_history_customer_idx;
DROP INDEX IF EXISTS public.employees_status_idx;
DROP INDEX IF EXISTS public.employees_personal_mobile_idx;
DROP INDEX IF EXISTS public.employees_personal_email_idx;
DROP INDEX IF EXISTS public.employees_official_mobile_idx;
DROP INDEX IF EXISTS public.employees_official_email_idx;
DROP INDEX IF EXISTS public.employee_payslips_employee_idx;
DROP INDEX IF EXISTS public.employee_payments_status_idx;
DROP INDEX IF EXISTS public.employee_payments_region_idx;
DROP INDEX IF EXISTS public.employee_payments_employee_idx;
DROP INDEX IF EXISTS public.customers_normalized_name_idx;
DROP INDEX IF EXISTS public.customers_customer_code_idx;
DROP INDEX IF EXISTS public.customer_service_enrollments_service_code_idx;
DROP INDEX IF EXISTS public.customer_service_enrollments_customer_date_idx;
DROP INDEX IF EXISTS public.customer_reward_ledger_referral_bonus_idx;
DROP INDEX IF EXISTS public.customer_reward_ledger_customer_status_idx;
DROP INDEX IF EXISTS public.customer_referrals_referrer_status_idx;
DROP INDEX IF EXISTS public.customer_referrals_referred_status_idx;
DROP INDEX IF EXISTS public.customer_profiles_status_idx;
DROP INDEX IF EXISTS public.customer_phones_last4_idx;
DROP INDEX IF EXISTS public.customer_emails_normalized_email_idx;
DROP INDEX IF EXISTS public.customer_contracts_storage_key_idx;
DROP INDEX IF EXISTS public.customer_contracts_customer_created_idx;
DROP INDEX IF EXISTS public.customer_aliases_phone_last4_idx;
DROP INDEX IF EXISTS public.customer_aliases_normalized_name_idx;
DROP INDEX IF EXISTS public.customer_aliases_email_idx;
DROP INDEX IF EXISTS public.business_contracts_type_idx;
DROP INDEX IF EXISTS public.business_contracts_storage_key_idx;
DROP INDEX IF EXISTS public.business_contracts_search_idx;
DROP INDEX IF EXISTS public.business_contracts_owner_idx;
DROP INDEX IF EXISTS public.auth_audit_events_username_idx;
DROP INDEX IF EXISTS public.auth_audit_events_type_outcome_idx;
DROP INDEX IF EXISTS public.auth_audit_events_created_at_idx;
DROP INDEX IF EXISTS public.activity_events_created_at_idx;
ALTER TABLE IF EXISTS ONLY public.users DROP CONSTRAINT IF EXISTS users_pkey;
ALTER TABLE IF EXISTS ONLY public.users DROP CONSTRAINT IF EXISTS users_email_key;
ALTER TABLE IF EXISTS ONLY public.system_settings DROP CONSTRAINT IF EXISTS system_settings_pkey;
ALTER TABLE IF EXISTS ONLY public.sources DROP CONSTRAINT IF EXISTS sources_pkey;
ALTER TABLE IF EXISTS ONLY public.source_pages DROP CONSTRAINT IF EXISTS source_pages_source_id_url_key;
ALTER TABLE IF EXISTS ONLY public.source_pages DROP CONSTRAINT IF EXISTS source_pages_pkey;
ALTER TABLE IF EXISTS ONLY public.sessions DROP CONSTRAINT IF EXISTS sessions_pkey;
ALTER TABLE IF EXISTS ONLY public.schema_migrations DROP CONSTRAINT IF EXISTS schema_migrations_pkey;
ALTER TABLE IF EXISTS ONLY public.review_items DROP CONSTRAINT IF EXISTS review_items_pkey;
ALTER TABLE IF EXISTS ONLY public.referral_submissions DROP CONSTRAINT IF EXISTS referral_submissions_pkey;
ALTER TABLE IF EXISTS ONLY public.referral_payouts DROP CONSTRAINT IF EXISTS referral_payouts_pkey;
ALTER TABLE IF EXISTS ONLY public.referral_parties DROP CONSTRAINT IF EXISTS referral_parties_referral_code_key;
ALTER TABLE IF EXISTS ONLY public.referral_parties DROP CONSTRAINT IF EXISTS referral_parties_pkey;
ALTER TABLE IF EXISTS ONLY public.referral_intake_services DROP CONSTRAINT IF EXISTS referral_intake_services_pkey;
ALTER TABLE IF EXISTS ONLY public.referral_intake_services DROP CONSTRAINT IF EXISTS referral_intake_services_intake_id_service_key_key;
ALTER TABLE IF EXISTS ONLY public.referral_intake DROP CONSTRAINT IF EXISTS referral_intake_ref_code_key;
ALTER TABLE IF EXISTS ONLY public.referral_intake DROP CONSTRAINT IF EXISTS referral_intake_pkey;
ALTER TABLE IF EXISTS ONLY public.referral_intake_events DROP CONSTRAINT IF EXISTS referral_intake_events_pkey;
ALTER TABLE IF EXISTS ONLY public.referral_events DROP CONSTRAINT IF EXISTS referral_events_pkey;
ALTER TABLE IF EXISTS ONLY public.recommendations DROP CONSTRAINT IF EXISTS recommendations_pkey;
ALTER TABLE IF EXISTS ONLY public.recommendations DROP CONSTRAINT IF EXISTS recommendations_client_id_event_id_key;
ALTER TABLE IF EXISTS ONLY public.processed_messages DROP CONSTRAINT IF EXISTS processed_messages_pkey;
ALTER TABLE IF EXISTS ONLY public.payments DROP CONSTRAINT IF EXISTS payments_pkey;
ALTER TABLE IF EXISTS ONLY public.other_expenses DROP CONSTRAINT IF EXISTS other_expenses_pkey;
ALTER TABLE IF EXISTS ONLY public.other_expenses DROP CONSTRAINT IF EXISTS other_expenses_expense_code_key;
ALTER TABLE IF EXISTS ONLY public.media_work_log DROP CONSTRAINT IF EXISTS media_work_log_pkey;
ALTER TABLE IF EXISTS ONLY public.media_users DROP CONSTRAINT IF EXISTS media_users_pkey;
ALTER TABLE IF EXISTS ONLY public.media_users DROP CONSTRAINT IF EXISTS media_users_email_key;
ALTER TABLE IF EXISTS ONLY public.media_sessions DROP CONSTRAINT IF EXISTS media_sessions_pkey;
ALTER TABLE IF EXISTS ONLY public.media_assignments DROP CONSTRAINT IF EXISTS media_assignments_pkey;
ALTER TABLE IF EXISTS ONLY public.media_assignments DROP CONSTRAINT IF EXISTS media_assignments_code_key;
ALTER TABLE IF EXISTS ONLY public.media_assignment_events DROP CONSTRAINT IF EXISTS media_assignment_events_pkey;
ALTER TABLE IF EXISTS ONLY public.invoices DROP CONSTRAINT IF EXISTS invoices_pkey;
ALTER TABLE IF EXISTS ONLY public.invoices DROP CONSTRAINT IF EXISTS invoices_invoice_code_key;
ALTER TABLE IF EXISTS ONLY public.invoice_reward_applications DROP CONSTRAINT IF EXISTS invoice_reward_applications_reward_id_key;
ALTER TABLE IF EXISTS ONLY public.invoice_reward_applications DROP CONSTRAINT IF EXISTS invoice_reward_applications_pkey;
ALTER TABLE IF EXISTS ONLY public.integration_sync_log DROP CONSTRAINT IF EXISTS integration_sync_log_pkey;
ALTER TABLE IF EXISTS ONLY public.integration_states DROP CONSTRAINT IF EXISTS integration_states_pkey;
ALTER TABLE IF EXISTS ONLY public.ingestion_runs DROP CONSTRAINT IF EXISTS ingestion_runs_pkey;
ALTER TABLE IF EXISTS ONLY public.ingestion_items DROP CONSTRAINT IF EXISTS ingestion_items_pkey;
ALTER TABLE IF EXISTS ONLY public.feedback_submissions DROP CONSTRAINT IF EXISTS feedback_submissions_pkey;
ALTER TABLE IF EXISTS ONLY public.exceptions DROP CONSTRAINT IF EXISTS exceptions_pkey;
ALTER TABLE IF EXISTS ONLY public.exception_resolution_history DROP CONSTRAINT IF EXISTS exception_resolution_history_pkey;
ALTER TABLE IF EXISTS ONLY public.exception_candidates DROP CONSTRAINT IF EXISTS exception_candidates_pkey;
ALTER TABLE IF EXISTS ONLY public.events DROP CONSTRAINT IF EXISTS events_pkey;
ALTER TABLE IF EXISTS ONLY public.employees DROP CONSTRAINT IF EXISTS employees_pkey;
ALTER TABLE IF EXISTS ONLY public.employees DROP CONSTRAINT IF EXISTS employees_employee_code_key;
ALTER TABLE IF EXISTS ONLY public.employee_payslips DROP CONSTRAINT IF EXISTS employee_payslips_pkey;
ALTER TABLE IF EXISTS ONLY public.employee_payslips DROP CONSTRAINT IF EXISTS employee_payslips_employee_id_pay_period_label_key;
ALTER TABLE IF EXISTS ONLY public.employee_payments DROP CONSTRAINT IF EXISTS employee_payments_pkey;
ALTER TABLE IF EXISTS ONLY public.email_logs DROP CONSTRAINT IF EXISTS email_logs_pkey;
ALTER TABLE IF EXISTS ONLY public.denylisted_domains DROP CONSTRAINT IF EXISTS denylisted_domains_pkey;
ALTER TABLE IF EXISTS ONLY public.denylisted_domains DROP CONSTRAINT IF EXISTS denylisted_domains_domain_key;
ALTER TABLE IF EXISTS ONLY public.dashboard_snapshots DROP CONSTRAINT IF EXISTS dashboard_snapshots_pkey;
ALTER TABLE IF EXISTS ONLY public.dashboard_collection_series DROP CONSTRAINT IF EXISTS dashboard_collection_series_pkey;
ALTER TABLE IF EXISTS ONLY public.dashboard_aging_buckets DROP CONSTRAINT IF EXISTS dashboard_aging_buckets_pkey;
ALTER TABLE IF EXISTS ONLY public.customers DROP CONSTRAINT IF EXISTS customers_pkey;
ALTER TABLE IF EXISTS ONLY public.customer_services DROP CONSTRAINT IF EXISTS customer_services_pkey;
ALTER TABLE IF EXISTS ONLY public.customer_service_enrollments DROP CONSTRAINT IF EXISTS customer_service_enrollments_pkey;
ALTER TABLE IF EXISTS ONLY public.customer_reward_ledger DROP CONSTRAINT IF EXISTS customer_reward_ledger_pkey;
ALTER TABLE IF EXISTS ONLY public.customer_referrals DROP CONSTRAINT IF EXISTS customer_referrals_referred_customer_id_key;
ALTER TABLE IF EXISTS ONLY public.customer_referrals DROP CONSTRAINT IF EXISTS customer_referrals_referral_code_key;
ALTER TABLE IF EXISTS ONLY public.customer_referrals DROP CONSTRAINT IF EXISTS customer_referrals_pkey;
ALTER TABLE IF EXISTS ONLY public.customer_profiles DROP CONSTRAINT IF EXISTS customer_profiles_pkey;
ALTER TABLE IF EXISTS ONLY public.customer_phones DROP CONSTRAINT IF EXISTS customer_phones_pkey;
ALTER TABLE IF EXISTS ONLY public.customer_emails DROP CONSTRAINT IF EXISTS customer_emails_pkey;
ALTER TABLE IF EXISTS ONLY public.customer_contracts DROP CONSTRAINT IF EXISTS customer_contracts_pkey;
ALTER TABLE IF EXISTS ONLY public.customer_aliases DROP CONSTRAINT IF EXISTS customer_aliases_pkey;
ALTER TABLE IF EXISTS ONLY public.clients DROP CONSTRAINT IF EXISTS clients_pkey;
ALTER TABLE IF EXISTS ONLY public.business_contracts DROP CONSTRAINT IF EXISTS business_contracts_pkey;
ALTER TABLE IF EXISTS ONLY public.auth_audit_events DROP CONSTRAINT IF EXISTS auth_audit_events_pkey;
ALTER TABLE IF EXISTS ONLY public.applications DROP CONSTRAINT IF EXISTS applications_pkey;
ALTER TABLE IF EXISTS ONLY public.applications DROP CONSTRAINT IF EXISTS applications_client_id_event_id_key;
ALTER TABLE IF EXISTS ONLY public.app_sequences DROP CONSTRAINT IF EXISTS app_sequences_pkey;
ALTER TABLE IF EXISTS ONLY public.activity_events DROP CONSTRAINT IF EXISTS activity_events_pkey;
ALTER TABLE IF EXISTS public.integration_sync_log ALTER COLUMN id DROP DEFAULT;
DROP TABLE IF EXISTS public.users;
DROP TABLE IF EXISTS public.system_settings;
DROP TABLE IF EXISTS public.sources;
DROP TABLE IF EXISTS public.source_pages;
DROP TABLE IF EXISTS public.sessions;
DROP TABLE IF EXISTS public.schema_migrations;
DROP TABLE IF EXISTS public.review_items;
DROP TABLE IF EXISTS public.referral_submissions;
DROP TABLE IF EXISTS public.referral_payouts;
DROP TABLE IF EXISTS public.referral_parties;
DROP TABLE IF EXISTS public.referral_intake_services;
DROP TABLE IF EXISTS public.referral_intake_events;
DROP TABLE IF EXISTS public.referral_intake;
DROP TABLE IF EXISTS public.referral_events;
DROP TABLE IF EXISTS public.recommendations;
DROP TABLE IF EXISTS public.processed_messages;
DROP TABLE IF EXISTS public.payments;
DROP TABLE IF EXISTS public.other_expenses;
DROP TABLE IF EXISTS public.media_work_log;
DROP TABLE IF EXISTS public.media_users;
DROP TABLE IF EXISTS public.media_sessions;
DROP TABLE IF EXISTS public.media_assignments;
DROP TABLE IF EXISTS public.media_assignment_events;
DROP SEQUENCE IF EXISTS public.media_assignment_code_seq;
DROP TABLE IF EXISTS public.invoice_reward_applications;
DROP SEQUENCE IF EXISTS public.integration_sync_log_id_seq;
DROP TABLE IF EXISTS public.integration_sync_log;
DROP TABLE IF EXISTS public.integration_states;
DROP TABLE IF EXISTS public.ingestion_runs;
DROP TABLE IF EXISTS public.ingestion_items;
DROP VIEW IF EXISTS public.former_employees;
DROP TABLE IF EXISTS public.feedback_submissions;
DROP TABLE IF EXISTS public.exceptions;
DROP TABLE IF EXISTS public.exception_resolution_history;
DROP TABLE IF EXISTS public.exception_candidates;
DROP TABLE IF EXISTS public.events;
DROP TABLE IF EXISTS public.employees;
DROP TABLE IF EXISTS public.employee_payslips;
DROP TABLE IF EXISTS public.employee_payments;
DROP TABLE IF EXISTS public.email_logs;
DROP TABLE IF EXISTS public.denylisted_domains;
DROP TABLE IF EXISTS public.dashboard_snapshots;
DROP TABLE IF EXISTS public.dashboard_collection_series;
DROP TABLE IF EXISTS public.dashboard_aging_buckets;
DROP TABLE IF EXISTS public.customer_services;
DROP TABLE IF EXISTS public.customer_service_enrollments;
DROP TABLE IF EXISTS public.customer_reward_ledger;
DROP TABLE IF EXISTS public.customer_referrals;
DROP TABLE IF EXISTS public.customer_profiles;
DROP TABLE IF EXISTS public.customer_phones;
DROP VIEW IF EXISTS public.customer_engagement_status;
DROP TABLE IF EXISTS public.invoices;
DROP TABLE IF EXISTS public.customers;
DROP TABLE IF EXISTS public.customer_emails;
DROP TABLE IF EXISTS public.customer_contracts;
DROP TABLE IF EXISTS public.customer_aliases;
DROP TABLE IF EXISTS public.clients;
DROP TABLE IF EXISTS public.business_contracts;
DROP TABLE IF EXISTS public.auth_audit_events;
DROP TABLE IF EXISTS public.applications;
DROP TABLE IF EXISTS public.app_sequences;
DROP TABLE IF EXISTS public.activity_events;
SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: activity_events; Type: TABLE; Schema: public; Owner: setu
--

CREATE TABLE public.activity_events (
    id text NOT NULL,
    label text NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    actor_username text
);


ALTER TABLE public.activity_events OWNER TO setu;

--
-- Name: app_sequences; Type: TABLE; Schema: public; Owner: setu
--

CREATE TABLE public.app_sequences (
    sequence_name text NOT NULL,
    next_value bigint NOT NULL
);


ALTER TABLE public.app_sequences OWNER TO setu;

--
-- Name: applications; Type: TABLE; Schema: public; Owner: setu
--

CREATE TABLE public.applications (
    id text NOT NULL,
    client_id text NOT NULL,
    event_id text NOT NULL,
    status text DEFAULT 'tracking'::text NOT NULL,
    applied_at timestamp with time zone,
    notes text DEFAULT ''::text NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL
);


ALTER TABLE public.applications OWNER TO setu;

--
-- Name: auth_audit_events; Type: TABLE; Schema: public; Owner: setu
--

CREATE TABLE public.auth_audit_events (
    id text NOT NULL,
    event_type text NOT NULL,
    outcome text NOT NULL,
    username text,
    user_id text,
    actor_username text,
    ip_hash text,
    user_agent_hash text,
    request_method text,
    request_path text,
    metadata jsonb DEFAULT '{}'::jsonb NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    CONSTRAINT auth_audit_events_outcome_check CHECK ((outcome = ANY (ARRAY['success'::text, 'failure'::text, 'info'::text])))
);


ALTER TABLE public.auth_audit_events OWNER TO setu;

--
-- Name: business_contracts; Type: TABLE; Schema: public; Owner: setu
--

CREATE TABLE public.business_contracts (
    id text NOT NULL,
    owner_category text NOT NULL,
    owner_id text,
    owner_code text,
    owner_name text NOT NULL,
    contract_type text NOT NULL,
    contract_type_label text NOT NULL,
    file_name text NOT NULL,
    mime_type text NOT NULL,
    file_size_bytes integer DEFAULT 0 NOT NULL,
    storage_provider text NOT NULL,
    storage_key text NOT NULL,
    summary text,
    notes text,
    contract_date date,
    effective_date date,
    expiration_date date,
    uploaded_by_username text,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL,
    CONSTRAINT business_contracts_owner_category_check CHECK ((owner_category = ANY (ARRAY['employee'::text, 'stakeholder'::text, 'other'::text]))),
    CONSTRAINT business_contracts_storage_provider_check CHECK ((storage_provider = ANY (ARRAY['local'::text, 's3'::text])))
);


ALTER TABLE public.business_contracts OWNER TO setu;

--
-- Name: clients; Type: TABLE; Schema: public; Owner: setu
--

CREATE TABLE public.clients (
    id text NOT NULL,
    name text NOT NULL,
    email text NOT NULL,
    field text DEFAULT ''::text NOT NULL,
    location text DEFAULT ''::text NOT NULL,
    target_criteria text[] DEFAULT '{}'::text[] NOT NULL,
    covered_criteria text[] DEFAULT '{}'::text[] NOT NULL,
    keywords text[] DEFAULT '{}'::text[] NOT NULL,
    preferred_categories text[] DEFAULT '{}'::text[] NOT NULL,
    engagement_status text DEFAULT 'unknown'::text NOT NULL,
    engagement_as_of timestamp with time zone,
    notes text DEFAULT ''::text NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL,
    CONSTRAINT clients_engagement_status_check CHECK ((engagement_status = ANY (ARRAY['active'::text, 'dormant'::text, 'inactive'::text, 'unknown'::text])))
);


ALTER TABLE public.clients OWNER TO setu;

--
-- Name: customer_aliases; Type: TABLE; Schema: public; Owner: setu
--

CREATE TABLE public.customer_aliases (
    id text NOT NULL,
    customer_id text NOT NULL,
    alias_name text NOT NULL,
    normalized_name text NOT NULL,
    relation text,
    email text,
    normalized_email text,
    phone_last4 text,
    created_at timestamp with time zone DEFAULT now() NOT NULL
);


ALTER TABLE public.customer_aliases OWNER TO setu;

--
-- Name: customer_contracts; Type: TABLE; Schema: public; Owner: setu
--

CREATE TABLE public.customer_contracts (
    id text NOT NULL,
    customer_id text NOT NULL,
    file_name text NOT NULL,
    mime_type text NOT NULL,
    file_size_bytes integer DEFAULT 0 NOT NULL,
    storage_provider text NOT NULL,
    storage_key text NOT NULL,
    extracted_text_preview text,
    contract_date date,
    service_start_date date,
    total_fee numeric(12,2),
    installment_count integer DEFAULT 0 NOT NULL,
    parsed_fields jsonb DEFAULT '{}'::jsonb NOT NULL,
    critical_fields jsonb DEFAULT '{}'::jsonb NOT NULL,
    uploaded_by_username text,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL,
    CONSTRAINT customer_contracts_storage_provider_check CHECK ((storage_provider = ANY (ARRAY['local'::text, 's3'::text])))
);


ALTER TABLE public.customer_contracts OWNER TO setu;

--
-- Name: customer_emails; Type: TABLE; Schema: public; Owner: setu
--

CREATE TABLE public.customer_emails (
    id text NOT NULL,
    customer_id text NOT NULL,
    email text NOT NULL,
    normalized_email text NOT NULL,
    label text,
    is_primary boolean DEFAULT false NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL
);


ALTER TABLE public.customer_emails OWNER TO setu;

--
-- Name: customers; Type: TABLE; Schema: public; Owner: setu
--

CREATE TABLE public.customers (
    id text NOT NULL,
    initials text NOT NULL,
    full_name text NOT NULL,
    normalized_name text NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL,
    customer_code text
);


ALTER TABLE public.customers OWNER TO setu;

--
-- Name: invoices; Type: TABLE; Schema: public; Owner: setu
--

CREATE TABLE public.invoices (
    id text NOT NULL,
    invoice_code text NOT NULL,
    customer_id text NOT NULL,
    delivery_email text,
    service_name text NOT NULL,
    milestone text,
    base_amount numeric(12,2) NOT NULL,
    discount_pct numeric(6,2) DEFAULT 0 NOT NULL,
    zelle_amount numeric(12,2) NOT NULL,
    card_amount numeric(12,2) NOT NULL,
    due_date date NOT NULL,
    status text NOT NULL,
    source text NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL,
    referral_bonus_amount numeric(12,2) DEFAULT 0 NOT NULL,
    CONSTRAINT invoices_status_check CHECK ((status = ANY (ARRAY['draft'::text, 'sent'::text, 'paid'::text, 'overdue'::text])))
);


ALTER TABLE public.invoices OWNER TO setu;

--
-- Name: customer_engagement_status; Type: VIEW; Schema: public; Owner: setu
--

CREATE VIEW public.customer_engagement_status AS
 WITH primary_emails AS (
         SELECT DISTINCT ON (customer_emails.customer_id) customer_emails.customer_id,
            customer_emails.email
           FROM public.customer_emails
          ORDER BY customer_emails.customer_id, customer_emails.is_primary DESC, customer_emails.created_at, customer_emails.id
        ), overdue_invoices AS (
         SELECT invoices.customer_id,
            count(*) FILTER (WHERE ((invoices.status <> 'paid'::text) AND (invoices.due_date < CURRENT_DATE))) AS overdue_count,
            min(invoices.due_date) FILTER (WHERE ((invoices.status <> 'paid'::text) AND (invoices.due_date < CURRENT_DATE))) AS oldest_overdue
           FROM public.invoices
          GROUP BY invoices.customer_id
        )
 SELECT customers.id AS customer_id,
    primary_emails.email,
        CASE
            WHEN (COALESCE(overdue_invoices.overdue_count, (0)::bigint) = 0) THEN 'active'::text
            WHEN (overdue_invoices.oldest_overdue >= (CURRENT_DATE - '30 days'::interval)) THEN 'dormant'::text
            ELSE 'inactive'::text
        END AS engagement_status,
    now() AS as_of
   FROM ((public.customers
     LEFT JOIN primary_emails ON ((primary_emails.customer_id = customers.id)))
     LEFT JOIN overdue_invoices ON ((overdue_invoices.customer_id = customers.id)));


ALTER VIEW public.customer_engagement_status OWNER TO setu;

--
-- Name: customer_phones; Type: TABLE; Schema: public; Owner: setu
--

CREATE TABLE public.customer_phones (
    id text NOT NULL,
    customer_id text NOT NULL,
    phone_value text NOT NULL,
    normalized_digits text NOT NULL,
    phone_last4 text NOT NULL,
    label text,
    is_primary boolean DEFAULT false NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL
);


ALTER TABLE public.customer_phones OWNER TO setu;

--
-- Name: customer_profiles; Type: TABLE; Schema: public; Owner: setu
--

CREATE TABLE public.customer_profiles (
    customer_id text NOT NULL,
    onboarding_status text DEFAULT 'complete'::text NOT NULL,
    intake_source text DEFAULT 'seed'::text NOT NULL,
    preferred_payment_method text DEFAULT 'zelle'::text NOT NULL,
    billing_cadence text DEFAULT 'per_milestone'::text NOT NULL,
    referral_source text,
    billing_notes text,
    onboarded_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL,
    home_address_line1 text,
    home_address_line2 text,
    home_city text,
    home_state text,
    home_postal_code text,
    home_country text,
    service_start_date date,
    fee_type text DEFAULT 'one_time'::text NOT NULL,
    CONSTRAINT customer_profiles_billing_cadence_check CHECK ((billing_cadence = ANY (ARRAY['per_milestone'::text, 'monthly'::text, 'custom'::text]))),
    CONSTRAINT customer_profiles_fee_type_check CHECK ((fee_type = ANY (ARRAY['one_time'::text, 'recurring'::text]))),
    CONSTRAINT customer_profiles_intake_source_check CHECK ((intake_source = ANY (ARRAY['onboarding'::text, 'invoice'::text, 'seed'::text, 'import'::text]))),
    CONSTRAINT customer_profiles_onboarding_status_check CHECK ((onboarding_status = ANY (ARRAY['complete'::text, 'needs_follow_up'::text]))),
    CONSTRAINT customer_profiles_preferred_payment_method_check CHECK ((preferred_payment_method = ANY (ARRAY['zelle'::text, 'card'::text, 'both'::text])))
);


ALTER TABLE public.customer_profiles OWNER TO setu;

--
-- Name: customer_referrals; Type: TABLE; Schema: public; Owner: setu
--

CREATE TABLE public.customer_referrals (
    id text NOT NULL,
    referrer_customer_id text NOT NULL,
    referred_customer_id text NOT NULL,
    status text DEFAULT 'active'::text NOT NULL,
    bonus_amount numeric(12,2) NOT NULL,
    qualifying_paid_amount numeric(12,2) NOT NULL,
    qualifying_months integer NOT NULL,
    program_snapshot jsonb DEFAULT '{}'::jsonb NOT NULL,
    notes text,
    qualified_at timestamp with time zone,
    awarded_at timestamp with time zone,
    disabled_at timestamp with time zone,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL,
    relationship_label text,
    referred_on date,
    referrer_party_id text,
    referral_code text,
    legitimacy_status text DEFAULT 'pending_review'::text NOT NULL,
    legitimacy_reviewed_by text,
    legitimacy_reviewed_at timestamp with time zone,
    legitimacy_notes text,
    rejection_reason text,
    CONSTRAINT customer_referrals_legitimacy_status_check CHECK ((legitimacy_status = ANY (ARRAY['pending_review'::text, 'verified'::text, 'rejected'::text, 'abuse_flagged'::text]))),
    CONSTRAINT customer_referrals_status_check CHECK ((status = ANY (ARRAY['active'::text, 'qualified'::text, 'awarded'::text, 'disabled'::text])))
);


ALTER TABLE public.customer_referrals OWNER TO setu;

--
-- Name: customer_reward_ledger; Type: TABLE; Schema: public; Owner: setu
--

CREATE TABLE public.customer_reward_ledger (
    id text NOT NULL,
    customer_id text NOT NULL,
    referral_id text,
    reward_type text DEFAULT 'referral_bonus'::text NOT NULL,
    status text DEFAULT 'available'::text NOT NULL,
    amount numeric(12,2) NOT NULL,
    description text,
    earned_at timestamp with time zone DEFAULT now() NOT NULL,
    applied_at timestamp with time zone,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    applied_invoice_id text,
    applied_by_username text,
    delivery_method text DEFAULT 'invoice_discount'::text NOT NULL,
    party_id text,
    CONSTRAINT customer_reward_ledger_delivery_method_check CHECK ((delivery_method = ANY (ARRAY['invoice_discount'::text, 'payroll'::text, 'vendor_payment'::text, 'manual'::text]))),
    CONSTRAINT customer_reward_ledger_status_check CHECK ((status = ANY (ARRAY['available'::text, 'applied'::text, 'cancelled'::text])))
);


ALTER TABLE public.customer_reward_ledger OWNER TO setu;

--
-- Name: customer_service_enrollments; Type: TABLE; Schema: public; Owner: setu
--

CREATE TABLE public.customer_service_enrollments (
    id text NOT NULL,
    customer_id text NOT NULL,
    service_name text NOT NULL,
    service_code text,
    is_custom boolean DEFAULT false NOT NULL,
    enrolled_at timestamp with time zone NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL
);


ALTER TABLE public.customer_service_enrollments OWNER TO setu;

--
-- Name: customer_services; Type: TABLE; Schema: public; Owner: setu
--

CREATE TABLE public.customer_services (
    customer_id text NOT NULL,
    service_name text NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL
);


ALTER TABLE public.customer_services OWNER TO setu;

--
-- Name: dashboard_aging_buckets; Type: TABLE; Schema: public; Owner: setu
--

CREATE TABLE public.dashboard_aging_buckets (
    period_key text NOT NULL,
    sort_order integer NOT NULL,
    label text NOT NULL,
    amount numeric(12,2) NOT NULL,
    width integer NOT NULL,
    tone text NOT NULL
);


ALTER TABLE public.dashboard_aging_buckets OWNER TO setu;

--
-- Name: dashboard_collection_series; Type: TABLE; Schema: public; Owner: setu
--

CREATE TABLE public.dashboard_collection_series (
    period_key text NOT NULL,
    sort_order integer NOT NULL,
    month_label text NOT NULL,
    zelle numeric(12,2) NOT NULL,
    stripe numeric(12,2) NOT NULL
);


ALTER TABLE public.dashboard_collection_series OWNER TO setu;

--
-- Name: dashboard_snapshots; Type: TABLE; Schema: public; Owner: setu
--

CREATE TABLE public.dashboard_snapshots (
    period_key text NOT NULL,
    date_label text NOT NULL,
    period_label text NOT NULL,
    collected numeric(12,2) NOT NULL,
    outstanding numeric(12,2) NOT NULL,
    expected numeric(12,2) NOT NULL,
    auto_match_rate text NOT NULL,
    avg_days_to_pay text NOT NULL,
    active_customers integer NOT NULL,
    manual_hours_saved text NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL
);


ALTER TABLE public.dashboard_snapshots OWNER TO setu;

--
-- Name: denylisted_domains; Type: TABLE; Schema: public; Owner: setu
--

CREATE TABLE public.denylisted_domains (
    id text NOT NULL,
    domain text NOT NULL,
    reason text DEFAULT ''::text NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL
);


ALTER TABLE public.denylisted_domains OWNER TO setu;

--
-- Name: email_logs; Type: TABLE; Schema: public; Owner: setu
--

CREATE TABLE public.email_logs (
    id text NOT NULL,
    client_id text NOT NULL,
    event_id text,
    to_email text NOT NULL,
    subject text NOT NULL,
    body text NOT NULL,
    provider_status text NOT NULL,
    provider_message_id text,
    sent_by text,
    created_at timestamp with time zone DEFAULT now() NOT NULL
);


ALTER TABLE public.email_logs OWNER TO setu;

--
-- Name: employee_payments; Type: TABLE; Schema: public; Owner: setu
--

CREATE TABLE public.employee_payments (
    id text NOT NULL,
    employee_id text NOT NULL,
    payment_type text NOT NULL,
    amount numeric(12,2) NOT NULL,
    currency text DEFAULT 'USD'::text NOT NULL,
    payment_date date NOT NULL,
    status text DEFAULT 'paid'::text NOT NULL,
    region text,
    memo text,
    reference text,
    recorded_by_username text,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL,
    CONSTRAINT employee_payments_amount_check CHECK ((amount >= (0)::numeric)),
    CONSTRAINT employee_payments_payment_type_check CHECK ((payment_type = ANY (ARRAY['monthly_salary'::text, 'joining_bonus'::text, 'annual_bonus'::text, 'referral_bonus'::text, 'reimbursement'::text, 'other'::text]))),
    CONSTRAINT employee_payments_status_check CHECK ((status = ANY (ARRAY['scheduled'::text, 'paid'::text, 'cancelled'::text])))
);


ALTER TABLE public.employee_payments OWNER TO setu;

--
-- Name: employee_payslips; Type: TABLE; Schema: public; Owner: setu
--

CREATE TABLE public.employee_payslips (
    id text NOT NULL,
    employee_id text NOT NULL,
    pay_period_label text NOT NULL,
    period_start date NOT NULL,
    period_end date NOT NULL,
    payment_ids jsonb DEFAULT '[]'::jsonb NOT NULL,
    gross_amount numeric(12,2) DEFAULT 0 NOT NULL,
    currency text DEFAULT 'USD'::text NOT NULL,
    generated_by_username text,
    generated_at timestamp with time zone DEFAULT now() NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL
);


ALTER TABLE public.employee_payslips OWNER TO setu;

--
-- Name: employees; Type: TABLE; Schema: public; Owner: setu
--

CREATE TABLE public.employees (
    id text NOT NULL,
    employee_code text NOT NULL,
    first_name text NOT NULL,
    middle_name text,
    last_name text NOT NULL,
    preferred_name text,
    personal_email text,
    normalized_personal_email text,
    official_email text,
    normalized_official_email text,
    personal_mobile text,
    personal_mobile_digits text,
    official_mobile text,
    official_mobile_digits text,
    title text NOT NULL,
    department text NOT NULL,
    region text NOT NULL,
    manager_name text,
    status text DEFAULT 'current'::text NOT NULL,
    date_of_joining date NOT NULL,
    date_of_exit date,
    promotion_history jsonb DEFAULT '[]'::jsonb NOT NULL,
    hr_comments text,
    one_time_joining_bonus numeric(12,2) DEFAULT 0 NOT NULL,
    annual_bonus numeric(12,2) DEFAULT 0 NOT NULL,
    monthly_salary numeric(12,2) DEFAULT 0 NOT NULL,
    currency text DEFAULT 'USD'::text NOT NULL,
    critical_info jsonb DEFAULT '{}'::jsonb NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL,
    CONSTRAINT employees_status_check CHECK ((status = ANY (ARRAY['current'::text, 'terminated'::text, 'left_company'::text, 'on_leave'::text, 'contractor'::text])))
);


ALTER TABLE public.employees OWNER TO setu;

--
-- Name: events; Type: TABLE; Schema: public; Owner: setu
--

CREATE TABLE public.events (
    id text NOT NULL,
    title text NOT NULL,
    category text NOT NULL,
    fee_amount numeric(12,2),
    fee_currency text DEFAULT 'USD'::text NOT NULL,
    fee_purpose text DEFAULT ''::text NOT NULL,
    credibility_tier integer NOT NULL,
    manual_status text DEFAULT 'active'::text NOT NULL,
    deadline date,
    criteria_tags text[] DEFAULT '{}'::text[] NOT NULL,
    keywords text[] DEFAULT '{}'::text[] NOT NULL,
    field text DEFAULT ''::text NOT NULL,
    location text DEFAULT ''::text NOT NULL,
    apply_url text DEFAULT ''::text NOT NULL,
    source_url text DEFAULT ''::text NOT NULL,
    source_id text,
    summary text DEFAULT ''::text NOT NULL,
    actionability integer DEFAULT 3 NOT NULL,
    extraction_confidence numeric(5,2),
    last_seen_at timestamp with time zone,
    content_hash text,
    notes text DEFAULT ''::text NOT NULL,
    archived boolean DEFAULT false NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL,
    CONSTRAINT events_actionability_check CHECK (((actionability >= 1) AND (actionability <= 5))),
    CONSTRAINT events_credibility_tier_check CHECK (((credibility_tier >= 1) AND (credibility_tier <= 3)))
);


ALTER TABLE public.events OWNER TO setu;

--
-- Name: exception_candidates; Type: TABLE; Schema: public; Owner: setu
--

CREATE TABLE public.exception_candidates (
    exception_id text NOT NULL,
    customer_id text NOT NULL,
    candidate_name text NOT NULL,
    note text NOT NULL,
    is_primary boolean DEFAULT false NOT NULL,
    sort_order integer DEFAULT 0 NOT NULL
);


ALTER TABLE public.exception_candidates OWNER TO setu;

--
-- Name: exception_resolution_history; Type: TABLE; Schema: public; Owner: setu
--

CREATE TABLE public.exception_resolution_history (
    id text NOT NULL,
    exception_id text NOT NULL,
    exception_kind text NOT NULL,
    sender_name text NOT NULL,
    amount numeric(12,2) NOT NULL,
    expected_amount numeric(12,2),
    date_label text NOT NULL,
    sender_email text,
    sender_phone_last4 text,
    service_name text,
    milestone text,
    invoice_id text,
    summary text NOT NULL,
    alias_name text,
    source_message_id text,
    source_provider text,
    transaction_reference text,
    memo text,
    matched_signals text[] DEFAULT '{}'::text[] NOT NULL,
    score integer DEFAULT 0 NOT NULL,
    resolution_action text NOT NULL,
    resolution_message text,
    resolved_by_username text NOT NULL,
    resolved_customer_id text,
    resolved_payment_id text,
    original_exception_created_at timestamp with time zone,
    resolved_at timestamp with time zone DEFAULT now() NOT NULL
);


ALTER TABLE public.exception_resolution_history OWNER TO setu;

--
-- Name: exceptions; Type: TABLE; Schema: public; Owner: setu
--

CREATE TABLE public.exceptions (
    id text NOT NULL,
    kind text NOT NULL,
    sender_name text NOT NULL,
    amount numeric(12,2) NOT NULL,
    expected_amount numeric(12,2),
    date_label text NOT NULL,
    sender_email text,
    sender_phone_last4 text,
    service_name text,
    milestone text,
    invoice_id text,
    summary text NOT NULL,
    alias_name text,
    source_message_id text,
    status text DEFAULT 'open'::text NOT NULL,
    resolution_action text,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    resolved_at timestamp with time zone,
    archived_at timestamp with time zone,
    archived_by_username text,
    deleted_at timestamp with time zone,
    deleted_by_username text,
    delete_reason text,
    CONSTRAINT exceptions_kind_check CHECK ((kind = ANY (ARRAY['mismatch'::text, 'ambiguous'::text, 'unmatched'::text, 'duplicate'::text]))),
    CONSTRAINT exceptions_status_check CHECK ((status = ANY (ARRAY['open'::text, 'resolved'::text, 'archived'::text, 'deleted'::text])))
);


ALTER TABLE public.exceptions OWNER TO setu;

--
-- Name: feedback_submissions; Type: TABLE; Schema: public; Owner: setu
--

CREATE TABLE public.feedback_submissions (
    id text NOT NULL,
    customer_id text,
    submitted_name text NOT NULL,
    submitted_email text NOT NULL,
    submitted_phone text,
    normalized_email text NOT NULL,
    phone_digits text,
    category text DEFAULT 'general'::text NOT NULL,
    rating integer,
    message text NOT NULL,
    attachments jsonb DEFAULT '[]'::jsonb NOT NULL,
    source text DEFAULT 'public_form'::text NOT NULL,
    status text DEFAULT 'new'::text NOT NULL,
    submitted_at timestamp with time zone DEFAULT now() NOT NULL,
    reviewed_at timestamp with time zone,
    reviewed_by_username text,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL,
    CONSTRAINT feedback_submissions_rating_check CHECK (((rating IS NULL) OR ((rating >= 1) AND (rating <= 5)))),
    CONSTRAINT feedback_submissions_status_check CHECK ((status = ANY (ARRAY['new'::text, 'reviewed'::text, 'archived'::text])))
);


ALTER TABLE public.feedback_submissions OWNER TO setu;

--
-- Name: former_employees; Type: VIEW; Schema: public; Owner: setu
--

CREATE VIEW public.former_employees AS
 SELECT id,
    employee_code,
    first_name,
    middle_name,
    last_name,
    preferred_name,
    personal_email,
    normalized_personal_email,
    official_email,
    normalized_official_email,
    personal_mobile,
    personal_mobile_digits,
    official_mobile,
    official_mobile_digits,
    title,
    department,
    region,
    manager_name,
    status,
    date_of_joining,
    date_of_exit,
    promotion_history,
    hr_comments,
    one_time_joining_bonus,
    annual_bonus,
    monthly_salary,
    currency,
    critical_info,
    created_at,
    updated_at
   FROM public.employees
  WHERE (status = ANY (ARRAY['terminated'::text, 'left_company'::text]));


ALTER VIEW public.former_employees OWNER TO setu;

--
-- Name: ingestion_items; Type: TABLE; Schema: public; Owner: setu
--

CREATE TABLE public.ingestion_items (
    id text NOT NULL,
    run_id text NOT NULL,
    source_id text,
    page_url text NOT NULL,
    content_hash text DEFAULT ''::text NOT NULL,
    change_status text DEFAULT 'unknown'::text NOT NULL,
    extraction_status text DEFAULT 'pending'::text NOT NULL,
    confidence numeric(5,2),
    event_id text,
    summary text DEFAULT ''::text NOT NULL,
    error text DEFAULT ''::text NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL
);


ALTER TABLE public.ingestion_items OWNER TO setu;

--
-- Name: ingestion_runs; Type: TABLE; Schema: public; Owner: setu
--

CREATE TABLE public.ingestion_runs (
    id text NOT NULL,
    status text DEFAULT 'running'::text NOT NULL,
    mode text DEFAULT 'manual'::text NOT NULL,
    started_at timestamp with time zone DEFAULT now() NOT NULL,
    finished_at timestamp with time zone,
    pages_checked integer DEFAULT 0 NOT NULL,
    pages_changed integer DEFAULT 0 NOT NULL,
    events_upserted integer DEFAULT 0 NOT NULL,
    expired_purged integer DEFAULT 0 NOT NULL,
    low_confidence_count integer DEFAULT 0 NOT NULL,
    notes text DEFAULT ''::text NOT NULL,
    error text DEFAULT ''::text NOT NULL
);


ALTER TABLE public.ingestion_runs OWNER TO setu;

--
-- Name: integration_states; Type: TABLE; Schema: public; Owner: setu
--

CREATE TABLE public.integration_states (
    integration_key text NOT NULL,
    state_json jsonb DEFAULT '{}'::jsonb NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL
);


ALTER TABLE public.integration_states OWNER TO setu;

--
-- Name: integration_sync_log; Type: TABLE; Schema: public; Owner: setu
--

CREATE TABLE public.integration_sync_log (
    id bigint NOT NULL,
    source text NOT NULL,
    matched integer DEFAULT 0 NOT NULL,
    received integer DEFAULT 0 NOT NULL,
    error text DEFAULT ''::text NOT NULL,
    ran_at timestamp with time zone DEFAULT now() NOT NULL
);


ALTER TABLE public.integration_sync_log OWNER TO setu;

--
-- Name: integration_sync_log_id_seq; Type: SEQUENCE; Schema: public; Owner: setu
--

CREATE SEQUENCE public.integration_sync_log_id_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.integration_sync_log_id_seq OWNER TO setu;

--
-- Name: integration_sync_log_id_seq; Type: SEQUENCE OWNED BY; Schema: public; Owner: setu
--

ALTER SEQUENCE public.integration_sync_log_id_seq OWNED BY public.integration_sync_log.id;


--
-- Name: invoice_reward_applications; Type: TABLE; Schema: public; Owner: setu
--

CREATE TABLE public.invoice_reward_applications (
    id text NOT NULL,
    invoice_id text NOT NULL,
    reward_id text NOT NULL,
    customer_id text NOT NULL,
    reward_type text DEFAULT 'referral_bonus'::text NOT NULL,
    amount_applied numeric(12,2) NOT NULL,
    applied_by_username text,
    created_at timestamp with time zone DEFAULT now() NOT NULL
);


ALTER TABLE public.invoice_reward_applications OWNER TO setu;

--
-- Name: media_assignment_code_seq; Type: SEQUENCE; Schema: public; Owner: setu
--

CREATE SEQUENCE public.media_assignment_code_seq
    START WITH 1
    INCREMENT BY 1
    NO MINVALUE
    NO MAXVALUE
    CACHE 1;


ALTER SEQUENCE public.media_assignment_code_seq OWNER TO setu;

--
-- Name: media_assignment_events; Type: TABLE; Schema: public; Owner: setu
--

CREATE TABLE public.media_assignment_events (
    id text NOT NULL,
    assignment_id text NOT NULL,
    actor_type text NOT NULL,
    actor_id text,
    kind text NOT NULL,
    from_status text,
    to_status text,
    note text,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    CONSTRAINT media_assignment_events_actor_type_check CHECK ((actor_type = ANY (ARRAY['discover_admin'::text, 'media'::text, 'system'::text])))
);


ALTER TABLE public.media_assignment_events OWNER TO setu;

--
-- Name: media_assignments; Type: TABLE; Schema: public; Owner: setu
--

CREATE TABLE public.media_assignments (
    id text NOT NULL,
    code text NOT NULL,
    discover_client_id text NOT NULL,
    client_display_name text NOT NULL,
    media_user_id text,
    article_title text NOT NULL,
    eb1a_criterion text,
    brief text,
    assigned_by text NOT NULL,
    assigned_at timestamp with time zone DEFAULT now() NOT NULL,
    due_date date,
    status text DEFAULT 'assigned'::text NOT NULL,
    publisher_name text,
    published_url text,
    published_at timestamp with time zone,
    delivered_at timestamp with time zone,
    closed_reason text,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL,
    CONSTRAINT media_assignments_status_check CHECK ((status = ANY (ARRAY['assigned'::text, 'active'::text, 'submitted'::text, 'published'::text, 'closed'::text, 'incomplete_closed'::text])))
);


ALTER TABLE public.media_assignments OWNER TO setu;

--
-- Name: media_sessions; Type: TABLE; Schema: public; Owner: setu
--

CREATE TABLE public.media_sessions (
    id text NOT NULL,
    media_user_id text NOT NULL,
    expires_at timestamp with time zone NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL
);


ALTER TABLE public.media_sessions OWNER TO setu;

--
-- Name: media_users; Type: TABLE; Schema: public; Owner: setu
--

CREATE TABLE public.media_users (
    id text NOT NULL,
    email text NOT NULL,
    password_hash text NOT NULL,
    display_name text NOT NULL,
    role text DEFAULT 'media'::text NOT NULL,
    active boolean DEFAULT true NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    CONSTRAINT media_users_role_check CHECK ((role = 'media'::text))
);


ALTER TABLE public.media_users OWNER TO setu;

--
-- Name: media_work_log; Type: TABLE; Schema: public; Owner: setu
--

CREATE TABLE public.media_work_log (
    id text NOT NULL,
    assignment_id text NOT NULL,
    media_user_id text NOT NULL,
    entry_type text NOT NULL,
    title text,
    body text,
    draft_url text,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    CONSTRAINT media_work_log_entry_type_check CHECK ((entry_type = ANY (ARRAY['note'::text, 'draft'::text, 'submission'::text])))
);


ALTER TABLE public.media_work_log OWNER TO setu;

--
-- Name: other_expenses; Type: TABLE; Schema: public; Owner: setu
--

CREATE TABLE public.other_expenses (
    id text NOT NULL,
    expense_code text NOT NULL,
    expense_direction text DEFAULT 'paid'::text NOT NULL,
    category text NOT NULL,
    vendor_or_source text NOT NULL,
    amount numeric(12,2) NOT NULL,
    currency text DEFAULT 'USD'::text NOT NULL,
    expense_date date NOT NULL,
    status text DEFAULT 'paid'::text NOT NULL,
    region text,
    department text,
    payment_method text,
    memo text,
    receipt_reference text,
    recorded_by_username text,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL,
    CONSTRAINT other_expenses_amount_check CHECK ((amount >= (0)::numeric)),
    CONSTRAINT other_expenses_expense_direction_check CHECK ((expense_direction = ANY (ARRAY['paid'::text, 'received'::text]))),
    CONSTRAINT other_expenses_status_check CHECK ((status = ANY (ARRAY['planned'::text, 'submitted'::text, 'approved'::text, 'paid'::text, 'received'::text, 'cancelled'::text])))
);


ALTER TABLE public.other_expenses OWNER TO setu;

--
-- Name: payments; Type: TABLE; Schema: public; Owner: setu
--

CREATE TABLE public.payments (
    id text NOT NULL,
    customer_id text,
    invoice_id text,
    customer_name text,
    sender_name_raw text,
    sender_email text,
    sender_phone_last4 text,
    amount_received numeric(12,2) NOT NULL,
    matched_signals text[] DEFAULT '{}'::text[] NOT NULL,
    score integer DEFAULT 0 NOT NULL,
    source_message_id text,
    subject text,
    date_label text,
    raw_text text,
    received_at timestamp with time zone,
    review_status text NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL,
    source_provider text DEFAULT 'gmail'::text NOT NULL,
    source_thread_id text,
    message_from_email text,
    message_to_email text,
    message_date_header text,
    transaction_date date,
    transaction_reference text,
    memo text,
    parsed_payload jsonb DEFAULT '{}'::jsonb NOT NULL,
    match_status text DEFAULT 'pending_review'::text NOT NULL,
    match_summary text,
    review_notes text,
    applied_at timestamp with time zone,
    receipt_sent_to_email text,
    receipt_sent_at timestamp with time zone,
    duplicate_of_payment_id text,
    duplicate_override_accepted_at timestamp with time zone,
    duplicate_override_accepted_by text,
    CONSTRAINT payments_match_status_check CHECK ((match_status = ANY (ARRAY['pending_review'::text, 'matched'::text, 'ambiguous'::text, 'mismatch'::text, 'unmatched'::text, 'applied'::text]))),
    CONSTRAINT payments_review_status_check CHECK ((review_status = ANY (ARRAY['pending'::text, 'confirmed'::text, 'exception'::text, 'history'::text])))
);


ALTER TABLE public.payments OWNER TO setu;

--
-- Name: processed_messages; Type: TABLE; Schema: public; Owner: setu
--

CREATE TABLE public.processed_messages (
    message_id text NOT NULL,
    processed_at timestamp with time zone DEFAULT now() NOT NULL
);


ALTER TABLE public.processed_messages OWNER TO setu;

--
-- Name: recommendations; Type: TABLE; Schema: public; Owner: setu
--

CREATE TABLE public.recommendations (
    id text NOT NULL,
    client_id text NOT NULL,
    event_id text NOT NULL,
    score numeric(5,2) NOT NULL,
    criterion_gap_score numeric(5,2) NOT NULL,
    credibility_score numeric(5,2) NOT NULL,
    keyword_score numeric(5,2) NOT NULL,
    actionability_score numeric(5,2) NOT NULL,
    location_score numeric(5,2) NOT NULL,
    explanation jsonb DEFAULT '{}'::jsonb NOT NULL,
    status text DEFAULT 'queued'::text NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL
);


ALTER TABLE public.recommendations OWNER TO setu;

--
-- Name: referral_events; Type: TABLE; Schema: public; Owner: setu
--

CREATE TABLE public.referral_events (
    id text NOT NULL,
    referral_id text,
    referral_code text,
    event_type text NOT NULL,
    from_status text,
    to_status text,
    actor_username text,
    actor_kind text DEFAULT 'admin'::text NOT NULL,
    detail text,
    payload jsonb DEFAULT '{}'::jsonb NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    CONSTRAINT referral_events_actor_kind_check CHECK ((actor_kind = ANY (ARRAY['admin'::text, 'system'::text, 'public_referrer'::text]))),
    CONSTRAINT referral_events_event_type_check CHECK ((event_type = ANY (ARRAY['referral_submitted'::text, 'intake_approved'::text, 'intake_rejected'::text, 'qualification_updated'::text, 'reward_accrued'::text, 'reward_applied'::text, 'payout_scheduled'::text, 'payout_paid'::text, 'abuse_flagged'::text])))
);


ALTER TABLE public.referral_events OWNER TO setu;

--
-- Name: referral_intake; Type: TABLE; Schema: public; Owner: setu
--

CREATE TABLE public.referral_intake (
    id text NOT NULL,
    ref_code text NOT NULL,
    referrer_resolution text NOT NULL,
    referrer_kind text NOT NULL,
    referrer_party_type text,
    referrer_party_id text,
    referrer_name text,
    referrer_contact_method text NOT NULL,
    referrer_email text,
    referrer_phone text,
    referrer_employee_id text,
    consent_identity_at timestamp with time zone,
    client_name text NOT NULL,
    client_email_norm text,
    client_phone_norm text,
    client_email_raw text,
    client_phone_raw text,
    relationship text,
    reward_type text DEFAULT 'tbd'::text NOT NULL,
    reward_estimate numeric(12,2),
    reward_snapshot jsonb DEFAULT '{}'::jsonb NOT NULL,
    duplicate_of_intake_id text,
    duplicate_reason text,
    agreement_terms_at timestamp with time zone NOT NULL,
    status text DEFAULT 'pending_review'::text NOT NULL,
    source text DEFAULT 'portal'::text,
    ip_hash text,
    user_agent_hash text,
    reviewed_by_username text,
    reviewed_at timestamp with time zone,
    review_notes text,
    resolved_referrer_party_type text,
    resolved_referrer_party_id text,
    created_referral_id text,
    created_payout_id text,
    created_reward_id text,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL,
    CONSTRAINT referral_intake_client_contact_present CHECK (((client_email_norm IS NOT NULL) OR (client_phone_norm IS NOT NULL))),
    CONSTRAINT referral_intake_referrer_contact_method_check CHECK ((referrer_contact_method = ANY (ARRAY['email'::text, 'phone'::text, 'employee_id'::text, 'self'::text]))),
    CONSTRAINT referral_intake_referrer_kind_check CHECK ((referrer_kind = ANY (ARRAY['customer'::text, 'employee'::text, 'unverified'::text]))),
    CONSTRAINT referral_intake_referrer_resolution_check CHECK ((referrer_resolution = ANY (ARRAY['auto'::text, 'self_declared'::text]))),
    CONSTRAINT referral_intake_reward_type_check CHECK ((reward_type = ANY (ARRAY['invoice_discount'::text, 'cash_bonus'::text, 'tbd'::text]))),
    CONSTRAINT referral_intake_status_check CHECK ((status = ANY (ARRAY['pending_identity'::text, 'pending_review'::text, 'verified'::text, 'qualified'::text, 'rewarded'::text, 'rejected'::text, 'duplicate'::text])))
);


ALTER TABLE public.referral_intake OWNER TO setu;

--
-- Name: referral_intake_events; Type: TABLE; Schema: public; Owner: setu
--

CREATE TABLE public.referral_intake_events (
    id text NOT NULL,
    intake_id text NOT NULL,
    ref_code text,
    event_type text NOT NULL,
    from_status text,
    to_status text,
    actor_username text,
    actor_kind text DEFAULT 'system'::text NOT NULL,
    detail text,
    payload jsonb DEFAULT '{}'::jsonb NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL
);


ALTER TABLE public.referral_intake_events OWNER TO setu;

--
-- Name: referral_intake_services; Type: TABLE; Schema: public; Owner: setu
--

CREATE TABLE public.referral_intake_services (
    id text NOT NULL,
    intake_id text NOT NULL,
    service_key text NOT NULL,
    service_label text NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL
);


ALTER TABLE public.referral_intake_services OWNER TO setu;

--
-- Name: referral_parties; Type: TABLE; Schema: public; Owner: setu
--

CREATE TABLE public.referral_parties (
    id text NOT NULL,
    party_type text NOT NULL,
    display_name text NOT NULL,
    email text,
    phone_digits text,
    customer_id text,
    referral_code text,
    payout_method text DEFAULT 'invoice_discount'::text NOT NULL,
    payout_handle text,
    tax_status text DEFAULT 'not_required'::text NOT NULL,
    status text DEFAULT 'active'::text NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL,
    CONSTRAINT referral_parties_party_type_check CHECK ((party_type = ANY (ARRAY['client'::text, 'employee'::text, 'sales_partner'::text, 'external_partner'::text]))),
    CONSTRAINT referral_parties_payout_method_check CHECK ((payout_method = ANY (ARRAY['invoice_discount'::text, 'payroll'::text, 'vendor_payment'::text, 'manual'::text]))),
    CONSTRAINT referral_parties_status_check CHECK ((status = ANY (ARRAY['active'::text, 'inactive'::text]))),
    CONSTRAINT referral_parties_tax_status_check CHECK ((tax_status = ANY (ARRAY['not_required'::text, 'needed'::text, 'collected'::text])))
);


ALTER TABLE public.referral_parties OWNER TO setu;

--
-- Name: referral_payouts; Type: TABLE; Schema: public; Owner: setu
--

CREATE TABLE public.referral_payouts (
    id text NOT NULL,
    party_id text NOT NULL,
    referral_id text,
    reward_ledger_id text,
    amount numeric(12,2) NOT NULL,
    payout_method text NOT NULL,
    payout_status text DEFAULT 'scheduled'::text NOT NULL,
    scheduled_at timestamp with time zone,
    paid_at timestamp with time zone,
    notes text,
    created_by text,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL,
    CONSTRAINT referral_payouts_amount_check CHECK ((amount >= (0)::numeric)),
    CONSTRAINT referral_payouts_payout_method_check CHECK ((payout_method = ANY (ARRAY['payroll'::text, 'vendor_payment'::text, 'manual'::text]))),
    CONSTRAINT referral_payouts_payout_status_check CHECK ((payout_status = ANY (ARRAY['scheduled'::text, 'paid'::text, 'cancelled'::text])))
);


ALTER TABLE public.referral_payouts OWNER TO setu;

--
-- Name: referral_submissions; Type: TABLE; Schema: public; Owner: setu
--

CREATE TABLE public.referral_submissions (
    id text NOT NULL,
    referrer_customer_id text NOT NULL,
    matched_customer_id text,
    converted_customer_id text,
    converted_referral_id text,
    source text DEFAULT 'public_form'::text NOT NULL,
    status text DEFAULT 'submitted'::text NOT NULL,
    referrer_email text NOT NULL,
    referred_full_name text NOT NULL,
    referred_email text NOT NULL,
    referred_normalized_email text NOT NULL,
    referred_phone text,
    referred_phone_digits text,
    relationship_label text,
    notes text,
    submitted_at timestamp with time zone DEFAULT now() NOT NULL,
    converted_at timestamp with time zone,
    dismissed_at timestamp with time zone,
    reviewed_by_username text,
    review_notes text,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL,
    referrer_party_id text,
    CONSTRAINT referral_submissions_status_check CHECK ((status = ANY (ARRAY['submitted'::text, 'converted'::text, 'dismissed'::text])))
);


ALTER TABLE public.referral_submissions OWNER TO setu;

--
-- Name: review_items; Type: TABLE; Schema: public; Owner: setu
--

CREATE TABLE public.review_items (
    id text NOT NULL,
    run_id text,
    event_id text,
    source_id text,
    page_url text DEFAULT ''::text NOT NULL,
    title text NOT NULL,
    reason text DEFAULT ''::text NOT NULL,
    confidence numeric(5,2),
    status text DEFAULT 'open'::text NOT NULL,
    payload jsonb DEFAULT '{}'::jsonb NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL
);


ALTER TABLE public.review_items OWNER TO setu;

--
-- Name: schema_migrations; Type: TABLE; Schema: public; Owner: setu
--

CREATE TABLE public.schema_migrations (
    version text NOT NULL,
    applied_at timestamp with time zone DEFAULT now() NOT NULL
);


ALTER TABLE public.schema_migrations OWNER TO setu;

--
-- Name: sessions; Type: TABLE; Schema: public; Owner: setu
--

CREATE TABLE public.sessions (
    id text NOT NULL,
    user_id text NOT NULL,
    expires_at timestamp with time zone NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL
);


ALTER TABLE public.sessions OWNER TO setu;

--
-- Name: source_pages; Type: TABLE; Schema: public; Owner: setu
--

CREATE TABLE public.source_pages (
    id text NOT NULL,
    source_id text NOT NULL,
    url text NOT NULL,
    label text DEFAULT ''::text NOT NULL,
    status text DEFAULT 'active'::text NOT NULL,
    discovered_by text DEFAULT 'manual'::text NOT NULL,
    last_content_hash text,
    last_fetched_at timestamp with time zone,
    last_changed_at timestamp with time zone,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL
);


ALTER TABLE public.source_pages OWNER TO setu;

--
-- Name: sources; Type: TABLE; Schema: public; Owner: setu
--

CREATE TABLE public.sources (
    id text NOT NULL,
    name text NOT NULL,
    organization text DEFAULT ''::text NOT NULL,
    source_category text DEFAULT ''::text NOT NULL,
    criteria_tags text[] DEFAULT '{}'::text[] NOT NULL,
    typical_fee text DEFAULT ''::text NOT NULL,
    registry_rank integer,
    canonical_domain text NOT NULL,
    seed_url text DEFAULT ''::text NOT NULL,
    credibility_tier integer NOT NULL,
    status text DEFAULT 'active'::text NOT NULL,
    refresh_enabled boolean DEFAULT true NOT NULL,
    notes text DEFAULT ''::text NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL,
    CONSTRAINT sources_credibility_tier_check CHECK (((credibility_tier >= 1) AND (credibility_tier <= 3)))
);


ALTER TABLE public.sources OWNER TO setu;

--
-- Name: system_settings; Type: TABLE; Schema: public; Owner: setu
--

CREATE TABLE public.system_settings (
    setting_key text NOT NULL,
    setting_json jsonb DEFAULT '{}'::jsonb NOT NULL,
    updated_at timestamp with time zone DEFAULT now() NOT NULL
);


ALTER TABLE public.system_settings OWNER TO setu;

--
-- Name: users; Type: TABLE; Schema: public; Owner: setu
--

CREATE TABLE public.users (
    id text NOT NULL,
    name text NOT NULL,
    email text NOT NULL,
    password_hash text NOT NULL,
    role text DEFAULT 'team'::text NOT NULL,
    created_at timestamp with time zone DEFAULT now() NOT NULL
);


ALTER TABLE public.users OWNER TO setu;

--
-- Name: integration_sync_log id; Type: DEFAULT; Schema: public; Owner: setu
--

ALTER TABLE ONLY public.integration_sync_log ALTER COLUMN id SET DEFAULT nextval('public.integration_sync_log_id_seq'::regclass);


--
-- Data for Name: activity_events; Type: TABLE DATA; Schema: public; Owner: setu
--

COPY public.activity_events (id, label, created_at, actor_username) FROM stdin;
cbe1cb7b-04b5-461d-97c0-585818ac6660	Client onboarded: Sandeep K Singh	2026-05-29 17:57:01.277487+00	\N
ecaa29ee-4ad9-430c-a3a1-f55f09a9d5fa	Client onboarded: Karthik Pamaraju	2026-05-29 17:57:01.341806+00	\N
fb53ee01-cd83-4db8-b1b7-8912da1e8e51	TEMP REVIEW MATCH resolved: matched_customer	2026-05-29 19:05:51.442359+00	\N
be397f21-6d83-4cec-80eb-6f266ad90c5a	Transaction applied for Karthik Pamaraju	2026-05-29 19:29:11.580153+00	\N
5f863d46-5a10-40a6-875b-f1e8dfb404e8	Transaction applied for Karthik Pamaraju	2026-05-29 19:54:10.116668+00	\N
b9f84b6c-5f84-4c48-b629-3c990d4a406b	Receipt emailed to Karthik Pamaraju	2026-05-29 20:08:33.463147+00	\N
71eaef9a-99a3-4bcf-a2da-6b7ae6da29e0	Transaction applied for Karthik Pamaraju	2026-05-29 20:54:48.150652+00	\N
5b457168-a738-4447-9d0e-405ec43d1020	Receipt emailed to Karthik Pamaraju	2026-05-29 20:54:53.448998+00	\N
4ffcc25a-ec4a-41de-a5b9-c2fd0f38be10	KARTHIK P resolved: matched_customer	2026-05-29 22:51:02.768179+00	\N
6e7129e1-e2db-440b-9eaa-e8bfd500385c	KARTHIK P resolved: matched_customer	2026-05-29 23:04:05.382697+00	admin
ce2a5349-6a3f-49c9-a9ab-1c6c58ac5200	Transaction applied for Karthik Pamaraju	2026-05-29 23:04:05.415649+00	\N
61fb11ed-eee0-4958-b3ff-fe22797fb95c	Client onboarded: Maya Chen	2026-05-31 12:05:57.923234+00	\N
09e5b4ad-3f8c-4d31-9bea-39525271a4be	1 contract uploaded for Maya Chen	2026-05-31 12:05:57.923234+00	admin
b04c07a7-5135-4d98-8864-6e5f715948dc	3 draft invoices generated from contract for Maya Chen	2026-05-31 12:05:57.923234+00	admin
e9d6d644-9ccb-4ccd-8ce0-932a54a1bf0c	Client onboarded: Nina Rao	2026-05-31 12:18:33.283114+00	\N
05f50a47-ed95-45d0-9f21-893bd0bdd256	3 draft invoices generated from contract for Nina Rao	2026-05-31 12:18:33.283114+00	admin
b5e6867c-3e3c-4b40-8a30-dfcad784dd36	Client onboarded: Arjun Das	2026-05-31 12:21:04.533809+00	\N
5901eb45-0a5d-4c0c-be06-887a2e4e25c1	1 contract uploaded for Arjun Das	2026-05-31 12:21:04.533809+00	admin
97e8ca3e-e1d1-4ab8-84a6-22156014ca68	3 draft invoices generated from contract for Arjun Das	2026-05-31 12:21:04.533809+00	admin
b4d63377-1831-491c-940a-e356787891c4	Client onboarded: Contract Template QA	2026-05-31 13:20:28.865495+00	\N
aff9d63e-265a-4d45-9c05-77e174c83d5f	3 contracts uploaded for Contract Template QA	2026-05-31 13:20:28.865495+00	admin
544eb80e-5235-47e1-ae49-4aae3bca3ac6	5 draft invoices generated from contract for Contract Template QA	2026-05-31 13:20:28.865495+00	admin
c667c4cb-1175-44d8-ad03-5d587b82064c	Referral bonus $500.00 applied to invoice 911555	2026-05-31 18:50:55.297388+00	admin
9354466d-e738-4640-93f5-16ae538bbc10	Referral bonus $500.00 applied to invoice 984735	2026-05-31 18:51:47.759461+00	admin
02e25bac-ae5b-490b-9ebc-b07ea032cd48	Referral submitted by Rohan Sharma for Referral QA qa1780260373577	2026-05-31 20:46:13.668619+00	public-form
bf36f5f2-842a-4d75-a46b-6c43bfba209a	Client onboarded: Referral QA qa1780260373577	2026-05-31 20:46:13.722019+00	\N
2f7c0749-564d-4f22-b4b1-14ecd55f9ad2	Referral submission converted for Referral QA qa1780260373577	2026-05-31 20:46:13.722019+00	admin
24c3b666-ea88-4451-8bc1-81401d66661f	Gmail auto-sync settings updated	2026-06-01 12:30:53.185053+00	admin
0c81eff7-18b1-4bd2-a6cc-aab23ec8a488	Gmail auto-sync settings updated	2026-06-01 12:30:53.233491+00	admin
22628275-ac03-4f52-9d0c-fa1cc0131d18	Gmail auto-sync settings updated	2026-06-01 12:40:08.878519+00	admin
1f9d2a62-d71f-415d-b10f-ff96a54e6182	Feedback submitted by Test User	2026-06-01 21:31:54.128448+00	public-form
e9029798-60b4-42e9-ad2c-bd802e451ba0	Feedback submitted by Test User	2026-06-01 21:33:13.441683+00	public-form
4801437d-3225-4255-829b-9171e20532df	Feedback submitted by Attachment Smoke Test	2026-06-01 21:34:43.1782+00	public-form
0e625ba6-64f2-4eaf-9388-4021659270f5	Receipt emailed to Karthik Pamaraju	2026-06-07 04:30:42.408378+00	\N
aae51505-f35e-4430-abf0-4a297a87b4f7	Receipt emailed to Karthik Pamaraju	2026-06-07 04:30:54.834097+00	\N
4e639827-5415-47eb-8a08-795182c48d23	Smoke Test Sender rejected and archived	2026-06-07 04:54:52.931846+00	admin
6ed3432a-dc2e-4ded-a949-6b40cbf6d3b4	Smoke Test Sender archived exception deleted	2026-06-07 04:54:52.955873+00	admin
0da15748-079c-4a49-9d43-1f0416629b95	Smoke Test Sender rejected and archived	2026-06-07 04:56:03.270877+00	admin
b0aed8b5-363e-4f73-8682-e0e7a0fb99e4	Smoke Test Sender archived exception deleted	2026-06-07 04:56:03.31998+00	admin
887c1159-ec62-4c8f-b6d3-4ba86eb9d5c8	Gmail auto-sync settings updated	2026-06-07 04:58:01.694697+00	admin
cbb083c9-9373-4d50-ae4d-8c81c965f19f	Archived UI Smoke Sender archived exception deleted	2026-06-07 05:00:17.537973+00	admin
531ca743-866a-4551-8dd4-436078e05665	Referral intake REF-2026-000001 submitted for Fabricated Referral 1780818001172	2026-06-07 07:40:01.234711+00	public-form
f16541da-9519-4bdf-903c-24be5ba23ad7	Referral intake REF-2026-000001 approved	2026-06-07 07:40:23.70282+00	admin
71f11cd3-dbc3-440a-a449-74822b3cb96c	Referral intake REF-2026-000001 marked qualified	2026-06-07 07:40:23.724324+00	admin
4d3c9f86-8e8f-497a-bff8-ce374815b761	Duplicate referral intake blocked for Duplicate Referral	2026-06-07 07:40:49.017359+00	public-form
5ee74c80-5ce4-4986-8c0e-b80894d7558e	Employee onboarded: Priya Tester3092 (EMP-2026-000005)	2026-06-07 07:42:03.121237+00	admin
2b15c3e2-9f2b-4a39-84ea-57ee5650ad35	Employee payment recorded: $3,200.75	2026-06-07 07:42:03.155525+00	admin
8c9f05da-49a2-4179-b9c8-a8a27b826add	Other expense recorded: EXP-2026-000004	2026-06-07 07:42:32.625255+00	admin
559000ff-8093-44ba-b294-8bc22264c456	Referral intake REF-2026-000003 submitted for Browser Referral 1780818402321	2026-06-07 07:46:52.69498+00	public-form
8ac832d5-6608-486b-80fa-2092b3ca3de9	Employee onboarded: Nisha QA386316 (EMP-2026-000006)	2026-06-07 12:29:46.42384+00	admin
bcf12e00-1524-441f-ac96-24a48b45441e	Employee onboarded: Nisha QA565418 (EMP-2026-000007)	2026-06-07 12:32:45.461192+00	admin
df0d6100-a452-4d79-b2b2-a5e71281673a	Employee payment recorded: $125,000.50	2026-06-07 12:32:45.576629+00	admin
e0b39d32-0c49-466c-8811-80fc677f9c63	Employee payslip generated: 2026-06	2026-06-07 12:32:45.660605+00	admin
ff050b17-c869-4ed4-a9f5-0e168f92dcd1	Employee payslip generated: 2026-06	2026-06-07 15:04:44.157735+00	admin
a6c96a5c-2fcb-4e70-9c08-5ee1e5030d8e	Signed offer letter uploaded for Nisha QA565418 (EMP-2026-000007)	2026-06-07 15:26:24.772537+00	codex-qa
406fd15d-6435-4cae-8bd0-6ae1dd39270d	Signed offer letter uploaded for Nisha QA565418 (EMP-2026-000007)	2026-06-07 15:27:33.812455+00	codex-qa
f391aaf7-0c4c-4d44-be6a-5092127c3ee5	Employee payslip generated: 2026-06	2026-06-07 15:27:33.906219+00	codex-qa
54c59094-00b2-4179-b397-5cb6e8aa67a9	Signed offer letter uploaded for Nisha QA565418 (EMP-2026-000007)	2026-06-07 15:29:18.991135+00	codex-qa
778cc28e-79b9-4ea7-b8cd-0f8e51a63717	Employee payslip generated: 2026-06	2026-06-07 15:29:19.033463+00	codex-qa
a941c815-8d39-4a3a-a767-f4423cad1cd9	Signed offer letter uploaded for Nisha QA565418 (EMP-2026-000007)	2026-06-07 15:29:44.0605+00	codex-qa
a1aa941b-e838-4a59-a9a6-9fbf3cedd0b7	Employee payslip generated: 2026-06	2026-06-07 15:29:44.133686+00	codex-qa
ec0f7aa7-5696-4c39-b8fe-f375b614208d	Employee payslip generated: 2026-06	2026-06-07 15:45:26.618676+00	admin
\.


--
-- Data for Name: app_sequences; Type: TABLE DATA; Schema: public; Owner: setu
--

COPY public.app_sequences (sequence_name, next_value) FROM stdin;
invoice	105
customer	15
referral	2
other_expense	5
referral_intake	4
employee	8
\.


--
-- Data for Name: applications; Type: TABLE DATA; Schema: public; Owner: setu
--

COPY public.applications (id, client_id, event_id, status, applied_at, notes, created_at, updated_at) FROM stdin;
\.


--
-- Data for Name: auth_audit_events; Type: TABLE DATA; Schema: public; Owner: setu
--

COPY public.auth_audit_events (id, event_type, outcome, username, user_id, actor_username, ip_hash, user_agent_hash, request_method, request_path, metadata, created_at) FROM stdin;
85a9068f-707b-4b57-be36-cfa43e41ad45	login_failed	failure	admin	\N	\N	23191668aa3a4a88eee9851ebaa464e95e80141ce30115275f8e255cacc905a0	f261634d092e6554cd224b8946769e064dbb13bde8cef15452c747d1f5572252	POST	/api/auth/login	{"reason": "invalid_credentials"}	2026-06-06 19:53:35.917715+00
a875b06b-3365-473f-bbcb-3975b1832fd3	login_success	success	admin	\N	admin	23191668aa3a4a88eee9851ebaa464e95e80141ce30115275f8e255cacc905a0	f261634d092e6554cd224b8946769e064dbb13bde8cef15452c747d1f5572252	POST	/api/auth/login	{}	2026-06-06 19:53:35.935293+00
b326de56-2fe1-4643-9c17-5b33fba070ff	logout	success	admin	\N	admin	23191668aa3a4a88eee9851ebaa464e95e80141ce30115275f8e255cacc905a0	f261634d092e6554cd224b8946769e064dbb13bde8cef15452c747d1f5572252	POST	/api/auth/logout	{}	2026-06-06 19:53:35.9424+00
03e7567c-ad70-4669-a598-ec433e37d5f9	integration_api_key_failed	failure	\N	\N	\N	23191668aa3a4a88eee9851ebaa464e95e80141ce30115275f8e255cacc905a0	f261634d092e6554cd224b8946769e064dbb13bde8cef15452c747d1f5572252	GET	/api/integration/engagement-status	{"reason": "missing_or_invalid_key", "integration": "engagement_status"}	2026-06-06 19:53:35.948964+00
25920413-66cd-4049-a2e0-7790e42a55af	integration_api_key_failed	failure	\N	\N	\N	23191668aa3a4a88eee9851ebaa464e95e80141ce30115275f8e255cacc905a0	f261634d092e6554cd224b8946769e064dbb13bde8cef15452c747d1f5572252	GET	/api/integration/engagement-status	{"reason": "missing_or_invalid_key", "integration": "engagement_status"}	2026-06-06 19:53:35.954843+00
8b017911-9712-4cee-8991-776f71e1c836	integration_api_key_success	success	\N	\N	\N	23191668aa3a4a88eee9851ebaa464e95e80141ce30115275f8e255cacc905a0	f261634d092e6554cd224b8946769e064dbb13bde8cef15452c747d1f5572252	GET	/api/integration/engagement-status	{"integration": "engagement_status"}	2026-06-06 19:53:35.960962+00
4e4a556c-4e72-4eaf-bd23-dcdf2c8b5e62	login_success	success	admin	\N	admin	23191668aa3a4a88eee9851ebaa464e95e80141ce30115275f8e255cacc905a0	6ead96317486741eca73e5357cfa7da147d11450f8e9db7cec35f74427f882de	POST	/api/auth/login	{}	2026-06-06 19:53:55.005187+00
e6f3ba4c-4e51-47bb-bf2d-7ef59bcb4289	login_success	success	admin	\N	admin	23191668aa3a4a88eee9851ebaa464e95e80141ce30115275f8e255cacc905a0	6ead96317486741eca73e5357cfa7da147d11450f8e9db7cec35f74427f882de	POST	/api/auth/login	{}	2026-06-06 19:58:39.639604+00
a1aff251-5012-40b9-aa1f-60bb6afecadb	login_success	success	admin	\N	admin	23191668aa3a4a88eee9851ebaa464e95e80141ce30115275f8e255cacc905a0	6ead96317486741eca73e5357cfa7da147d11450f8e9db7cec35f74427f882de	POST	/api/auth/login	{}	2026-06-06 19:59:59.811305+00
fa939624-0948-4fd6-b9f7-2133bfdb186d	login_success	success	admin	\N	admin	23191668aa3a4a88eee9851ebaa464e95e80141ce30115275f8e255cacc905a0	6ead96317486741eca73e5357cfa7da147d11450f8e9db7cec35f74427f882de	POST	/api/auth/login	{}	2026-06-06 20:00:38.009401+00
90a87b59-6372-4065-92ae-ff68c88b1337	login_success	success	admin	\N	admin	23191668aa3a4a88eee9851ebaa464e95e80141ce30115275f8e255cacc905a0	6ead96317486741eca73e5357cfa7da147d11450f8e9db7cec35f74427f882de	POST	/api/auth/login	{}	2026-06-06 20:01:08.685028+00
dfef0024-5e1a-42ef-a1c2-d6e8a4cd3a32	integration_api_key_failed	failure	\N	\N	\N	23191668aa3a4a88eee9851ebaa464e95e80141ce30115275f8e255cacc905a0	6ead96317486741eca73e5357cfa7da147d11450f8e9db7cec35f74427f882de	GET	/api/integration/engagement-status?email=lohith.deshpande%40gmail.com	{"reason": "missing_or_invalid_key", "integration": "engagement_status"}	2026-06-06 20:01:22.459979+00
65d37ac6-d4f1-45a4-afa7-531856daa546	integration_api_key_failed	failure	\N	\N	\N	23191668aa3a4a88eee9851ebaa464e95e80141ce30115275f8e255cacc905a0	6ead96317486741eca73e5357cfa7da147d11450f8e9db7cec35f74427f882de	GET	/api/integration/engagement-status?email=lohith.deshpande%40gmail.com	{"reason": "missing_or_invalid_key", "integration": "engagement_status"}	2026-06-06 20:01:22.469507+00
718ea56c-56c0-4b0b-bc29-dad334aaee48	integration_api_key_success	success	\N	\N	\N	23191668aa3a4a88eee9851ebaa464e95e80141ce30115275f8e255cacc905a0	6ead96317486741eca73e5357cfa7da147d11450f8e9db7cec35f74427f882de	GET	/api/integration/engagement-status?email=lohith.deshpande%40gmail.com	{"integration": "engagement_status"}	2026-06-06 20:01:22.473074+00
ed11c990-6e5f-429d-b8d6-df45894162fd	login_failed	failure	admin	\N	\N	23191668aa3a4a88eee9851ebaa464e95e80141ce30115275f8e255cacc905a0	af014c6d07cbc2308d4ac07fddb3cf3ebd4612e2f4486d06ba7406f949a9ba59	POST	/api/auth/login	{"reason": "invalid_credentials"}	2026-06-07 04:07:08.490112+00
01b81d17-b845-4e74-a75f-7d7ad9b013eb	login_failed	failure	admin	\N	\N	23191668aa3a4a88eee9851ebaa464e95e80141ce30115275f8e255cacc905a0	af014c6d07cbc2308d4ac07fddb3cf3ebd4612e2f4486d06ba7406f949a9ba59	POST	/api/auth/login	{"reason": "invalid_credentials"}	2026-06-07 04:07:10.710872+00
daaf2a92-c4d8-463c-85e2-c1030c36cb80	login_success	success	admin	\N	admin	23191668aa3a4a88eee9851ebaa464e95e80141ce30115275f8e255cacc905a0	af014c6d07cbc2308d4ac07fddb3cf3ebd4612e2f4486d06ba7406f949a9ba59	POST	/api/auth/login	{}	2026-06-07 04:08:06.706192+00
472b599f-4343-49e3-b230-5c3f80757c67	login_success	success	admin	\N	admin	23191668aa3a4a88eee9851ebaa464e95e80141ce30115275f8e255cacc905a0	6ead96317486741eca73e5357cfa7da147d11450f8e9db7cec35f74427f882de	POST	/api/auth/login	{}	2026-06-07 04:36:40.961538+00
b92ea1b8-676d-4f1c-920a-eca3a070ed39	login_success	success	admin	\N	admin	23191668aa3a4a88eee9851ebaa464e95e80141ce30115275f8e255cacc905a0	6ead96317486741eca73e5357cfa7da147d11450f8e9db7cec35f74427f882de	POST	/api/auth/login	{}	2026-06-07 04:54:52.858064+00
9d04ea5b-2de5-4206-9071-874087501a4d	login_success	success	admin	\N	admin	23191668aa3a4a88eee9851ebaa464e95e80141ce30115275f8e255cacc905a0	6ead96317486741eca73e5357cfa7da147d11450f8e9db7cec35f74427f882de	POST	/api/auth/login	{}	2026-06-07 04:56:03.148935+00
e2276786-2073-4a31-b36f-c98652c5cff8	login_success	success	admin	\N	admin	23191668aa3a4a88eee9851ebaa464e95e80141ce30115275f8e255cacc905a0	6ead96317486741eca73e5357cfa7da147d11450f8e9db7cec35f74427f882de	POST	/api/auth/login	{}	2026-06-07 04:56:22.916589+00
e8c815d9-bf6d-4098-8342-e1346f163089	login_success	success	admin	\N	admin	23191668aa3a4a88eee9851ebaa464e95e80141ce30115275f8e255cacc905a0	6ead96317486741eca73e5357cfa7da147d11450f8e9db7cec35f74427f882de	POST	/api/auth/login	{}	2026-06-07 04:57:07.258105+00
85c56a58-b043-4d1d-b093-9f133fd69586	login_success	success	admin	\N	admin	23191668aa3a4a88eee9851ebaa464e95e80141ce30115275f8e255cacc905a0	6ead96317486741eca73e5357cfa7da147d11450f8e9db7cec35f74427f882de	POST	/api/auth/login	{}	2026-06-07 04:58:45.253959+00
5e1f966b-0f1a-49c6-a00d-15d716d15a96	login_success	success	admin	\N	admin	23191668aa3a4a88eee9851ebaa464e95e80141ce30115275f8e255cacc905a0	6ead96317486741eca73e5357cfa7da147d11450f8e9db7cec35f74427f882de	POST	/api/auth/login	{}	2026-06-07 05:00:17.527545+00
acaf9151-02b4-4953-9780-b9242d7bfc04	login_success	success	admin	\N	admin	23191668aa3a4a88eee9851ebaa464e95e80141ce30115275f8e255cacc905a0	6ead96317486741eca73e5357cfa7da147d11450f8e9db7cec35f74427f882de	POST	/api/auth/login	{}	2026-06-07 07:40:23.658796+00
6d01da16-6291-4781-9747-9a93c021857e	login_success	success	admin	\N	admin	23191668aa3a4a88eee9851ebaa464e95e80141ce30115275f8e255cacc905a0	6ead96317486741eca73e5357cfa7da147d11450f8e9db7cec35f74427f882de	POST	/api/auth/login	{}	2026-06-07 07:40:49.033866+00
a961c1a3-d864-4d28-85f8-fcdf3cb87654	login_success	success	admin	\N	admin	23191668aa3a4a88eee9851ebaa464e95e80141ce30115275f8e255cacc905a0	6ead96317486741eca73e5357cfa7da147d11450f8e9db7cec35f74427f882de	POST	/api/auth/login	{}	2026-06-07 07:41:09.638994+00
f0198839-7067-472e-bc98-586493b6c66b	login_success	success	admin	\N	admin	23191668aa3a4a88eee9851ebaa464e95e80141ce30115275f8e255cacc905a0	6ead96317486741eca73e5357cfa7da147d11450f8e9db7cec35f74427f882de	POST	/api/auth/login	{}	2026-06-07 07:42:03.113922+00
bd520730-9c7e-4850-a775-b0752cf22c51	login_success	success	admin	\N	admin	23191668aa3a4a88eee9851ebaa464e95e80141ce30115275f8e255cacc905a0	6ead96317486741eca73e5357cfa7da147d11450f8e9db7cec35f74427f882de	POST	/api/auth/login	{}	2026-06-07 07:42:32.61879+00
fb55ca8a-72ca-48e1-91b1-2d73f3ff20b9	login_failed	failure	admin	\N	\N	23191668aa3a4a88eee9851ebaa464e95e80141ce30115275f8e255cacc905a0	6ead96317486741eca73e5357cfa7da147d11450f8e9db7cec35f74427f882de	POST	/api/auth/login	{"reason": "invalid_credentials"}	2026-06-07 07:54:35.164709+00
20887e22-182e-46f3-a70f-49a104477019	login_failed	failure	admin	\N	\N	23191668aa3a4a88eee9851ebaa464e95e80141ce30115275f8e255cacc905a0	6ead96317486741eca73e5357cfa7da147d11450f8e9db7cec35f74427f882de	POST	/api/auth/login	{"reason": "invalid_credentials"}	2026-06-07 07:55:23.697303+00
f84277a6-c1e3-4480-be1e-234028ee2e4b	login_success	success	admin	\N	admin	23191668aa3a4a88eee9851ebaa464e95e80141ce30115275f8e255cacc905a0	6ead96317486741eca73e5357cfa7da147d11450f8e9db7cec35f74427f882de	POST	/api/auth/login	{}	2026-06-07 07:55:47.034495+00
4a2bd857-2497-48d5-837e-04da803e88c4	login_success	success	admin	\N	admin	23191668aa3a4a88eee9851ebaa464e95e80141ce30115275f8e255cacc905a0	6ead96317486741eca73e5357cfa7da147d11450f8e9db7cec35f74427f882de	POST	/api/auth/login	{}	2026-06-07 07:56:52.786584+00
a4f026fe-0b37-4216-b279-10d85c4e3307	login_success	success	admin	\N	admin	23191668aa3a4a88eee9851ebaa464e95e80141ce30115275f8e255cacc905a0	6ead96317486741eca73e5357cfa7da147d11450f8e9db7cec35f74427f882de	POST	/api/auth/login	{}	2026-06-07 12:29:46.398684+00
a8d66408-2649-4c26-8684-590dbd042e60	login_success	success	admin	\N	admin	23191668aa3a4a88eee9851ebaa464e95e80141ce30115275f8e255cacc905a0	6ead96317486741eca73e5357cfa7da147d11450f8e9db7cec35f74427f882de	POST	/api/auth/login	{}	2026-06-07 12:32:45.447645+00
d9cd4d5d-31bb-4375-a5a9-ba7d2e9c789f	login_success	success	admin	\N	admin	23191668aa3a4a88eee9851ebaa464e95e80141ce30115275f8e255cacc905a0	6ead96317486741eca73e5357cfa7da147d11450f8e9db7cec35f74427f882de	POST	/api/auth/login	{}	2026-06-07 12:37:51.448783+00
d1547331-daae-4073-bcb4-d755d059338c	login_success	success	admin	\N	admin	23191668aa3a4a88eee9851ebaa464e95e80141ce30115275f8e255cacc905a0	6ead96317486741eca73e5357cfa7da147d11450f8e9db7cec35f74427f882de	POST	/api/auth/login	{}	2026-06-07 12:38:59.855321+00
4c9b5c79-e805-4f3a-aae0-01bceeca954c	login_success	success	admin	\N	admin	e6ddf122c2ab25f173be20d6da83da309da4ab66892e894f555bc91f8759c922	2ebb770f378aaba94f8e68926c3c96eed42b586923cde55b7c858a0f21ad282e	POST	/api/auth/login	{}	2026-06-07 21:01:44.949646+00
497662c2-afcc-414a-947b-1d41e2956080	login_success	success	admin	\N	admin	e6ddf122c2ab25f173be20d6da83da309da4ab66892e894f555bc91f8759c922	466c56b35b1ea54eadb1487ffc8969d772a512b6d5d480fca246854219b08b27	POST	/api/auth/login	{}	2026-06-07 21:06:05.14677+00
e008d44a-5fde-41ec-b979-43482a765e2f	login_success	success	admin	\N	admin	e6ddf122c2ab25f173be20d6da83da309da4ab66892e894f555bc91f8759c922	2ebb770f378aaba94f8e68926c3c96eed42b586923cde55b7c858a0f21ad282e	POST	/api/auth/login	{}	2026-06-07 21:09:41.276422+00
bbe21d9b-17e6-4c7f-8ab4-21fc203783b2	login_failed	failure	admin	\N	\N	e6ddf122c2ab25f173be20d6da83da309da4ab66892e894f555bc91f8759c922	632ed1a24fa45265159e78803649768c13195a83162556a5b4211e4630cd9b82	POST	/api/auth/login	{"reason": "invalid_credentials"}	2026-06-08 11:08:24.415491+00
6eea591f-5e17-4faf-8841-bfc1f9569007	login_failed	failure	admin	\N	\N	e6ddf122c2ab25f173be20d6da83da309da4ab66892e894f555bc91f8759c922	632ed1a24fa45265159e78803649768c13195a83162556a5b4211e4630cd9b82	POST	/api/auth/login	{"reason": "invalid_credentials"}	2026-06-08 11:08:43.220762+00
8622c905-32a4-43db-9bd4-3b50f0370493	login_success	success	admin	\N	admin	e6ddf122c2ab25f173be20d6da83da309da4ab66892e894f555bc91f8759c922	632ed1a24fa45265159e78803649768c13195a83162556a5b4211e4630cd9b82	POST	/api/auth/login	{}	2026-06-08 11:12:18.88134+00
efe6e14f-510c-4055-868c-8b1d4b16ee26	login_success	success	admin	\N	admin	e6ddf122c2ab25f173be20d6da83da309da4ab66892e894f555bc91f8759c922	12548663d6c1f6667de30addabae78382602c71dcb7763fe4294bbbc8ef217aa	POST	/api/auth/login	{}	2026-06-08 11:49:07.227032+00
f89bf65f-e030-4005-984d-313e7d2ed561	login_success	success	admin	\N	admin	e6ddf122c2ab25f173be20d6da83da309da4ab66892e894f555bc91f8759c922	12548663d6c1f6667de30addabae78382602c71dcb7763fe4294bbbc8ef217aa	POST	/api/auth/login	{}	2026-06-08 12:40:23.74748+00
d0581d0e-c35f-4718-bc4d-cb0c97b4c608	login_success	success	admin	\N	admin	e6ddf122c2ab25f173be20d6da83da309da4ab66892e894f555bc91f8759c922	12548663d6c1f6667de30addabae78382602c71dcb7763fe4294bbbc8ef217aa	POST	/api/auth/login	{}	2026-06-08 12:40:40.242573+00
3335ad25-d7bb-43a9-9e1d-9072a39525c6	login_success	success	admin	\N	admin	e6ddf122c2ab25f173be20d6da83da309da4ab66892e894f555bc91f8759c922	2ebb770f378aaba94f8e68926c3c96eed42b586923cde55b7c858a0f21ad282e	POST	/api/auth/login	{}	2026-06-08 12:43:54.250855+00
cd0a9dd6-d226-481f-a613-cedf0bc3d953	login_failed	failure	admin	\N	\N	e6ddf122c2ab25f173be20d6da83da309da4ab66892e894f555bc91f8759c922	2ebb770f378aaba94f8e68926c3c96eed42b586923cde55b7c858a0f21ad282e	POST	/api/auth/login	{"reason": "invalid_credentials"}	2026-06-08 12:43:54.261427+00
\.


--
-- Data for Name: business_contracts; Type: TABLE DATA; Schema: public; Owner: setu
--

COPY public.business_contracts (id, owner_category, owner_id, owner_code, owner_name, contract_type, contract_type_label, file_name, mime_type, file_size_bytes, storage_provider, storage_key, summary, notes, contract_date, effective_date, expiration_date, uploaded_by_username, created_at, updated_at) FROM stdin;
\.


--
-- Data for Name: clients; Type: TABLE DATA; Schema: public; Owner: setu
--

COPY public.clients (id, name, email, field, location, target_criteria, covered_criteria, keywords, preferred_categories, engagement_status, engagement_as_of, notes, created_at, updated_at) FROM stdin;
cli_anika	Anika Rao	anika@example.com	Artificial intelligence	United States	{Awards,"Published Material",Judging,"Original Contributions","Leading/Critical Role"}	{"Original Contributions","Leading/Critical Role"}	{"AI safety",research,startup,product}	{"Awards & Nominations","Media & Interview",Judging,Authorship}	unknown	\N	Strong research record; needs external press and judging proof.	2026-06-07 20:58:12.077051+00	2026-06-08 11:47:59.604221+00
cli_marcus	Marcus Lee	marcus@example.com	Cloud infrastructure	Chicago, IL	{"Published Material",Judging,"Original Contributions","Leading/Critical Role"}	{"Published Material"}	{cloud,platform,infrastructure,reliability}	{Speaking,Judging,"Media & Interview",Authorship}	unknown	\N	Needs leadership-facing opportunities that connect platform work to industry impact.	2026-06-07 20:58:12.08064+00	2026-06-08 11:47:59.60473+00
\.


--
-- Data for Name: customer_aliases; Type: TABLE DATA; Schema: public; Owner: setu
--

COPY public.customer_aliases (id, customer_id, alias_name, normalized_name, relation, email, normalized_email, phone_last4, created_at) FROM stdin;
alias-rohan-sharma-1	rohan-sharma	Meena Sharma	meena sharma	spouse	\N	\N	\N	2026-05-29 15:33:18.620986+00
alias-rohan-sharma-2	rohan-sharma	Rohan S	rohan s	zelle identity	rohan.sharma@gmail.com	rohan.sharma@gmail.com	4471	2026-05-29 15:33:18.620986+00
alias-vikram-patel-1	vikram-patel	Vikram P	vikram p	zelle identity	v.patel@email.com	v.patel@email.com	7788	2026-05-29 15:33:18.620986+00
alias-customer-0d6ba0a0-aa6d-48e3-8eca-2552d6fe4f70-eb6ad8c5-0ce4-4a38-aaf7-0e20bb3490fd	customer-0d6ba0a0-aa6d-48e3-8eca-2552d6fe4f70	Sandeep K Singh	sandeep k singh	zelle identity	sandeep.ksingh@example.com	sandeep.ksingh@example.com	0148	2026-05-29 17:57:01.277487+00
alias-customer-792a5a1c-b540-4879-bbbb-bec0da54bbeb-a3f5c02c-d3a4-4a10-b513-ca218c2c8220	customer-792a5a1c-b540-4879-bbbb-bec0da54bbeb	Karthik Pamaraju	karthik pamaraju	zelle identity	karthik.pamaraju@example.com	karthik.pamaraju@example.com	0176	2026-05-29 17:57:01.341806+00
alias-customer-792a5a1c-b540-4879-bbbb-bec0da54bbeb-d29b92c2-8051-458d-bd66-5131ee4f017a	customer-792a5a1c-b540-4879-bbbb-bec0da54bbeb	KARTHIK P	karthik p	zelle identity	\N	\N	\N	2026-05-29 23:04:05.382697+00
alias-customer-400ba8fd-84e6-4118-b4e2-e7544332f72c-2dbbc1dd-7c94-496c-bdf0-04307cff02b8	customer-400ba8fd-84e6-4118-b4e2-e7544332f72c	Maya Chen	maya chen	zelle identity	maya.chen@example.com	maya.chen@example.com	0199	2026-05-31 12:05:57.923234+00
alias-customer-03865fec-d57c-4bff-b930-154eacb1c8b7-b49f74b5-6042-47ad-9c65-8f295e5ebb41	customer-03865fec-d57c-4bff-b930-154eacb1c8b7	Nina Rao	nina rao	zelle identity	nina.rao@example.com	nina.rao@example.com	0108	2026-05-31 12:18:33.283114+00
alias-customer-1e7067a6-75ec-42c2-8720-038f788c7912-1aa54cd0-79fb-49e0-aa1a-a2e982860604	customer-1e7067a6-75ec-42c2-8720-038f788c7912	Arjun Das	arjun das	zelle identity	arjun.das@example.com	arjun.das@example.com	0144	2026-05-31 12:21:04.533809+00
\.


--
-- Data for Name: customer_contracts; Type: TABLE DATA; Schema: public; Owner: setu
--

COPY public.customer_contracts (id, customer_id, file_name, mime_type, file_size_bytes, storage_provider, storage_key, extracted_text_preview, contract_date, service_start_date, total_fee, installment_count, parsed_fields, critical_fields, uploaded_by_username, created_at, updated_at) FROM stdin;
contract-4313c8e0-56ee-429e-8da1-d88051e39e1a	customer-400ba8fd-84e6-4118-b4e2-e7544332f72c	contract-sample.pdf	application/pdf	1376	local	100010/2026/05/31/2026-05-31T12-05-57-858Z-contract-sample.pdf	Contract Date: May 31, 2026 Client Name: Maya Chen Primary Email: maya.chen@example.com Phone: (312) 555-0199 Service Start Date: June 15, 2026 Services: Authorship of scholarly articles, Original contributions of major significance, Media package Total Fee: $3,600.00 Installment 1 - Authorship kickoff - $1,200.00 due June 15, 2026 Installment 2 - Contributions package - $1,400.00 due July 15, 2026 Installment 3 - Me...	2026-05-31	2026-06-15	3600.00	3	{"services": [{"code": "original-contributions", "name": "Contributions", "isCustom": false, "longLabel": "Original contributions of major significance"}, {"code": "authorship", "name": "Authorship", "isCustom": false, "longLabel": "Authorship of scholarly articles"}, {"code": "media-package", "name": "Media package", "isCustom": false, "longLabel": "Media package and publication support"}], "totalFee": 3600, "clientName": "Maya Chen", "contractDate": "2026-05-31", "installments": [{"label": "Installment 1 - Authorship kickoff -", "amount": 1200, "dueDate": "2026-06-15", "milestone": "Installment 1 - Authorship kickoff -", "discountPct": 0, "serviceName": "Authorship"}, {"label": "Installment 2 - Contributions package -", "amount": 1400, "dueDate": "2026-07-15", "milestone": "Installment 2 - Contributions package -", "discountPct": 0, "serviceName": "Contributions"}, {"label": "Installment 3 - Media package -", "amount": 1000, "dueDate": "2026-08-15", "milestone": "Installment 3 - Media package -", "discountPct": 0, "serviceName": "Media package"}], "customerEmail": "maya.chen@example.com", "customerPhone": "(312) 555-0199", "billingCadence": "monthly", "serviceStartDate": "2026-06-15"}	{"services": [{"code": "original-contributions", "name": "Contributions", "isCustom": false, "longLabel": "Original contributions of major significance"}, {"code": "authorship", "name": "Authorship", "isCustom": false, "longLabel": "Authorship of scholarly articles"}, {"code": "media-package", "name": "Media package", "isCustom": false, "longLabel": "Media package and publication support"}], "totalFee": 3600, "clientName": "Maya Chen", "contractDate": "2026-05-31", "installments": [{"label": "Installment 1 - Authorship kickoff -", "amount": 1200, "dueDate": "2026-06-15", "milestone": "Installment 1 - Authorship kickoff -", "discountPct": 0, "serviceName": "Authorship"}, {"label": "Installment 2 - Contributions package -", "amount": 1400, "dueDate": "2026-07-15", "milestone": "Installment 2 - Contributions package -", "discountPct": 0, "serviceName": "Contributions"}, {"label": "Installment 3 - Media package -", "amount": 1000, "dueDate": "2026-08-15", "milestone": "Installment 3 - Media package -", "discountPct": 0, "serviceName": "Media package"}], "customerEmail": "maya.chen@example.com", "customerPhone": "(312) 555-0199", "billingCadence": "monthly", "serviceStartDate": "2026-06-15"}	admin	2026-05-31 12:05:57.923234+00	2026-05-31 12:05:57.923234+00
contract-a7f9fd22-1cf4-466f-b97f-5f1a548a7a1a	customer-1e7067a6-75ec-42c2-8720-038f788c7912	arjun-contract.txt	text/plain	357	local	100012/2026/05/31/2026-05-31T12-21-04-457Z-arjun-contract.txt	SERVICE AGREEMENT Client Name: Arjun Das Email: arjun.das@example.com Phone: (312) 555-0144 Contract Date: 2026-05-31 Service Start Date: 2026-06-14 Services: Authorship, Media package Total Fee: $4200 Installments: 3 Installment 1: $1600 due 2026-06-14 Installment 2: $1400 due 2026-07-14 Installment 3: $1200 due 2026-08-14 Billing cadence: Per milestone	2026-05-31	2026-06-14	4200.00	3	{"services": [{"code": "authorship", "name": "Authorship", "isCustom": false, "longLabel": "Authorship of scholarly articles"}, {"code": "media-package", "name": "Media package", "isCustom": false, "longLabel": "Media package and publication support"}], "totalFee": 4200, "clientName": "Arjun Das", "contractDate": "2026-05-31", "installments": [{"label": "Installment 1:", "amount": 1600, "dueDate": "2026-06-14", "milestone": "Installment 1:", "discountPct": 0, "serviceName": "Authorship"}, {"label": "Installment 2:", "amount": 1400, "dueDate": "2026-07-14", "milestone": "Installment 2:", "discountPct": 0, "serviceName": "Authorship"}, {"label": "Installment 3:", "amount": 1200, "dueDate": "2026-08-14", "milestone": "Installment 3:", "discountPct": 0, "serviceName": "Authorship"}], "customerEmail": "arjun.das@example.com", "customerPhone": "(312) 555-0144", "billingCadence": "per_milestone", "serviceStartDate": "2026-06-14"}	{"services": [{"code": "authorship", "name": "Authorship", "isCustom": false, "longLabel": "Authorship of scholarly articles"}, {"code": "media-package", "name": "Media package", "isCustom": false, "longLabel": "Media package and publication support"}], "totalFee": 4200, "clientName": "Arjun Das", "contractDate": "2026-05-31", "installments": [{"label": "Installment 1:", "amount": 1600, "dueDate": "2026-06-14", "milestone": "Installment 1:", "discountPct": 0, "serviceName": "Authorship"}, {"label": "Installment 2:", "amount": 1400, "dueDate": "2026-07-14", "milestone": "Installment 2:", "discountPct": 0, "serviceName": "Authorship"}, {"label": "Installment 3:", "amount": 1200, "dueDate": "2026-08-14", "milestone": "Installment 3:", "discountPct": 0, "serviceName": "Authorship"}], "customerEmail": "arjun.das@example.com", "customerPhone": "(312) 555-0144", "billingCadence": "per_milestone", "serviceStartDate": "2026-06-14"}	admin	2026-05-31 12:21:04.533809+00	2026-05-31 12:21:04.533809+00
contract-c612e165-bf5a-43d5-9663-633af6f3a27d	customer-c4be8b50-a8f0-42c5-af55-3ce32d72bcf3	Ascend EB1A LOR Proposal - Lohith Deshpande (1).pdf	application/pdf	95426	local	100013/2026/05/31/2026-05-31T13-20-28-749Z-Ascend-EB1A-LOR-Proposal---Lohith-Deshpande-1-.pdf	NOVEMBER 27, 2025 Prepared for Lohith Deshpande Komal Motwani Inbound Client Specialist Presented By: EB1A Work Summary EB1A LOR Assistance Package (Vas Recommends) EB1A LOR Assistance Package: $1499 1. Independent expert letters, Adoption letters and Government letters from federal/state govt employee in letter head 2. Client can pay the cost in installments 3. Strengthen the Original Contribution criteria P | 2 Que...	2025-11-27	\N	1499.00	1	{"services": [{"code": "lor-package", "name": "LOR package", "isCustom": false, "longLabel": "Expert and recommendation letter package"}, {"code": "original-contributions", "name": "Contributions", "isCustom": false, "longLabel": "Original contributions of major significance"}], "totalFee": 1499, "clientName": "Lohith Deshpande", "prefillRank": 20, "contractDate": "2025-11-27", "contractKind": "proposal", "installments": [{"label": "LOR package fee", "amount": 1499, "dueDate": null, "milestone": "LOR package fee", "discountPct": 0, "serviceName": "LOR package"}], "customerEmail": null, "customerPhone": null, "billingCadence": "per_milestone", "prefillBilling": true, "prefillProfile": true, "serviceStartDate": null, "contractKindLabel": "Proposal"}	{"services": [{"code": "lor-package", "name": "LOR package", "isCustom": false, "longLabel": "Expert and recommendation letter package"}, {"code": "original-contributions", "name": "Contributions", "isCustom": false, "longLabel": "Original contributions of major significance"}], "totalFee": 1499, "clientName": "Lohith Deshpande", "prefillRank": 20, "contractDate": "2025-11-27", "contractKind": "proposal", "installments": [{"label": "LOR package fee", "amount": 1499, "dueDate": "2026-05-31", "milestone": "LOR package fee", "discountPct": 0, "serviceName": "LOR package"}], "customerEmail": null, "customerPhone": null, "billingCadence": "per_milestone", "prefillBilling": true, "prefillProfile": true, "serviceStartDate": null, "contractKindLabel": "Proposal"}	admin	2026-05-31 13:20:28.865495+00	2026-05-31 13:20:28.865495+00
contract-bec16a92-440f-4ce2-8984-6b9eca1e7e51	customer-c4be8b50-a8f0-42c5-af55-3ce32d72bcf3	Confidentiality, Data Privacy & Non-Disclosure Agreement - signed.pdf	application/pdf	342907	local	100013/2026/05/31/2026-05-31T13-20-28-751Z-Confidentiality-Data-Privacy-Non-Disclosure-Agreement---signed.pdf	Confidentiality, Data Privacy & Non-Disclosure Agreement Prepared for [Lohith Deshpande] Created by [Abhyaa Gupta] This Confidentiality, Data Privacy & Non-Disclosure Agreement (hereinafter referred to as the “ Agreement ”) is executed on this May 20th, 2026 (hereinafter referred to as the “ Effective Date ”) states the terms and conditions that govern the contractual agreement between: Ascend HSI Advisory , having i...	2026-05-20	\N	\N	0	{"services": [], "totalFee": null, "clientName": "Lohith Deshpande", "prefillRank": 0, "contractDate": "2026-05-20", "contractKind": "nda", "installments": [], "customerEmail": null, "customerPhone": null, "billingCadence": "", "prefillBilling": false, "prefillProfile": false, "serviceStartDate": null, "contractKindLabel": "Confidentiality / NDA"}	{"services": [], "totalFee": null, "clientName": "Lohith Deshpande", "prefillRank": 0, "contractDate": "2026-05-20", "contractKind": "nda", "installments": [], "customerEmail": null, "customerPhone": null, "billingCadence": "", "prefillBilling": false, "prefillProfile": false, "serviceStartDate": null, "contractKindLabel": "Confidentiality / NDA"}	admin	2026-05-31 13:20:28.865495+00	2026-05-31 13:20:28.865495+00
contract-718fa3ce-b9c9-4424-b7c4-c1655c172a63	customer-c4be8b50-a8f0-42c5-af55-3ce32d72bcf3	EB1A Drafting & Filing Retainer Agreement - Lohith Deshpande - signed.pdf	application/pdf	406264	local	100013/2026/05/31/2026-05-31T13-20-28-752Z-EB1A-Drafting-Filing-Retainer-Agreement---Lohith-Deshpande---signed.pdf	EB1A Drafting & Filing Agreement Prepared for [Lohith Deshpande] Created by [Deepan Prathaban] This EB1A Agreement states the terms and conditions that govern the contractual agreement between Ascend HSI Advisory Partners LLC having its principal place of business at Chicago, IL (the “Consultant”), and Lohith Deshpande (the “Client”) who agrees to be bound by this Agreement. WHEREAS, the Consultant o ff ers consultin...	\N	2025-03-13	8500.00	4	{"services": [{"code": "drafting-filing", "name": "Drafting & filing", "isCustom": false, "longLabel": "EB1A drafting and filing service"}], "totalFee": 8500, "clientName": "Lohith Deshpande", "prefillRank": 30, "contractDate": null, "contractKind": "service_agreement", "installments": [{"label": "Administrative fee", "amount": 500, "dueDate": "2025-03-13", "milestone": "Administrative fee", "discountPct": 0, "serviceName": "Drafting & filing"}, {"label": "Initiation fee", "amount": 1000, "dueDate": "2025-03-13", "milestone": "Initiation fee", "discountPct": 0, "serviceName": "Drafting & filing"}, {"label": "Installment 1", "amount": 3500, "dueDate": "2025-03-13", "milestone": "Installment 1", "discountPct": 0, "serviceName": "Drafting & filing"}, {"label": "Final installment", "amount": 3500, "dueDate": "2025-03-13", "milestone": "Final installment", "discountPct": 0, "serviceName": "Drafting & filing"}], "customerEmail": null, "customerPhone": null, "billingCadence": "custom", "prefillBilling": true, "prefillProfile": true, "serviceStartDate": "2025-03-13", "contractKindLabel": "Service agreement"}	{"services": [{"code": "drafting-filing", "name": "Drafting & filing", "isCustom": false, "longLabel": "EB1A drafting and filing service"}], "totalFee": 8500, "clientName": "Lohith Deshpande", "prefillRank": 30, "contractDate": null, "contractKind": "service_agreement", "installments": [{"label": "Administrative fee", "amount": 500, "dueDate": "2025-03-13", "milestone": "Administrative fee", "discountPct": 0, "serviceName": "Drafting & filing"}, {"label": "Initiation fee", "amount": 1000, "dueDate": "2025-03-13", "milestone": "Initiation fee", "discountPct": 0, "serviceName": "Drafting & filing"}, {"label": "Installment 1", "amount": 3500, "dueDate": "2025-03-13", "milestone": "Installment 1", "discountPct": 0, "serviceName": "Drafting & filing"}, {"label": "Final installment", "amount": 3500, "dueDate": "2025-03-13", "milestone": "Final installment", "discountPct": 0, "serviceName": "Drafting & filing"}], "customerEmail": null, "customerPhone": null, "billingCadence": "custom", "prefillBilling": true, "prefillProfile": true, "serviceStartDate": "2025-03-13", "contractKindLabel": "Service agreement"}	admin	2026-05-31 13:20:28.865495+00	2026-05-31 13:20:28.865495+00
\.


--
-- Data for Name: customer_emails; Type: TABLE DATA; Schema: public; Owner: setu
--

COPY public.customer_emails (id, customer_id, email, normalized_email, label, is_primary, created_at) FROM stdin;
email-rohan-sharma-1	rohan-sharma	rohan.sharma@gmail.com	rohan.sharma@gmail.com	personal	t	2026-05-29 15:33:18.620986+00
email-rohan-sharma-2	rohan-sharma	r.sharma@workcorp.com	r.sharma@workcorp.com	work	f	2026-05-29 15:33:18.620986+00
email-anjali-mehta-1	anjali-mehta	anjali.mehta@email.com	anjali.mehta@email.com	personal	t	2026-05-29 15:33:18.620986+00
email-vikram-patel-1	vikram-patel	v.patel@email.com	v.patel@email.com	personal	t	2026-05-29 15:33:18.620986+00
email-vikram-patel-2	vikram-patel	vikram@startup.io	vikram@startup.io	work	f	2026-05-29 15:33:18.620986+00
email-vikram-patel-3	vikram-patel	vp@personal.com	vp@personal.com	other	f	2026-05-29 15:33:18.620986+00
email-priya-sharma-1	priya-sharma	priya.s@email.com	priya.s@email.com	personal	t	2026-05-29 15:33:18.620986+00
email-suresh-iyer-1	suresh-iyer	s.iyer@email.com	s.iyer@email.com	personal	t	2026-05-29 15:33:18.620986+00
email-karthik-nair-1	karthik-nair	k.nair@email.com	k.nair@email.com	personal	t	2026-05-29 15:33:18.620986+00
email-rahul-kapoor-1	rahul-kapoor	r.kapoor@email.com	r.kapoor@email.com	personal	t	2026-05-29 15:33:18.620986+00
email-customer-0d6ba0a0-aa6d-48e3-8eca-2552d6fe4f70-a6d6b956-6ab0-4972-a22d-21af3d02950f	customer-0d6ba0a0-aa6d-48e3-8eca-2552d6fe4f70	sandeep.ksingh@example.com	sandeep.ksingh@example.com	primary	t	2026-05-29 17:57:01.277487+00
email-customer-792a5a1c-b540-4879-bbbb-bec0da54bbeb-3437a908-76a8-44a4-ab10-613b437f01af	customer-792a5a1c-b540-4879-bbbb-bec0da54bbeb	lohith.deshpande@gmail.com	karthik.pamaraju@example.com	primary	t	2026-05-29 17:57:01.341806+00
email-customer-400ba8fd-84e6-4118-b4e2-e7544332f72c-bbea4a99-4e5c-4a7f-a0e1-0642a3972e86	customer-400ba8fd-84e6-4118-b4e2-e7544332f72c	maya.chen@example.com	maya.chen@example.com	primary	t	2026-05-31 12:05:57.923234+00
email-customer-03865fec-d57c-4bff-b930-154eacb1c8b7-74b37cc6-b827-49e2-a1ed-dec0ecea5d24	customer-03865fec-d57c-4bff-b930-154eacb1c8b7	nina.rao@example.com	nina.rao@example.com	primary	t	2026-05-31 12:18:33.283114+00
email-customer-1e7067a6-75ec-42c2-8720-038f788c7912-ada62a9d-d94c-43fd-b113-6aeacb18d8ee	customer-1e7067a6-75ec-42c2-8720-038f788c7912	arjun.das@example.com	arjun.das@example.com	primary	t	2026-05-31 12:21:04.533809+00
email-customer-c4be8b50-a8f0-42c5-af55-3ce32d72bcf3-c835418d-ae20-40fd-8638-ae0427c6ccae	customer-c4be8b50-a8f0-42c5-af55-3ce32d72bcf3	contract-template-qa-1780233628730@example.com	contract-template-qa-1780233628730@example.com	primary	t	2026-05-31 13:20:28.865495+00
\.


--
-- Data for Name: customer_phones; Type: TABLE DATA; Schema: public; Owner: setu
--

COPY public.customer_phones (id, customer_id, phone_value, normalized_digits, phone_last4, label, is_primary, created_at) FROM stdin;
phone-rohan-sharma-1	rohan-sharma	(847) 555-4471	8475554471	4471	mobile	t	2026-05-29 15:33:18.620986+00
phone-rohan-sharma-2	rohan-sharma	(847) 555-9920	8475559920	9920	other	f	2026-05-29 15:33:18.620986+00
phone-rohan-sharma-3	rohan-sharma	(312) 555-2210	3125552210	2210	family	f	2026-05-29 15:33:18.620986+00
phone-anjali-mehta-1	anjali-mehta	(630) 555-1180	6305551180	1180	mobile	t	2026-05-29 15:33:18.620986+00
phone-anjali-mehta-2	anjali-mehta	(630) 555-4471	6305554471	4471	other	f	2026-05-29 15:33:18.620986+00
phone-vikram-patel-1	vikram-patel	(312) 555-7788	3125557788	7788	mobile	t	2026-05-29 15:33:18.620986+00
phone-priya-sharma-1	priya-sharma	(312) 555-2210	3125552210	2210	mobile	t	2026-05-29 15:33:18.620986+00
phone-suresh-iyer-1	suresh-iyer	(224) 555-3300	2245553300	3300	mobile	t	2026-05-29 15:33:18.620986+00
phone-karthik-nair-1	karthik-nair	(847) 555-6610	8475556610	6610	mobile	t	2026-05-29 15:33:18.620986+00
phone-rahul-kapoor-1	rahul-kapoor	(847) 555-3092	8475553092	3092	mobile	t	2026-05-29 15:33:18.620986+00
phone-customer-0d6ba0a0-aa6d-48e3-8eca-2552d6fe4f70-333e46bb-c8f0-4c2e-bdcc-cdd74596bf84	customer-0d6ba0a0-aa6d-48e3-8eca-2552d6fe4f70	+1 (202) 555-0148	12025550148	0148	mobile	t	2026-05-29 17:57:01.277487+00
phone-customer-792a5a1c-b540-4879-bbbb-bec0da54bbeb-92260f09-8dcd-4f96-9f8a-b78893356c16	customer-792a5a1c-b540-4879-bbbb-bec0da54bbeb	+1 (202) 555-0176	12025550176	0176	mobile	t	2026-05-29 17:57:01.341806+00
phone-customer-400ba8fd-84e6-4118-b4e2-e7544332f72c-69c27327-4f43-42f1-8830-757b5aa3e529	customer-400ba8fd-84e6-4118-b4e2-e7544332f72c	(312) 555-0199	3125550199	0199	mobile	t	2026-05-31 12:05:57.923234+00
phone-customer-03865fec-d57c-4bff-b930-154eacb1c8b7-ab011eb3-b416-48ea-82d0-95085e14275c	customer-03865fec-d57c-4bff-b930-154eacb1c8b7	(312) 555-0108	3125550108	0108	mobile	t	2026-05-31 12:18:33.283114+00
phone-customer-1e7067a6-75ec-42c2-8720-038f788c7912-62f61446-9acb-45a2-add2-4c04ed0addea	customer-1e7067a6-75ec-42c2-8720-038f788c7912	(312) 555-0144	3125550144	0144	mobile	t	2026-05-31 12:21:04.533809+00
phone-customer-c4be8b50-a8f0-42c5-af55-3ce32d72bcf3-8dd3faf5-9c29-43ff-904a-ae257b9b86e5	customer-c4be8b50-a8f0-42c5-af55-3ce32d72bcf3	+1 (202) 555-0199	12025550199	0199	mobile	t	2026-05-31 13:20:28.865495+00
\.


--
-- Data for Name: customer_profiles; Type: TABLE DATA; Schema: public; Owner: setu
--

COPY public.customer_profiles (customer_id, onboarding_status, intake_source, preferred_payment_method, billing_cadence, referral_source, billing_notes, onboarded_at, updated_at, home_address_line1, home_address_line2, home_city, home_state, home_postal_code, home_country, service_start_date, fee_type) FROM stdin;
rohan-sharma	complete	seed	zelle	per_milestone	Referral	Prefers invoice reminders by email the night before due date.	2026-05-02 15:00:00+00	2026-05-29 15:33:18.620986+00	1827 West Chase Avenue	\N	Chicago	IL	60626	USA	\N	one_time
vikram-patel	complete	seed	zelle	per_milestone	Partner intro	Uses Zelle for milestone releases and occasionally pays final balance by card.	2026-05-09 12:15:00+00	2026-05-29 15:33:18.620986+00	1124 North Halsted Street	\N	Chicago	IL	60642	USA	\N	one_time
priya-sharma	complete	seed	zelle	per_milestone	Referral	Needs phone call follow-up only if payment is late by more than 7 days.	2026-05-12 16:45:00+00	2026-05-29 15:33:18.620986+00	901 West Randolph Street	\N	Chicago	IL	60607	USA	\N	one_time
suresh-iyer	complete	seed	card	custom	Returning client	Usually requests a card link for approval workflows through work.	2026-05-15 13:10:00+00	2026-05-29 15:33:18.620986+00	68 East Cedar Street	\N	Chicago	IL	60611	USA	\N	one_time
karthik-nair	complete	seed	both	per_milestone	Website	Needs short receipt note included for reimbursement paperwork.	2026-05-19 11:05:00+00	2026-05-29 15:33:18.620986+00	441 Sheridan Road	\N	Evanston	IL	60202	USA	\N	one_time
rahul-kapoor	complete	seed	zelle	per_milestone	Direct	Asks for milestone references in subject lines for every invoice and receipt.	2026-05-23 17:20:00+00	2026-05-29 15:33:18.620986+00	1330 Maple Avenue	\N	Evanston	IL	60201	USA	\N	one_time
customer-0d6ba0a0-aa6d-48e3-8eca-2552d6fe4f70	complete	onboarding	zelle	per_milestone	Fabricated QA profile	Test customer added for workflow validation.	2026-05-29 10:15:00+00	2026-05-29 17:57:01.277487+00	1840 Ashwood Terrace	Apt 5B	Dallas	TX	75201	USA	\N	one_time
customer-792a5a1c-b540-4879-bbbb-bec0da54bbeb	complete	onboarding	zelle	per_milestone	Fabricated QA profile	Test customer added for payment matching validation.	2026-05-29 10:25:00+00	2026-05-29 17:57:01.341806+00	920 Lakeview Drive	Suite 12	Austin	TX	78701	USA	\N	one_time
customer-03865fec-d57c-4bff-b930-154eacb1c8b7	complete	onboarding	zelle	per_milestone	Contract test	Contract-prefill with manual override test	2026-05-31 14:30:00+00	2026-05-31 12:18:33.283114+00	11 Wacker Drive	Suite 200	Chicago	IL	60601	USA	2026-06-10	one_time
customer-1e7067a6-75ec-42c2-8720-038f788c7912	complete	onboarding	zelle	per_milestone	Contract test	Contract-prefill with manual override test	2026-05-31 16:00:00+00	2026-05-31 12:21:04.533809+00	100 State Street	\N	Chicago	IL	60602	USA	2026-06-14	one_time
customer-c4be8b50-a8f0-42c5-af55-3ce32d72bcf3	complete	onboarding	zelle	custom	Contract template QA	Temporary local verification record for contract folder UX.	2026-05-31 00:00:00+00	2026-05-31 13:20:28.865495+00	\N	\N	\N	\N	\N	\N	2025-03-13	one_time
anjali-mehta	complete	seed	both	monthly	Direct	Keeps one open monthly billing cycle when multiple authorship milestones overlap.	2026-05-05 18:30:00+00	2026-05-29 15:33:18.620986+00	740 Ridgeview Court	\N	Naperville	IL	60540	USA	\N	recurring
customer-400ba8fd-84e6-4118-b4e2-e7544332f72c	complete	onboarding	zelle	monthly	Contract intake test	Imported from contract test	2026-05-31 12:00:00+00	2026-05-31 12:05:57.923234+00	\N	\N	\N	\N	\N	\N	2026-06-15	recurring
\.


--
-- Data for Name: customer_referrals; Type: TABLE DATA; Schema: public; Owner: setu
--

COPY public.customer_referrals (id, referrer_customer_id, referred_customer_id, status, bonus_amount, qualifying_paid_amount, qualifying_months, program_snapshot, notes, qualified_at, awarded_at, disabled_at, created_at, updated_at, relationship_label, referred_on, referrer_party_id, referral_code, legitimacy_status, legitimacy_reviewed_by, legitimacy_reviewed_at, legitimacy_notes, rejection_reason) FROM stdin;
ref-rohan-priya	rohan-sharma	priya-sharma	active	500.00	3000.00	6	{"enabled": true, "bonusAmount": 500, "qualificationMonths": 6, "qualifyingPaidAmount": 3000}	Family referral from onboarding	\N	\N	\N	2026-05-12 16:45:00+00	2026-06-05 17:42:52.511177+00	Family	2026-05-12	party-client-rohan-sharma	REF-2026-000001	verified	system	2026-06-05 17:42:52.511177+00	grandfathered on migration	\N
\.


--
-- Data for Name: customer_reward_ledger; Type: TABLE DATA; Schema: public; Owner: setu
--

COPY public.customer_reward_ledger (id, customer_id, referral_id, reward_type, status, amount, description, earned_at, applied_at, created_at, applied_invoice_id, applied_by_username, delivery_method, party_id) FROM stdin;
\.


--
-- Data for Name: customer_service_enrollments; Type: TABLE DATA; Schema: public; Owner: setu
--

COPY public.customer_service_enrollments (id, customer_id, service_name, service_code, is_custom, enrolled_at, created_at) FROM stdin;
seed-rohan-sharma-authorship-1	rohan-sharma	Authorship	\N	f	2026-05-02 15:00:00+00	2026-05-29 15:33:18.620986+00
seed-rohan-sharma-judging-2	rohan-sharma	Judging	\N	f	2026-05-02 16:00:00+00	2026-05-29 15:33:18.620986+00
seed-anjali-mehta-authorship-1	anjali-mehta	Authorship	\N	f	2026-05-05 18:30:00+00	2026-05-29 15:33:18.620986+00
seed-vikram-patel-full-profile-1	vikram-patel	Full profile	\N	f	2026-05-09 12:15:00+00	2026-05-29 15:33:18.620986+00
seed-vikram-patel-media-package-2	vikram-patel	Media package	\N	f	2026-05-09 13:15:00+00	2026-05-29 15:33:18.620986+00
seed-priya-sharma-media-package-1	priya-sharma	Media package	\N	f	2026-05-12 16:45:00+00	2026-05-29 15:33:18.620986+00
seed-rahul-gupta-judging-1	suresh-iyer	Judging	\N	f	2026-05-15 13:10:00+00	2026-05-29 15:33:18.620986+00
seed-sana-khan-full-profile-1	karthik-nair	Full profile	\N	f	2026-05-19 11:05:00+00	2026-05-29 15:33:18.620986+00
seed-amit-sharma-judging-1	rahul-kapoor	Judging	\N	f	2026-05-23 17:20:00+00	2026-05-29 15:33:18.620986+00
svc-customer-0d6ba0a0-aa6d-48e3-8eca-2552d6fe4f70-536b2964-384d-4eed-b953-72b4295dba31	customer-0d6ba0a0-aa6d-48e3-8eca-2552d6fe4f70	Authorship of scholarly articles	authorship	f	2026-05-29 10:15:00+00	2026-05-29 17:57:01.277487+00
svc-customer-0d6ba0a0-aa6d-48e3-8eca-2552d6fe4f70-13a299b7-e93f-429d-8365-52006961ee04	customer-0d6ba0a0-aa6d-48e3-8eca-2552d6fe4f70	Original contributions of major significance	original-contributions	f	2026-05-29 10:15:00+00	2026-05-29 17:57:01.277487+00
svc-customer-792a5a1c-b540-4879-bbbb-bec0da54bbeb-d01fc03f-2316-4d6c-af17-b325b4bc4864	customer-792a5a1c-b540-4879-bbbb-bec0da54bbeb	Participation as a judge of the work of others	judging	f	2026-05-29 10:25:00+00	2026-05-29 17:57:01.341806+00
svc-customer-792a5a1c-b540-4879-bbbb-bec0da54bbeb-7de871b4-7745-4485-a1ee-3720c8fc554b	customer-792a5a1c-b540-4879-bbbb-bec0da54bbeb	Full petition review	\N	t	2026-05-29 10:25:00+00	2026-05-29 17:57:01.341806+00
svc-customer-400ba8fd-84e6-4118-b4e2-e7544332f72c-05f774dc-d75e-4591-a642-abb03516eac2	customer-400ba8fd-84e6-4118-b4e2-e7544332f72c	Authorship	authorship	f	2026-06-15 12:00:00+00	2026-05-31 12:05:57.923234+00
svc-customer-400ba8fd-84e6-4118-b4e2-e7544332f72c-282fac37-fa78-4057-bb78-02b7671dbfc4	customer-400ba8fd-84e6-4118-b4e2-e7544332f72c	Contributions	original-contributions	f	2026-06-15 12:00:00+00	2026-05-31 12:05:57.923234+00
svc-customer-400ba8fd-84e6-4118-b4e2-e7544332f72c-b462c8cf-d676-4a9b-971a-2d4ea8e4b42d	customer-400ba8fd-84e6-4118-b4e2-e7544332f72c	Media package	media-package	t	2026-06-15 12:00:00+00	2026-05-31 12:05:57.923234+00
svc-customer-03865fec-d57c-4bff-b930-154eacb1c8b7-1d4bda4f-8791-4dfb-a721-d2159cd70115	customer-03865fec-d57c-4bff-b930-154eacb1c8b7	Authorship	authorship	f	2026-06-10 14:00:00+00	2026-05-31 12:18:33.283114+00
svc-customer-03865fec-d57c-4bff-b930-154eacb1c8b7-f6c9aa48-5b34-4f8c-8d78-c164e391846f	customer-03865fec-d57c-4bff-b930-154eacb1c8b7	Media package	media-package	f	2026-06-10 14:00:00+00	2026-05-31 12:18:33.283114+00
svc-customer-03865fec-d57c-4bff-b930-154eacb1c8b7-1f202eac-d268-457b-b2dd-3cc74762b7df	customer-03865fec-d57c-4bff-b930-154eacb1c8b7	RFE support	rfe-support	t	2026-06-10 14:00:00+00	2026-05-31 12:18:33.283114+00
svc-customer-1e7067a6-75ec-42c2-8720-038f788c7912-7433f885-55ef-43dc-a84a-33d01326062c	customer-1e7067a6-75ec-42c2-8720-038f788c7912	Authorship	authorship	f	2026-06-14 14:00:00+00	2026-05-31 12:21:04.533809+00
svc-customer-1e7067a6-75ec-42c2-8720-038f788c7912-c6a55b39-93e1-4423-b5bb-7d14cb1f2b02	customer-1e7067a6-75ec-42c2-8720-038f788c7912	Media package	media-package	f	2026-06-14 14:00:00+00	2026-05-31 12:21:04.533809+00
svc-customer-1e7067a6-75ec-42c2-8720-038f788c7912-238cd41e-b42c-45be-ba8c-7648d662f156	customer-1e7067a6-75ec-42c2-8720-038f788c7912	RFE support	rfe-support	t	2026-06-14 14:00:00+00	2026-05-31 12:21:04.533809+00
svc-customer-c4be8b50-a8f0-42c5-af55-3ce32d72bcf3-7da340b2-ab75-4d02-a941-1503d9c37dcb	customer-c4be8b50-a8f0-42c5-af55-3ce32d72bcf3	Drafting & filing	drafting-filing	f	2025-03-13 12:00:00+00	2026-05-31 13:20:28.865495+00
svc-customer-c4be8b50-a8f0-42c5-af55-3ce32d72bcf3-452e6e83-2712-4f8f-8494-cd56d48110f2	customer-c4be8b50-a8f0-42c5-af55-3ce32d72bcf3	LOR package	custom	t	2025-11-27 12:00:00+00	2026-05-31 13:20:28.865495+00
\.


--
-- Data for Name: customer_services; Type: TABLE DATA; Schema: public; Owner: setu
--

COPY public.customer_services (customer_id, service_name, created_at) FROM stdin;
\.


--
-- Data for Name: customers; Type: TABLE DATA; Schema: public; Owner: setu
--

COPY public.customers (id, initials, full_name, normalized_name, created_at, updated_at, customer_code) FROM stdin;
rohan-sharma	RS	Rohan Sharma	rohan sharma	2026-05-29 15:33:18.620986+00	2026-05-29 15:33:18.620986+00	100001
anjali-mehta	AM	Anjali Mehta	anjali mehta	2026-05-29 15:33:18.620986+00	2026-05-29 15:33:18.620986+00	100002
vikram-patel	VP	Vikram Patel	vikram patel	2026-05-29 15:33:18.620986+00	2026-05-29 15:33:18.620986+00	100003
priya-sharma	PS	Priya Sharma	priya sharma	2026-05-29 15:33:18.620986+00	2026-05-29 15:33:18.620986+00	100004
suresh-iyer	SI	Suresh Iyer	suresh iyer	2026-05-29 15:33:18.620986+00	2026-05-29 15:33:18.620986+00	100005
karthik-nair	KN	Karthik Nair	karthik nair	2026-05-29 15:33:18.620986+00	2026-05-29 15:33:18.620986+00	100006
rahul-kapoor	RK	Rahul Kapoor	rahul kapoor	2026-05-29 15:33:18.620986+00	2026-05-29 15:33:18.620986+00	100007
customer-0d6ba0a0-aa6d-48e3-8eca-2552d6fe4f70	SK	Sandeep K Singh	sandeep k singh	2026-05-29 17:57:01.277487+00	2026-05-29 17:57:01.277487+00	100008
customer-792a5a1c-b540-4879-bbbb-bec0da54bbeb	KP	Karthik Pamaraju	karthik pamaraju	2026-05-29 17:57:01.341806+00	2026-05-29 17:57:01.341806+00	100009
customer-400ba8fd-84e6-4118-b4e2-e7544332f72c	MC	Maya Chen	maya chen	2026-05-31 12:05:57.923234+00	2026-05-31 12:05:57.923234+00	100010
customer-03865fec-d57c-4bff-b930-154eacb1c8b7	NR	Nina Rao	nina rao	2026-05-31 12:18:33.283114+00	2026-05-31 12:18:33.283114+00	100011
customer-1e7067a6-75ec-42c2-8720-038f788c7912	AD	Arjun Das	arjun das	2026-05-31 12:21:04.533809+00	2026-05-31 12:21:04.533809+00	100012
customer-c4be8b50-a8f0-42c5-af55-3ce32d72bcf3	CT	Contract Template QA	contract template qa	2026-05-31 13:20:28.865495+00	2026-05-31 13:20:28.865495+00	100013
\.


--
-- Data for Name: dashboard_aging_buckets; Type: TABLE DATA; Schema: public; Owner: setu
--

COPY public.dashboard_aging_buckets (period_key, sort_order, label, amount, width, tone) FROM stdin;
current	0	Current	27400.00	64	success
current	1	1-15 days	10200.00	24	ink
current	2	16-30 days	3800.00	9	amber
current	3	30+ days	1400.00	3	danger
\.


--
-- Data for Name: dashboard_collection_series; Type: TABLE DATA; Schema: public; Owner: setu
--

COPY public.dashboard_collection_series (period_key, sort_order, month_label, zelle, stripe) FROM stdin;
current	0	Dec	18.00	5.00
current	1	Jan	21.00	4.00
current	2	Feb	19.00	7.00
current	3	Mar	24.00	6.00
current	4	Apr	22.00	5.00
current	5	May	24.00	4.00
\.


--
-- Data for Name: dashboard_snapshots; Type: TABLE DATA; Schema: public; Owner: setu
--

COPY public.dashboard_snapshots (period_key, date_label, period_label, collected, outstanding, expected, auto_match_rate, avg_days_to_pay, active_customers, manual_hours_saved, updated_at) FROM stdin;
current	Thursday, May 28, 2026	May 2026	28400.00	42800.00	51200.00	91%	4.2	37	~14h	2026-05-29 15:33:18.620986+00
\.


--
-- Data for Name: denylisted_domains; Type: TABLE DATA; Schema: public; Owner: setu
--

COPY public.denylisted_domains (id, domain, reason, created_at) FROM stdin;
\.


--
-- Data for Name: email_logs; Type: TABLE DATA; Schema: public; Owner: setu
--

COPY public.email_logs (id, client_id, event_id, to_email, subject, body, provider_status, provider_message_id, sent_by, created_at) FROM stdin;
\.


--
-- Data for Name: employee_payments; Type: TABLE DATA; Schema: public; Owner: setu
--

COPY public.employee_payments (id, employee_id, payment_type, amount, currency, payment_date, status, region, memo, reference, recorded_by_username, created_at, updated_at) FROM stdin;
emp-pay-aanya-2026-05-salary	employee-aanya-rao	monthly_salary	6200.00	USD	2026-05-31	paid	US	May salary	PAY-US-2026-05-001	seed	2026-06-07 06:15:51.092064+00	2026-06-07 06:15:51.092064+00
emp-pay-aanya-join	employee-aanya-rao	joining_bonus	1500.00	USD	2026-01-31	paid	US	Joining bonus	PAY-US-2026-01-010	seed	2026-06-07 06:15:51.092064+00	2026-06-07 06:15:51.092064+00
emp-pay-rohan-2026-05-salary	employee-rohan-khanna	monthly_salary	8400.00	USD	2026-05-31	paid	US	May salary	PAY-US-2026-05-002	seed	2026-06-07 06:15:51.092064+00	2026-06-07 06:15:51.092064+00
emp-pay-tunde-2026-05-salary	employee-tunde-adebayo	monthly_salary	5200.00	NGN	2026-05-31	paid	Nigeria	May contractor pay	PAY-NG-2026-05-001	seed	2026-06-07 06:15:51.092064+00	2026-06-07 06:15:51.092064+00
emp-pay-5cd73d5b-70bc-44aa-956d-a0607c55007f	employee-ab5a3c48-5357-4d16-a75c-7129fcc0624b	monthly_salary	3200.75	INR	2026-06-07	paid	India	Fabricated June payroll test	PAY-TEST-1780818123092	admin	2026-06-07 07:42:03.155525+00	2026-06-07 07:42:03.155525+00
emp-pay-a5cb308e-1c31-4926-8c8a-b3f1400d6729	employee-9ab9440d-e1cd-4b67-a33a-cb69d010897b	monthly_salary	125000.50	INR	2026-06-30	paid	India	June salary QA test	QA-PAY-565418	admin	2026-06-07 12:32:45.576629+00	2026-06-07 12:32:45.576629+00
\.


--
-- Data for Name: employee_payslips; Type: TABLE DATA; Schema: public; Owner: setu
--

COPY public.employee_payslips (id, employee_id, pay_period_label, period_start, period_end, payment_ids, gross_amount, currency, generated_by_username, generated_at, created_at) FROM stdin;
emp-slip-ba4bd1c0-9008-4b80-af4f-1f51118fadb0	employee-ab5a3c48-5357-4d16-a75c-7129fcc0624b	2026-06	2026-06-01	2026-06-30	["emp-pay-5cd73d5b-70bc-44aa-956d-a0607c55007f"]	3200.75	INR	admin	2026-06-07 15:45:26.618676+00	2026-06-07 15:45:26.618676+00
\.


--
-- Data for Name: employees; Type: TABLE DATA; Schema: public; Owner: setu
--

COPY public.employees (id, employee_code, first_name, middle_name, last_name, preferred_name, personal_email, normalized_personal_email, official_email, normalized_official_email, personal_mobile, personal_mobile_digits, official_mobile, official_mobile_digits, title, department, region, manager_name, status, date_of_joining, date_of_exit, promotion_history, hr_comments, one_time_joining_bonus, annual_bonus, monthly_salary, currency, critical_info, created_at, updated_at) FROM stdin;
employee-9ab9440d-e1cd-4b67-a33a-cb69d010897b	EMP-2026-000007	Nisha	\N	QA565418	Nisha	nisha.personal.565418@example.com	nisha.personal.565418@example.com	nisha.qa.565418@ascendhsi.com	nisha.qa.565418@ascendhsi.com	+91 80000 565418	9180000565418	+91 90000 565418	9190000565418	CSM	Profile Build	India	QA Manager	current	2026-06-01	\N	[{"date": "2026-06-01", "note": "Employee onboarded in Setu Finance.", "title": "CSM"}]	QA fabricated employee for People regroup test.	25000.25	150000.00	125000.50	INR	{"notes": "Laptop issued; payroll test record.", "salaryEffectiveDate": "2026-06-01"}	2026-06-07 12:32:45.461192+00	2026-06-07 12:32:45.461192+00
employee-tunde-adebayo	EMP-2026-000004	Tunde	\N	Adebayo	Tunde	tunde.personal@example.com	tunde.personal@example.com	tunde@ascendhsi.com	tunde@ascendhsi.com	+234 555 0103	2345550103	+234 555 1103	2345551103	Attorney	Attorney	Nigeria	Legal Director	current	2026-02-10	\N	[{"date": "2026-02-10", "note": "Joined legal services team", "title": "Attorney"}]	Regional legal support. Bonus payouts reviewed by HR and Finance.	1000.00	4000.00	5200.00	NGN	{"barStatus": "verified", "payrollState": "vendor_pay", "employmentType": "contractor"}	2026-06-07 06:15:51.092064+00	2026-06-07 06:15:51.092064+00
employee-aanya-rao	EMP-2026-000001	Aanya	\N	Rao	Aanya	aanya.personal@example.com	aanya.personal@example.com	aanya@ascendhsi.com	aanya@ascendhsi.com	+1 555 0101	15550101	+1 555 1101	15551101	Consultant	Sales	US	Rohan Khanna	current	2026-01-15	\N	[{"date": "2026-01-15", "note": "Joined US sales desk", "title": "Sales Representative"}]	Eligible for employee referral payouts through payroll after finance approval.	1500.00	5000.00	6200.00	USD	{"visaSupport": false, "payrollState": "active", "employmentType": "full_time"}	2026-06-07 06:15:51.092064+00	2026-06-07 06:15:51.092064+00
employee-rohan-khanna	EMP-2026-000002	Rohan	\N	Khanna	Rohan	rohan.personal@example.com	rohan.personal@example.com	rohan@ascendhsi.com	rohan@ascendhsi.com	+1 555 0102	15550102	+1 555 1102	15551102	Team Lead	Sales	US	Executive Team	current	2025-11-01	\N	[{"date": "2025-11-01", "note": "Joined as sales lead", "title": "Sales Team Lead"}]	Manages US referral campaigns and special bonus programs.	2500.00	8000.00	8400.00	USD	{"payrollState": "active", "employmentType": "full_time", "managerApprovalRequired": true}	2026-06-07 06:15:51.092064+00	2026-06-07 06:15:51.092064+00
employee-ab5a3c48-5357-4d16-a75c-7129fcc0624b	EMP-2026-000005	Priya	\N	Tester3092	\N	priya.personal.1780818123092@example.com	priya.personal.1780818123092@example.com	priya.tester.1780818123092@ascendhsi.com	priya.tester.1780818123092@ascendhsi.com	+91 87654 23092	918765423092	+91 98765 23092	919876523092	Consultant	Sales	India	\N	current	2026-06-07	\N	[{"date": "2026-06-07", "note": "Employee onboarded in Setu Finance.", "title": "Referral Ops Analyst"}]	Fabricated local test employee.	500.00	2400.00	3200.00	INR	{"notes": "Issued laptop and referral portal access."}	2026-06-07 07:42:03.121237+00	2026-06-07 07:42:03.121237+00
\.


--
-- Data for Name: events; Type: TABLE DATA; Schema: public; Owner: setu
--

COPY public.events (id, title, category, fee_amount, fee_currency, fee_purpose, credibility_tier, manual_status, deadline, criteria_tags, keywords, field, location, apply_url, source_url, source_id, summary, actionability, extraction_confidence, last_seen_at, content_hash, notes, archived, created_at, updated_at) FROM stdin;
evt_standing_eb1a_010_nsf	Volunteer to Review (panelist / ad hoc)	Judging	0.00	USD	Free	1	active	\N	{Judging}	{NSF,Judging,Judging,Volunteer,Review,panelist,hoc}	Judging	Remote / source-specific	https://www.nsf.gov/funding/merit-review/volunteer	https://www.nsf.gov/funding/merit-review/volunteer	src_eb1a_010_nsf	NSF standing profile-building path. Register via Research.gov; panels in-person or virtual.	5	\N	\N	\N	Verified standing opportunity from the EB-1A master source registry. Confirm current eligibility and cycle timing before client submission.	f	2026-06-07 20:58:12.023815+00	2026-06-08 11:47:59.596344+00
evt_standing_eb1a_015_usenix	Conferences — Calls for Papers	Speaking	0.00	USD	Free	1	active	\N	{"Original Contributions","Leading/Critical Role"}	{USENIX,Speaking,"Original Contributions","Leading/Critical Role",Conferences,Calls,for,Papers}	Speaking	Remote / source-specific	https://www.usenix.org/conferences	https://www.usenix.org/conferences	src_eb1a_015_usenix	USENIX standing profile-building path. Systems, security and related venues.	4	\N	\N	\N	Verified standing opportunity from the EB-1A master source registry. Confirm current eligibility and cycle timing before client submission.	f	2026-06-07 20:58:12.026482+00	2026-06-08 11:47:59.596796+00
evt_standing_eb1a_016_acm	ACM SIGKDD — KDD Call for Papers	Speaking	0.00	USD	Free	1	active	\N	{"Original Contributions","Scholarly Articles","Leading/Critical Role"}	{ACM,Speaking,"Original Contributions","Scholarly Articles","Leading/Critical Role",ACM,SIGKDD,KDD,Call,for,Papers}	Speaking	Remote / source-specific	https://www.kdd.org/	https://www.kdd.org/	src_eb1a_016_acm	ACM standing profile-building path. Top data-mining / data-science venue.	4	\N	\N	\N	Verified standing opportunity from the EB-1A master source registry. Confirm current eligibility and cycle timing before client submission.	f	2026-06-07 20:58:12.028881+00	2026-06-08 11:47:59.597187+00
evt_standing_eb1a_018_himss	Global Conference — Call for Proposals	Speaking	0.00	USD	Free	2	active	\N	{"Original Contributions","Leading/Critical Role"}	{HIMSS,Speaking,"Original Contributions","Leading/Critical Role",Global,Conference,Call,for,Proposals}	Speaking	Remote / source-specific	https://www.himss.org/	https://www.himss.org/	src_eb1a_018_himss	HIMSS standing profile-building path. Health IT.	4	\N	\N	\N	Verified standing opportunity from the EB-1A master source registry. Confirm current eligibility and cycle timing before client submission.	f	2026-06-07 20:58:12.031092+00	2026-06-08 11:47:59.597568+00
evt_standing_eb1a_019_odsc	Open Data Science Conference — Call for Speakers	Speaking	0.00	USD	Free	2	active	\N	{"Original Contributions","Leading/Critical Role"}	{ODSC,Speaking,"Original Contributions","Leading/Critical Role",Open,Data,Science,Conference,Call,for,Speakers}	Speaking	Remote / source-specific	https://odsc.com/	https://odsc.com/	src_eb1a_019_odsc	ODSC standing profile-building path. Applied data science / AI.	4	\N	\N	\N	Verified standing opportunity from the EB-1A master source registry. Confirm current eligibility and cycle timing before client submission.	f	2026-06-07 20:58:12.033378+00	2026-06-08 11:47:59.597964+00
evt_standing_eb1a_020_infoq_c4media	QCon — Call for Speakers	Speaking	0.00	USD	Free	2	active	\N	{"Original Contributions","Leading/Critical Role"}	{"InfoQ / C4Media",Speaking,"Original Contributions","Leading/Critical Role",QCon,Call,for,Speakers}	Speaking	Remote / source-specific	https://qconferences.com/	https://qconferences.com/	src_eb1a_020_infoq_c4media	InfoQ / C4Media standing profile-building path. Senior software practitioners. Confirm current path.	4	\N	\N	\N	Verified standing opportunity from the EB-1A master source registry. Confirm current eligibility and cycle timing before client submission.	f	2026-06-07 20:58:12.035377+00	2026-06-08 11:47:59.598354+00
evt_standing_eb1a_021_ted	Speaker Nomination	Speaking	0.00	USD	Free	2	active	\N	{"Original Contributions","Leading/Critical Role"}	{TED,Speaking,"Original Contributions","Leading/Critical Role",Speaker,Nomination}	Speaking	Remote / source-specific	https://www.ted.com/participate/nominate	https://www.ted.com/participate/nominate	src_eb1a_021_ted	TED standing profile-building path. Main TED stage; highly selective. Self- or third-party nomination.	5	\N	\N	\N	Verified standing opportunity from the EB-1A master source registry. Confirm current eligibility and cycle timing before client submission.	f	2026-06-07 20:58:12.042041+00	2026-06-08 11:47:59.598718+00
evt_standing_eb1a_026_mit_technology_review	Innovators Under 35	Awards & Nominations	0.00	USD	Free	1	active	\N	{Awards}	{"MIT Technology Review","Awards & Nominations",Awards,Innovators,Under}	Awards & Nominations	Remote / source-specific	https://www.technologyreview.com/innovators-under-35/	https://www.technologyreview.com/innovators-under-35/	src_eb1a_026_mit_technology_review	MIT Technology Review standing profile-building path. Age-limited (35 or under).	4	\N	\N	\N	Verified standing opportunity from the EB-1A master source registry. Confirm current eligibility and cycle timing before client submission.	f	2026-06-07 20:58:12.044426+00	2026-06-08 11:47:59.599114+00
evt_standing_eb1a_005_hbr	Harvard Business Review — Author Guidelines	Authorship	0.00	USD	Free	1	active	\N	{"Scholarly Articles"}	{HBR,Authorship,"Scholarly Articles",Harvard,Business,Review,Author,Guidelines}	Authorship	Remote / source-specific	https://hbr.org/guidelines-for-authors	https://hbr.org/guidelines-for-authors	src_eb1a_005_hbr	HBR standing profile-building path. Management/business audience. Confirm current path.	4	\N	\N	\N	Verified standing opportunity from the EB-1A master source registry. Confirm current eligibility and cycle timing before client submission.	f	2026-06-07 20:58:12.016397+00	2026-06-08 11:47:59.595332+00
evt_standing_eb1a_009_nih	NIH CSR — Early Career Reviewer Program	Judging	0.00	USD	Free	1	active	\N	{Judging}	{NIH,Judging,Judging,NIH,CSR,Early,Career,Reviewer,Program}	Judging	Remote / source-specific	https://public.csr.nih.gov/ForReviewers/BecomeAReviewer/ECR	https://public.csr.nih.gov/ForReviewers/BecomeAReviewer/ECR	src_eb1a_009_nih	NIH standing profile-building path. Grant peer review. Needs doctorate + faculty/equivalent role.	4	\N	\N	\N	Verified standing opportunity from the EB-1A master source registry. Confirm current eligibility and cycle timing before client submission.	f	2026-06-07 20:58:12.018698+00	2026-06-08 11:47:59.595843+00
evt_standing_eb1a_038_frontiers	Review Editor / Editorial Board	Editorial / Board / Leadership	0.00	USD	Free	2	active	\N	{"Leading/Critical Role",Judging}	{Frontiers,"Editorial / Board / Leadership","Leading/Critical Role",Judging,Review,Editor,Editorial,Board}	Editorial / Board / Leadership	Remote / source-specific	https://www.frontiersin.org/	https://www.frontiersin.org/	src_eb1a_038_frontiers	Frontiers standing profile-building path. Apply to join review / editorial boards.	5	\N	\N	\N	Verified standing opportunity from the EB-1A master source registry. Confirm current eligibility and cycle timing before client submission.	f	2026-06-07 20:58:12.053374+00	2026-06-08 11:47:59.600813+00
evt_standing_eb1a_040_ietf	Working Groups — participation & leadership	Editorial / Board / Leadership	0.00	USD	Free	1	active	\N	{"Leading/Critical Role","Original Contributions"}	{IETF,"Editorial / Board / Leadership","Leading/Critical Role","Original Contributions",Working,Groups,participation,leadership}	Editorial / Board / Leadership	Remote / source-specific	https://www.ietf.org/	https://www.ietf.org/	src_eb1a_040_ietf	IETF standing profile-building path. Internet standards; open participation, leadership via WG roles.	4	\N	\N	\N	Verified standing opportunity from the EB-1A master source registry. Confirm current eligibility and cycle timing before client submission.	f	2026-06-07 20:58:12.056299+00	2026-06-08 11:47:59.601207+00
evt_standing_eb1a_041_w3c	Working & Community Groups	Editorial / Board / Leadership	\N	USD	Free (some need membership)	1	active	\N	{"Leading/Critical Role","Original Contributions"}	{W3C,"Editorial / Board / Leadership","Leading/Critical Role","Original Contributions",Working,Community,Groups}	Editorial / Board / Leadership	Remote / source-specific	https://www.w3.org/	https://www.w3.org/	src_eb1a_041_w3c	W3C standing profile-building path. Web standards participation / leadership.	4	\N	\N	\N	Verified standing opportunity from the EB-1A master source registry. Confirm current eligibility and cycle timing before client submission.	f	2026-06-07 20:58:12.060268+00	2026-06-08 11:47:59.601613+00
evt_standing_eb1a_043_stat_news	First Opinion	Media & Interview	0.00	USD	Free	2	active	\N	{"Published Material"}	{"STAT News","Media & Interview","Published Material",First,Opinion}	Media & Interview	Remote / source-specific	https://www.statnews.com/category/first-opinion/	https://www.statnews.com/category/first-opinion/	src_eb1a_043_stat_news	STAT News standing profile-building path. Health & medicine commentary (healthcare clients).	4	\N	\N	\N	Verified standing opportunity from the EB-1A master source registry. Confirm current eligibility and cycle timing before client submission.	f	2026-06-07 20:58:12.063983+00	2026-06-08 11:47:59.602514+00
evt_standing_eb1a_044_acm_siggraph	ACM SIGGRAPH — Submissions (Art Gallery, Emerging Tech, Posters)	Exhibitions & Showcases	\N	USD	Varies	1	active	\N	{Exhibitions/Showcases,"Original Contributions"}	{"ACM SIGGRAPH","Exhibitions & Showcases",Exhibitions/Showcases,"Original Contributions",ACM,SIGGRAPH,Submissions,Art,Gallery,Emerging,Tech,Posters}	Exhibitions & Showcases	Remote / source-specific	https://www.siggraph.org/	https://www.siggraph.org/	src_eb1a_044_acm_siggraph	ACM SIGGRAPH standing profile-building path. Computer graphics / interactive techniques.	5	\N	\N	\N	Verified standing opportunity from the EB-1A master source registry. Confirm current eligibility and cycle timing before client submission.	f	2026-06-07 20:58:12.06758+00	2026-06-08 11:47:59.603103+00
evt_standing_eb1a_045_ixda	Interaction Awards & Conference	Exhibitions & Showcases	\N	USD	Varies	2	active	\N	{Exhibitions/Showcases,"Original Contributions"}	{IxDA,"Exhibitions & Showcases",Exhibitions/Showcases,"Original Contributions",Interaction,Awards,Conference}	Exhibitions & Showcases	Remote / source-specific	https://ixda.org/	https://ixda.org/	src_eb1a_045_ixda	IxDA standing profile-building path. Interaction-design showcase + talks.	4	\N	\N	\N	Verified standing opportunity from the EB-1A master source registry. Confirm current eligibility and cycle timing before client submission.	f	2026-06-07 20:58:12.069592+00	2026-06-08 11:47:59.603708+00
evt_standing_eb1a_001_the_conversation	The Conversation (US) — Pitch an article	Authorship	0.00	USD	Free	1	active	\N	{"Scholarly Articles","Published Material"}	{"The Conversation",Authorship,"Scholarly Articles","Published Material",The,Conversation,Pitch,article}	Authorship	Remote / source-specific	https://theconversation.com/us/pitches	https://theconversation.com/us/pitches	src_eb1a_001_the_conversation	The Conversation standing profile-building path. Requires university/research affiliation; PhD candidates eligible. Builds authorship + media-about-you.	5	\N	\N	\N	Verified standing opportunity from the EB-1A master source registry. Confirm current eligibility and cycle timing before client submission.	f	2026-06-07 20:58:12.008938+00	2026-06-08 11:47:59.594651+00
evt_standing_eb1a_028_core77	Design Awards	Awards & Nominations	\N	USD	Paid entry	2	active	\N	{Awards,Exhibitions/Showcases}	{Core77,"Awards & Nominations",Awards,Exhibitions/Showcases,Design,Awards}	Awards & Nominations	Remote / source-specific	https://designawards.core77.com/	https://designawards.core77.com/	src_eb1a_028_core77	Core77 standing profile-building path. Design fields; juried; submission fee applies.	5	\N	\N	\N	Verified standing opportunity from the EB-1A master source registry. Confirm current eligibility and cycle timing before client submission.	f	2026-06-07 20:58:12.048841+00	2026-06-08 11:47:59.59999+00
evt_standing_eb1a_034_national_academy_of_inventors	Senior Member Program	Memberships & Fellowships	\N	USD	—	1	active	\N	{Memberships}	{"National Academy of Inventors","Memberships & Fellowships",Memberships,Senior,Member,Program}	Memberships & Fellowships	Remote / source-specific	https://academyofinventors.org/about-the-senior-members-program/	https://academyofinventors.org/about-the-senior-members-program/	src_eb1a_034_national_academy_of_inventors	National Academy of Inventors standing profile-building path. Requires patents + affiliation with an NAI member institution.	4	\N	\N	\N	Verified standing opportunity from the EB-1A master source registry. Confirm current eligibility and cycle timing before client submission.	f	2026-06-07 20:58:12.050802+00	2026-06-08 11:47:59.600407+00
evt_standing_eb1a_027_forbes	30 Under 30 — Nominations	Awards & Nominations	0.00	USD	Free	2	active	\N	{Awards}	{Forbes,"Awards & Nominations",Awards,Under,Nominations}	Awards & Nominations	Remote / source-specific	https://www.forbes.com/30-under-30/	https://www.forbes.com/30-under-30/	src_eb1a_027_forbes	Forbes standing profile-building path. Age-limited; recognized recognition list.	5	\N	\N	\N	Verified standing opportunity from the EB-1A master source registry. Confirm current eligibility and cycle timing before client submission.	f	2026-06-07 20:58:12.046542+00	2026-06-08 11:47:59.59957+00
\.


--
-- Data for Name: exception_candidates; Type: TABLE DATA; Schema: public; Owner: setu
--

COPY public.exception_candidates (exception_id, customer_id, candidate_name, note, is_primary, sort_order) FROM stdin;
\.


--
-- Data for Name: exception_resolution_history; Type: TABLE DATA; Schema: public; Owner: setu
--

COPY public.exception_resolution_history (id, exception_id, exception_kind, sender_name, amount, expected_amount, date_label, sender_email, sender_phone_last4, service_name, milestone, invoice_id, summary, alias_name, source_message_id, source_provider, transaction_reference, memo, matched_signals, score, resolution_action, resolution_message, resolved_by_username, resolved_customer_id, resolved_payment_id, original_exception_created_at, resolved_at) FROM stdin;
09708c33-0239-4ae2-8792-8df14ea062db	exc-19e75ee458926374	unmatched	KARTHIK P	225.00	\N	May 16	\N	\N	\N	\N	\N	No customer record matched the parsed payment details	\N	19e75ee458926374	gmail	29122698612	PROFILE 1	{manual_selection}	100	matched_customer	Assigned to Karthik Pamaraju and moved to Payments to confirm.	admin	customer-792a5a1c-b540-4879-bbbb-bec0da54bbeb	pay-19e75ee458926374	2026-05-29 22:50:25.491+00	2026-05-29 23:04:05.382697+00
529ddc9a-ee9d-454e-97bc-152b94c31a77	smoke-ex-mq3b5ql8	unmatched	Smoke Test Sender	12.34	\N	6/6/2026	\N	\N	\N	\N	\N	Synthetic local smoke exception	\N	smoke-message-mq3b5ql8	gmail	SMOKE-mq3b5ql8	\N	{}	0	reject_archive	Rejected and archived for audit. It will not be counted or applied.	admin	\N	smoke-pay-mq3b5ql8	2026-06-07 04:54:52.927+00	2026-06-07 04:54:52.931846+00
60d08abd-b8e1-4b0f-ae4b-0f592cf60b41	smoke-ex-mq3b5ql8	unmatched	Smoke Test Sender	12.34	\N	6/6/2026	\N	\N	\N	\N	\N	Synthetic local smoke exception	\N	smoke-message-mq3b5ql8	gmail	SMOKE-mq3b5ql8	\N	{}	0	deleted_after_archive	Archived exception removed from review bucket: Local smoke verification cleanup	admin	\N	smoke-pay-mq3b5ql8	2026-06-07 04:54:52.927+00	2026-06-07 04:54:52.955873+00
2bdb537b-9276-4c1d-8c4e-ecc84553f3e8	smoke-ex-mq3b78uo	unmatched	Smoke Test Sender	12.34	\N	6/6/2026	\N	\N	\N	\N	\N	Synthetic local smoke exception	\N	smoke-message-mq3b78uo	gmail	SMOKE-mq3b78uo	\N	{}	0	reject_archive	Rejected and archived for audit. It will not be counted or applied.	admin	\N	smoke-pay-mq3b78uo	2026-06-07 04:56:03.265+00	2026-06-07 04:56:03.270877+00
5d075899-bbe8-4d0d-ac25-f071368cdd35	smoke-ex-mq3b78uo	unmatched	Smoke Test Sender	12.34	\N	6/6/2026	\N	\N	\N	\N	\N	Synthetic local smoke exception	\N	smoke-message-mq3b78uo	gmail	SMOKE-mq3b78uo	\N	{}	0	deleted_after_archive	Archived exception removed from review bucket: Local smoke verification cleanup	admin	\N	smoke-pay-mq3b78uo	2026-06-07 04:56:03.265+00	2026-06-07 04:56:03.31998+00
bf320c6f-e7e5-43b6-850c-dc9a56ce5945	smoke-archived-ui-mq3bc6nx	unmatched	Archived UI Smoke Sender	45.67	\N	6/6/2026	\N	\N	\N	\N	\N	Temporary archived bucket UI smoke row	\N	smoke-archived-ui-message-mq3bc6nx	gmail	\N	\N	{}	0	deleted_after_archive	Archived exception removed from review bucket: Local archived bucket UI smoke cleanup	admin	\N	\N	2026-06-07 04:59:53.706+00	2026-06-07 05:00:17.537973+00
\.


--
-- Data for Name: exceptions; Type: TABLE DATA; Schema: public; Owner: setu
--

COPY public.exceptions (id, kind, sender_name, amount, expected_amount, date_label, sender_email, sender_phone_last4, service_name, milestone, invoice_id, summary, alias_name, source_message_id, status, resolution_action, created_at, resolved_at, archived_at, archived_by_username, deleted_at, deleted_by_username, delete_reason) FROM stdin;
exc-19e75ee458926374	unmatched	KARTHIK P	225.00	\N	May 16	\N	\N	\N	\N	\N	No customer record matched the parsed payment details	\N	19e75ee458926374	resolved	matched_customer	2026-05-29 22:50:25.491495+00	2026-05-29 23:04:05.382697+00	\N	\N	\N	\N	\N
exc-19e8311d4bcd4f18	duplicate	KARTHIK PAMARAJU	1000.20	\N	May 30	\N	\N	\N	\N	\N	Potential duplicate payment blocked. Transaction ref 29358007012 was already applied. Existing applied payment: 100009.	\N	19e8311d4bcd4f18	open	\N	2026-06-01 12:08:10.866662+00	\N	\N	\N	\N	\N	\N
exc-19e84f1ff1165a15	unmatched	Lohith Deshpande	3500.00	\N	May 31	\N	\N	\N	\N	\N	No customer record matched the parsed payment details	\N	19e84f1ff1165a15	open	\N	2026-06-01 20:53:11.845651+00	\N	\N	\N	\N	\N	\N
smoke-ex-mq3b5ql8	unmatched	Smoke Test Sender	12.34	\N	6/6/2026	\N	\N	\N	\N	\N	Synthetic local smoke exception	\N	smoke-message-mq3b5ql8	deleted	deleted_after_archive	2026-06-07 04:54:52.927872+00	2026-06-07 04:54:52.931846+00	2026-06-07 04:54:52.931846+00	admin	2026-06-07 04:54:52.955873+00	admin	Local smoke verification cleanup
smoke-ex-mq3b78uo	unmatched	Smoke Test Sender	12.34	\N	6/6/2026	\N	\N	\N	\N	\N	Synthetic local smoke exception	\N	smoke-message-mq3b78uo	deleted	deleted_after_archive	2026-06-07 04:56:03.265698+00	2026-06-07 04:56:03.270877+00	2026-06-07 04:56:03.270877+00	admin	2026-06-07 04:56:03.31998+00	admin	Local smoke verification cleanup
smoke-archived-ui-mq3bc6nx	unmatched	Archived UI Smoke Sender	45.67	\N	6/6/2026	\N	\N	\N	\N	\N	Temporary archived bucket UI smoke row	\N	smoke-archived-ui-message-mq3bc6nx	deleted	deleted_after_archive	2026-06-07 04:59:53.706395+00	2026-06-07 05:00:17.537973+00	2026-06-07 04:59:53.706395+00	local-smoke	2026-06-07 05:00:17.537973+00	admin	Local archived bucket UI smoke cleanup
\.


--
-- Data for Name: feedback_submissions; Type: TABLE DATA; Schema: public; Owner: setu
--

COPY public.feedback_submissions (id, customer_id, submitted_name, submitted_email, submitted_phone, normalized_email, phone_digits, category, rating, message, attachments, source, status, submitted_at, reviewed_at, reviewed_by_username, created_at, updated_at) FROM stdin;
\.


--
-- Data for Name: ingestion_items; Type: TABLE DATA; Schema: public; Owner: setu
--

COPY public.ingestion_items (id, run_id, source_id, page_url, content_hash, change_status, extraction_status, confidence, event_id, summary, error, created_at) FROM stdin;
\.


--
-- Data for Name: ingestion_runs; Type: TABLE DATA; Schema: public; Owner: setu
--

COPY public.ingestion_runs (id, status, mode, started_at, finished_at, pages_checked, pages_changed, events_upserted, expired_purged, low_confidence_count, notes, error) FROM stdin;
\.


--
-- Data for Name: integration_states; Type: TABLE DATA; Schema: public; Owner: setu
--

COPY public.integration_states (integration_key, state_json, updated_at) FROM stdin;
gmail	{"lastSyncAt": "2026-06-05T18:45:46.096Z", "lastSyncSummary": {"trigger": "scheduled", "pendingAdded": 0, "processedCount": 0, "exceptionsAdded": 0}, "autoSyncSettings": {"enabled": true, "updatedAt": "2026-06-07T04:58:01.674Z", "updatedBy": "admin", "intervalMinutes": 5, "startupDelaySeconds": 15}}	2026-06-07 04:58:01.694697+00
\.


--
-- Data for Name: integration_sync_log; Type: TABLE DATA; Schema: public; Owner: setu
--

COPY public.integration_sync_log (id, source, matched, received, error, ran_at) FROM stdin;
\.


--
-- Data for Name: invoice_reward_applications; Type: TABLE DATA; Schema: public; Owner: setu
--

COPY public.invoice_reward_applications (id, invoice_id, reward_id, customer_id, reward_type, amount_applied, applied_by_username, created_at) FROM stdin;
\.


--
-- Data for Name: invoices; Type: TABLE DATA; Schema: public; Owner: setu
--

COPY public.invoices (id, invoice_code, customer_id, delivery_email, service_name, milestone, base_amount, discount_pct, zelle_amount, card_amount, due_date, status, source, created_at, updated_at, referral_bonus_amount) FROM stdin;
due-anjali	500087	anjali-mehta	anjali.mehta@email.com	Authorship	M2	1500.00	5.00	1425.00	1500.00	2026-05-28	draft	schedule	2026-05-29 15:33:18.620986+00	2026-05-29 15:33:18.620986+00	0.00
due-suresh	500078	suresh-iyer	s.iyer@email.com	Judging	M1	950.00	5.05	902.00	950.00	2026-05-28	draft	schedule	2026-05-29 15:33:18.620986+00	2026-05-29 15:33:18.620986+00	0.00
due-vikram	500090	vikram-patel	v.patel@email.com	Full profile	M3	2000.00	5.00	1900.00	2000.00	2026-05-28	draft	schedule	2026-05-29 15:33:18.620986+00	2026-05-29 15:33:18.620986+00	0.00
inv-anjali-open	500086	anjali-mehta	anjali.mehta@email.com	Authorship	M1	1500.00	5.00	1425.00	1500.00	2026-05-12	sent	schedule	2026-05-29 15:33:18.620986+00	2026-05-29 15:33:18.620986+00	0.00
inv-priya-open	500061	priya-sharma	priya.s@email.com	Media package	M1	1500.00	5.00	1425.00	1500.00	2026-05-10	sent	schedule	2026-05-29 15:33:18.620986+00	2026-05-29 15:33:18.620986+00	0.00
inv-rohan-open	500042	rohan-sharma	rohan.sharma@gmail.com	Authorship	M1	1500.00	5.00	1425.00	1500.00	2026-05-09	sent	schedule	2026-05-29 15:33:18.620986+00	2026-05-29 15:33:18.620986+00	0.00
inv-rahul-open	500058	rahul-kapoor	r.kapoor@email.com	Judging	M1	1800.00	5.00	1710.00	1800.00	2026-05-13	sent	schedule	2026-05-29 15:33:18.620986+00	2026-05-29 15:33:18.620986+00	0.00
inv-karthik-overdue	500033	karthik-nair	k.nair@email.com	Full profile	M2	1474.00	5.00	1400.00	1474.00	2026-04-21	overdue	schedule	2026-05-29 15:33:18.620986+00	2026-05-29 15:33:18.620986+00	0.00
inv-3d32674e-a01f-4b2b-bd8b-a88f8f86d642	500091	customer-400ba8fd-84e6-4118-b4e2-e7544332f72c	maya.chen@example.com	Authorship	Installment 1 - Authorship kickoff -	1200.00	0.00	1200.00	1200.00	2026-06-15	draft	contract	2026-05-31 12:05:57.923234+00	2026-05-31 12:05:57.923234+00	0.00
inv-716b0104-e6d3-4a86-8e3b-e423b16db5b0	500092	customer-400ba8fd-84e6-4118-b4e2-e7544332f72c	maya.chen@example.com	Contributions	Installment 2 - Contributions package -	1400.00	0.00	1400.00	1400.00	2026-07-15	draft	contract	2026-05-31 12:05:57.923234+00	2026-05-31 12:05:57.923234+00	0.00
inv-5af9cea2-ee8e-44aa-b01d-446ba9bb8503	500093	customer-400ba8fd-84e6-4118-b4e2-e7544332f72c	maya.chen@example.com	Media package	Installment 3 - Media package -	1000.00	0.00	1000.00	1000.00	2026-08-15	draft	contract	2026-05-31 12:05:57.923234+00	2026-05-31 12:05:57.923234+00	0.00
inv-3d1d8b7a-aafd-480a-b427-27546032fdb4	500094	customer-03865fec-d57c-4bff-b930-154eacb1c8b7	nina.rao@example.com	Authorship	Installment 1 - Authorship kickoff	1700.00	0.00	1700.00	1700.00	2026-06-10	draft	contract	2026-05-31 12:18:33.283114+00	2026-05-31 12:18:33.283114+00	0.00
inv-8f429839-b954-46cf-b711-ecf76d98edfa	500095	customer-03865fec-d57c-4bff-b930-154eacb1c8b7	nina.rao@example.com	Media package	Installment 2 - Media package drafting	1400.00	0.00	1400.00	1400.00	2026-07-10	draft	contract	2026-05-31 12:18:33.283114+00	2026-05-31 12:18:33.283114+00	0.00
inv-09223b97-b43b-42a5-bda8-b816b4317cad	500096	customer-03865fec-d57c-4bff-b930-154eacb1c8b7	nina.rao@example.com	Media package	Installment 3 - Media package filing	1100.00	0.00	1100.00	1100.00	2026-08-10	draft	contract	2026-05-31 12:18:33.283114+00	2026-05-31 12:18:33.283114+00	0.00
inv-e3153ccd-da99-41fb-8333-adcab821ba7d	500097	customer-1e7067a6-75ec-42c2-8720-038f788c7912	arjun.das@example.com	Authorship	Installment 1 - Authorship kickoff	1700.00	0.00	1700.00	1700.00	2026-06-14	draft	contract	2026-05-31 12:21:04.533809+00	2026-05-31 12:21:04.533809+00	0.00
inv-5df56ca1-ac85-472b-8690-f4555916e5e2	500098	customer-1e7067a6-75ec-42c2-8720-038f788c7912	arjun.das@example.com	Media package	Installment 2 - Media package drafting	1400.00	0.00	1400.00	1400.00	2026-07-14	draft	contract	2026-05-31 12:21:04.533809+00	2026-05-31 12:21:04.533809+00	0.00
inv-4bc85dd0-9d21-4721-8572-253722be93e2	500099	customer-1e7067a6-75ec-42c2-8720-038f788c7912	arjun.das@example.com	Media package	Installment 3 - Media package filing	1100.00	0.00	1100.00	1100.00	2026-08-14	draft	contract	2026-05-31 12:21:04.533809+00	2026-05-31 12:21:04.533809+00	0.00
inv-3167e0b9-c143-4dcf-8e46-19ff6142f1ea	500100	customer-c4be8b50-a8f0-42c5-af55-3ce32d72bcf3	contract-template-qa-1780233628730@example.com	Drafting & filing	Initiation fee	1000.00	0.00	1000.00	1000.00	2025-03-13	draft	contract	2026-05-31 13:20:28.865495+00	2026-05-31 13:20:28.865495+00	0.00
inv-34bf5ca6-fec2-4e84-a3ab-f0d2ae018645	500101	customer-c4be8b50-a8f0-42c5-af55-3ce32d72bcf3	contract-template-qa-1780233628730@example.com	Drafting & filing	Installment 1	3500.00	0.00	3500.00	3500.00	2025-03-13	draft	contract	2026-05-31 13:20:28.865495+00	2026-05-31 13:20:28.865495+00	0.00
inv-d85bf635-799b-464b-b4d4-566c4fdf8010	500102	customer-c4be8b50-a8f0-42c5-af55-3ce32d72bcf3	contract-template-qa-1780233628730@example.com	Drafting & filing	Final installment	3500.00	0.00	3500.00	3500.00	2025-03-13	draft	contract	2026-05-31 13:20:28.865495+00	2026-05-31 13:20:28.865495+00	0.00
inv-77666ee7-377f-4e85-8a39-7fa6caf3d441	500103	customer-c4be8b50-a8f0-42c5-af55-3ce32d72bcf3	contract-template-qa-1780233628730@example.com	Drafting & filing	Administrative fee	500.00	0.00	500.00	500.00	2025-03-13	draft	contract	2026-05-31 13:20:28.865495+00	2026-05-31 13:20:28.865495+00	0.00
inv-59b7ce85-8009-44a7-9fcd-3a3dc45bc0ce	500104	customer-c4be8b50-a8f0-42c5-af55-3ce32d72bcf3	contract-template-qa-1780233628730@example.com	LOR package	LOR package fee	1499.00	0.00	1499.00	1499.00	2025-11-27	draft	contract	2026-05-31 13:20:28.865495+00	2026-05-31 13:20:28.865495+00	0.00
\.


--
-- Data for Name: media_assignment_events; Type: TABLE DATA; Schema: public; Owner: setu
--

COPY public.media_assignment_events (id, assignment_id, actor_type, actor_id, kind, from_status, to_status, note, created_at) FROM stdin;
mae_aa1054244b0d4eeb	med_7a44d194ab1041b9	discover_admin	admin@discover.local	assigned	\N	assigned	Assigned to Media Writer One	2026-06-08 11:42:08.851042+00
mae_d8b0037d76bf4a5b	med_7a44d194ab1041b9	discover_admin	admin@discover.local	edited	assigned	assigned	article_title: API regression article 1780918928790 -> API regression article 1780918928790 edited; due_date: Wed Jul 15 2026 00:00:00 GMT-0500 (Central Daylight Time) -> 2026-07-20	2026-06-08 11:42:08.86328+00
mae_b45fe4b1130d459e	med_1dd10be037e84f8a	discover_admin	admin@discover.local	assigned	\N	assigned	Assigned to Media Writer One	2026-06-08 11:43:11.286569+00
mae_57d02e08c83e459c	med_1dd10be037e84f8a	discover_admin	admin@discover.local	edited	assigned	assigned	article_title: API regression article 1780918991228 -> API regression article 1780918991228 edited; due_date: Wed Jul 15 2026 00:00:00 GMT-0500 (Central Daylight Time) -> 2026-07-20	2026-06-08 11:43:11.298246+00
mae_2cfaa5c2b35d40f1	med_1dd10be037e84f8a	media	medusr_writer1	started	assigned	active	\N	2026-06-08 11:43:11.34415+00
mae_92dba11c70b04da6	med_1dd10be037e84f8a	media	medusr_writer1	draft_saved	active	active	Draft v1	2026-06-08 11:43:11.352771+00
mae_220f139ed74c4384	med_1dd10be037e84f8a	media	medusr_writer1	submitted	active	submitted	Submitted for publication review	2026-06-08 11:43:11.371289+00
mae_bd68f2b479184c14	med_1dd10be037e84f8a	discover_admin	admin@discover.local	published	submitted	published	Published by Setu Review: https://example.com/live-article	2026-06-08 11:43:11.379866+00
mae_dc4b355067164498	med_1dd10be037e84f8a	discover_admin	admin@discover.local	closed	published	closed	Delivered to client record	2026-06-08 11:43:11.387001+00
mae_fbb47ebc1c6a4299	med_ab6ee6a1f66644b8	discover_admin	admin@discover.local	assigned	\N	assigned	Assigned to Media Writer One	2026-06-08 11:43:11.392595+00
mae_7e637c78d0534942	med_ab6ee6a1f66644b8	discover_admin	admin@discover.local	reassigned	assigned	assigned	media_user_id: medusr_writer1 -> medusr_writer2	2026-06-08 11:43:11.400611+00
mae_d9646d8ef9e7463e	med_cae848b94d984cb6	discover_admin	admin@discover.local	assigned	\N	assigned	Assigned to Media Writer One	2026-06-08 11:47:39.331015+00
mae_973ca38364054522	med_cae848b94d984cb6	discover_admin	admin@discover.local	edited	assigned	assigned	article_title: Regression 1780919259291 -> Regression 1780919259291 edited; due_date: Wed Jul 15 2026 00:00:00 GMT-0500 (Central Daylight Time) -> 2026-07-20	2026-06-08 11:47:39.340862+00
mae_47b40af7884e4400	med_cae848b94d984cb6	media	medusr_writer1	started	assigned	active	\N	2026-06-08 11:47:39.387122+00
mae_2db0343acc7a46cf	med_cae848b94d984cb6	media	medusr_writer1	draft_saved	active	active	Draft	2026-06-08 11:47:39.393987+00
mae_14fe999b5caf40b3	med_cae848b94d984cb6	media	medusr_writer1	submitted	active	submitted	Ready	2026-06-08 11:47:39.400366+00
mae_d57b6a83d92f41b5	med_cae848b94d984cb6	discover_admin	admin@discover.local	published	submitted	published	Published by Setu Review: https://example.com/live	2026-06-08 11:47:39.407338+00
mae_8838517a7b334de3	med_cae848b94d984cb6	discover_admin	admin@discover.local	closed	published	closed	Delivered	2026-06-08 11:47:39.413322+00
mae_c513ee70c7dc4d00	med_8f3cf3615ffb4a69	discover_admin	admin@discover.local	assigned	\N	assigned	Assigned to Media Writer One	2026-06-08 11:47:39.419108+00
mae_7d09ff485a384702	med_8f3cf3615ffb4a69	discover_admin	admin@discover.local	reassigned	assigned	assigned	media_user_id: medusr_writer1 -> medusr_writer2	2026-06-08 11:47:39.425929+00
\.


--
-- Data for Name: media_assignments; Type: TABLE DATA; Schema: public; Owner: setu
--

COPY public.media_assignments (id, code, discover_client_id, client_display_name, media_user_id, article_title, eb1a_criterion, brief, assigned_by, assigned_at, due_date, status, publisher_name, published_url, published_at, delivered_at, closed_reason, created_at, updated_at) FROM stdin;
med_7a44d194ab1041b9	MED-2026-000001	cli_anika	Anika Rao	medusr_writer1	API regression article 1780918928790 edited	published_material	Establish published material coverage for EB-1A evidence without finance data.	admin@discover.local	2026-06-08 11:42:08.851042+00	2026-07-20	assigned	\N	\N	\N	\N	\N	2026-06-08 11:42:08.851042+00	2026-06-08 11:42:08.86328+00
med_1dd10be037e84f8a	MED-2026-000002	cli_anika	Anika Rao	medusr_writer1	API regression article 1780918991228 edited	published_material	Establish published material coverage for EB-1A evidence without finance data.	admin@discover.local	2026-06-08 11:43:11.286569+00	2026-07-20	closed	Setu Review	https://example.com/live-article	2026-07-22 00:00:00+00	2026-06-08 11:43:11.387001+00	Delivered to client record	2026-06-08 11:43:11.286569+00	2026-06-08 11:43:11.387001+00
med_ab6ee6a1f66644b8	MED-2026-000003	cli_anika	Anika Rao	medusr_writer2	Reassign regression 1780918991338	published_material	Establish published material coverage for EB-1A evidence without finance data.	admin@discover.local	2026-06-08 11:43:11.392595+00	2026-07-15	assigned	\N	\N	\N	\N	\N	2026-06-08 11:43:11.392595+00	2026-06-08 11:43:11.400611+00
med_cae848b94d984cb6	MED-2026-000004	cli_anika	Anika Rao	medusr_writer1	Regression 1780919259291 edited	published_material	Privacy-safe media brief.	admin@discover.local	2026-06-08 11:47:39.331015+00	2026-07-20	closed	Setu Review	https://example.com/live	2026-07-22 00:00:00+00	2026-06-08 11:47:39.413322+00	Delivered	2026-06-08 11:47:39.331015+00	2026-06-08 11:47:39.413322+00
med_8f3cf3615ffb4a69	MED-2026-000005	cli_anika	Anika Rao	medusr_writer2	Reassign 1780919259380	authorship	Reassignment test.	admin@discover.local	2026-06-08 11:47:39.419108+00	2026-08-01	assigned	\N	\N	\N	\N	\N	2026-06-08 11:47:39.419108+00	2026-06-08 11:47:39.425929+00
\.


--
-- Data for Name: media_sessions; Type: TABLE DATA; Schema: public; Owner: setu
--

COPY public.media_sessions (id, media_user_id, expires_at, created_at) FROM stdin;
mses_b384166f4a874789	medusr_writer1	2026-06-22 11:43:11.334217+00	2026-06-08 11:43:11.334217+00
mses_db53770e96444975	medusr_writer2	2026-06-22 11:43:11.43483+00	2026-06-08 11:43:11.43483+00
mses_4fcc859e647e4f99	medusr_writer1	2026-06-22 11:43:58.808888+00	2026-06-08 11:43:58.808888+00
mses_2584497ed95743ea	medusr_writer1	2026-06-22 11:47:39.376778+00	2026-06-08 11:47:39.376778+00
mses_6b719cb016914cb4	medusr_writer2	2026-06-22 11:47:39.463236+00	2026-06-08 11:47:39.463236+00
mses_b6c61c265d36433d	medusr_writer1	2026-06-22 11:49:07.366833+00	2026-06-08 11:49:07.366833+00
mses_fe4a7615fa074e46	medusr_writer1	2026-06-22 12:34:45.128509+00	2026-06-08 12:34:45.128509+00
mses_aaca04c8ef8f402e	medusr_writer1	2026-06-22 12:43:54.374524+00	2026-06-08 12:43:54.374524+00
\.


--
-- Data for Name: media_users; Type: TABLE DATA; Schema: public; Owner: setu
--

COPY public.media_users (id, email, password_hash, display_name, role, active, created_at) FROM stdin;
medusr_writer1	writer1@media.local	d69a7261963e0cf17f17fdbeb25fe56d:ac3583e385e7a23240efd66e4035ca96aea8b3c3fa908c662472191ba643b95e74f8912fa86b41e19f828f8be621723d14474a4b7bf119ed2198385545088720	Media Writer One	media	t	2026-06-08 11:41:09.285724+00
medusr_writer2	writer2@media.local	2ef5f8df2ec2fd375f4319b9fd0e31de:4f05e2cb3b5075e915b135e01c8d259b60c6a2e44c0be68585377c86c64208425f6b5f16524911b844b5f2cacfd931887fd995e5b2aa2747e463c039345690e0	Media Writer Two	media	t	2026-06-08 11:41:09.312635+00
\.


--
-- Data for Name: media_work_log; Type: TABLE DATA; Schema: public; Owner: setu
--

COPY public.media_work_log (id, assignment_id, media_user_id, entry_type, title, body, draft_url, created_at) FROM stdin;
mwl_101cfa52fca8434e	med_1dd10be037e84f8a	medusr_writer1	draft	Draft v1	Draft body	https://example.com/draft	2026-06-08 11:43:11.352771+00
mwl_1009a26c7d884587	med_cae848b94d984cb6	medusr_writer1	draft	Draft	Body	https://example.com/draft	2026-06-08 11:47:39.393987+00
\.


--
-- Data for Name: other_expenses; Type: TABLE DATA; Schema: public; Owner: setu
--

COPY public.other_expenses (id, expense_code, expense_direction, category, vendor_or_source, amount, currency, expense_date, status, region, department, payment_method, memo, receipt_reference, recorded_by_username, created_at, updated_at) FROM stdin;
other-exp-laptops-2026-05	EXP-2026-000001	paid	Equipment - laptops	Apple Business	4800.00	USD	2026-05-20	paid	US	Operations	card	MacBook purchases for new sales hires	REC-LAP-2026-05	seed	2026-06-07 06:15:51.092064+00	2026-06-07 06:15:51.092064+00
other-exp-rent-2026-06	EXP-2026-000002	paid	Facility rent / lease	Austin Office Lease	3200.00	USD	2026-06-01	paid	US	Operations	ach	June shared office rent	REC-RENT-2026-06	seed	2026-06-07 06:15:51.092064+00	2026-06-07 06:15:51.092064+00
other-exp-refund-2026-06	EXP-2026-000003	received	Vendor refund	Equipment vendor refund	250.00	USD	2026-06-03	received	US	Operations	ach	Partial accessory refund received	REC-REFUND-2026-06	seed	2026-06-07 06:15:51.092064+00	2026-06-07 06:15:51.092064+00
other-exp-e9fbe116-5f25-4c28-b9d5-a1f3e2601ef7	EXP-2026-000004	paid	Laptop / equipment	Apple Test Vendor	1299.99	USD	2026-06-07	paid	India	Sales	card	Fabricated laptop expense test	RCPT-1780818152596	admin	2026-06-07 07:42:32.625255+00	2026-06-07 07:42:32.625255+00
\.


--
-- Data for Name: payments; Type: TABLE DATA; Schema: public; Owner: setu
--

COPY public.payments (id, customer_id, invoice_id, customer_name, sender_name_raw, sender_email, sender_phone_last4, amount_received, matched_signals, score, source_message_id, subject, date_label, raw_text, received_at, review_status, created_at, updated_at, source_provider, source_thread_id, message_from_email, message_to_email, message_date_header, transaction_date, transaction_reference, memo, parsed_payload, match_status, match_summary, review_notes, applied_at, receipt_sent_to_email, receipt_sent_at, duplicate_of_payment_id, duplicate_override_accepted_at, duplicate_override_accepted_by) FROM stdin;
pay-19e74deac611b59e	customer-792a5a1c-b540-4879-bbbb-bec0da54bbeb	\N	Karthik Pamaraju	KARTHIK PAMARAJU	\N	\N	16.20	{name}	50	19e74deac611b59e	Fwd: You received money with Zelle®	May 25	Fwd: You received money with Zelle®\n---------- Forwarded message ---------\r\nFrom: Chase <no.reply.alerts@chase.com>\r\nDate: Mon, May 25, 2026 at 11:13 PM\r\nSubject: You received money with Zelle®\r\nTo: <lohith710@gmail.com>\r\n\r\n\r\n[image: Chase Logo]\r\nZelle® payment\r\nKARTHIK PAMARAJU sent you money\r\nHere are the details:\r\nAmount $16.20\r\nSent on May 26, 2026\r\nTransaction number 29358007012\r\nMemo camping\r\nKARTHIK PAMARAJU is registered with a Zelle® member bank that supports\r\npayments in real time, so your money will usually be available in a few\r\nmoments.\r\nGo to Zelle® <https://www.chase.com/personal/quickpay/login-quickpay>\r\nQuestions? Visit chase.com/Zelle <https://www.chase.com/zelle> or contact\r\nus at 1-800-935-9935.\r\nSecurely access your accounts in the Chase Mobile® app\r\n<https://www.chase.com/digital/mobile-banking> or at chase.com\r\n<https://secure.chase.com/web/auth/nav?navKey=requestDashboard>.\r\nAbout this message\r\n\r\nThe Chase Mobile® app is available for select mobile devices. Message and\r\ndata rates may apply.\r\n\r\nThis service email gives you updates and information about your Chase\r\nrelationship.\r\n\r\nChase cannot guarantee the delivery of alerts and notifications. Wireless\r\nor internet service provider outages or other circumstances could delay\r\nthem. You can always check chase.com or the Chase Mobile app for the status\r\nof your accounts including your latest account balances and transaction\r\ndetails.\r\n\r\nTo protect your personal information, please don't reply to this message.\r\nChase won't ask for confidential information in an email.\r\n\r\nIf you have concerns about the authenticity of this message or have\r\nquestions about your account visit chase.com/CustomerService\r\n<https://www.chase.com/digital/customer-service> for ways to contact us.\r\n\r\nYour privacy is important to us. See our online Security Center\r\n<https://www.chase.com/digital/resources/privacy-security> to learn how to\r\nprotect your information.\r\n\r\n© 2026 JPMorgan Chase & Co.\n---------- Forwarded message --------- From: Chase &lt;no.reply.alerts@chase.com&gt; Date: Mon, May 25, 2026 at 11:13 PM Subject: You received money with Zelle® To: &lt;lohith710@gmail.com&gt; Zelle®	2026-05-29 17:53:16+00	confirmed	2026-05-29 18:58:30.202064+00	2026-05-29 20:08:33.463147+00	gmail	19e74deac611b59e	lohith710@gmail.com	zelle.eb1a@gmail.com	Fri, 29 May 2026 12:53:16 -0500	2026-05-26	29358007012	camping	{"memo": "camping", "snippet": "---------- Forwarded message --------- From: Chase &lt;no.reply.alerts@chase.com&gt; Date: Mon, May 25, 2026 at 11:13 PM Subject: You received money with Zelle® To: &lt;lohith710@gmail.com&gt; Zelle®", "subject": "Fwd: You received money with Zelle®", "provider": "gmail", "messageTo": {"name": "zelle.eb1a@gmail.com", "email": "zelle.eb1a@gmail.com"}, "messageFrom": {"name": "Lohith Deshpande", "email": "lohith710@gmail.com"}, "senderEmail": null, "senderNameRaw": "KARTHIK PAMARAJU", "amountReceived": 16.2, "transactionDate": "2026-05-26", "senderPhoneLast4": null, "transactionReference": "29358007012"}	applied	100009 · name · score 50 · No invoice matched yet	\N	2026-05-29 19:29:11.580153+00	lohith.deshpande@gmail.com	2026-05-29 20:08:33.463147+00	\N	\N	\N
pay-19e754cde7d45ac0	customer-792a5a1c-b540-4879-bbbb-bec0da54bbeb	\N	Karthik Pamaraju	KARTHIK PAMARAJU	\N	\N	22.00	{name}	50	19e754cde7d45ac0	Fwd: You received money with Zelle®	Jul 9	Fwd: You received money with Zelle®\n---------- Forwarded message ---------\r\nFrom: Chase <no.reply.alerts@chase.com>\r\nDate: Thu, Jul 10, 2025 at 11:55 AM\r\nSubject: You received money with Zelle®\r\nTo: <lohith710@gmail.com>\r\n\r\n\r\n[image: Chase Logo]\r\nZelle® payment\r\nKARTHIK PAMARAJU sent you money\r\nHere are the details:\r\nAmount $22.00\r\nSent on Jul 10, 2025\r\nTransaction number 25434199826\r\nMemo Sid's farewell\r\nKARTHIK PAMARAJU is registered with a Zelle® member bank that supports\r\npayments in real time, so your money will usually be available in a few\r\nmoments.\r\nGo to Zelle® <https://www.chase.com/personal/quickpay/login-quickpay>\r\nQuestions? Visit chase.com/Zelle <https://www.chase.com/zelle> or contact\r\nus at 1-800-935-9935.\r\nSecurely access your accounts in the Chase Mobile® app\r\n<https://www.chase.com/digital/mobile-banking> or at chase.com\r\n<https://secure.chase.com/web/auth/nav?navKey=requestDashboard>.\r\nAbout this message\r\n\r\nThe Chase Mobile® app is available for select mobile devices. Message and\r\ndata rates may apply.\r\n\r\nThis service email gives you updates and information about your Chase\r\nrelationship.\r\n\r\nChase cannot guarantee the delivery of alerts and notifications. Wireless\r\nor internet service provider outages or other circumstances could delay\r\nthem. You can always check chase.com or the Chase Mobile app for the status\r\nof your accounts including your latest account balances and transaction\r\ndetails.\r\n\r\nTo protect your personal information, please don't reply to this message.\r\nChase won't ask for confidential information in an email.\r\n\r\nIf you have concerns about the authenticity of this message or have\r\nquestions about your account visit chase.com/CustomerService\r\n<https://www.chase.com/digital/customer-service> for ways to contact us.\r\n\r\nYour privacy is important to us. See our online Security Center\r\n<https://www.chase.com/digital/resources/privacy-security> to learn how to\r\nprotect your information.\r\n\r\n© 2025 JPMorgan Chase & Co.\n---------- Forwarded message --------- From: Chase &lt;no.reply.alerts@chase.com&gt; Date: Thu, Jul 10, 2025 at 11:55 AM Subject: You received money with Zelle® To: &lt;lohith710@gmail.com&gt; Zelle®	2026-05-29 19:53:39+00	confirmed	2026-05-29 19:53:58.403087+00	2026-06-07 04:30:54.834097+00	gmail	19e754cde7d45ac0	lohith710@gmail.com	zelle.eb1a@gmail.com	Fri, 29 May 2026 14:53:39 -0500	2025-07-10	25434199826	Sid's farewell	{"memo": "Sid's farewell", "snippet": "---------- Forwarded message --------- From: Chase &lt;no.reply.alerts@chase.com&gt; Date: Thu, Jul 10, 2025 at 11:55 AM Subject: You received money with Zelle® To: &lt;lohith710@gmail.com&gt; Zelle®", "subject": "Fwd: You received money with Zelle®", "provider": "gmail", "messageTo": {"name": "zelle.eb1a@gmail.com", "email": "zelle.eb1a@gmail.com"}, "messageFrom": {"name": "Lohith Deshpande", "email": "lohith710@gmail.com"}, "senderEmail": null, "senderNameRaw": "KARTHIK PAMARAJU", "amountReceived": 22, "transactionDate": "2025-07-10", "senderPhoneLast4": null, "transactionReference": "25434199826"}	applied	100009 · name · score 50 · No invoice matched yet	\N	2026-05-29 19:54:10.116668+00	lohith.deshpande@gmail.com	2026-06-07 04:30:54.834097+00	\N	\N	\N
pay-19e7526c8b18b5a1	customer-792a5a1c-b540-4879-bbbb-bec0da54bbeb	\N	Karthik Pamaraju	KARTHIK PAMARAJU	\N	\N	15.00	{name}	50	19e7526c8b18b5a1	Fwd: You received money with Zelle®	May 6	Fwd: You received money with Zelle®\n---------- Forwarded message ---------\r\nFrom: Chase <no.reply.alerts@chase.com>\r\nDate: Thu, May 7, 2026 at 7:00 AM\r\nSubject: You received money with Zelle®\r\nTo: <lohith710@gmail.com>\r\n\r\n\r\n[image: Chase Logo]\r\nZelle® payment\r\nKARTHIK PAMARAJU sent you money\r\nHere are the details:\r\nAmount $15.00\r\nSent on May 07, 2026\r\nTransaction number 29122698607\r\nMemo camp\r\nKARTHIK PAMARAJU is registered with a Zelle® member bank that supports\r\npayments in real time, so your money will usually be available in a few\r\nmoments.\r\nGo to Zelle® <https://www.chase.com/personal/quickpay/login-quickpay>\r\nQuestions? Visit chase.com/Zelle <https://www.chase.com/zelle> or contact\r\nus at 1-800-935-9935.\r\nSecurely access your accounts in the Chase Mobile® app\r\n<https://www.chase.com/digital/mobile-banking> or at chase.com\r\n<https://secure.chase.com/web/auth/nav?navKey=requestDashboard>.\r\nAbout this message\r\n\r\nThe Chase Mobile® app is available for select mobile devices. Message and\r\ndata rates may apply.\r\n\r\nThis service email gives you updates and information about your Chase\r\nrelationship.\r\n\r\nChase cannot guarantee the delivery of alerts and notifications. Wireless\r\nor internet service provider outages or other circumstances could delay\r\nthem. You can always check chase.com or the Chase Mobile app for the status\r\nof your accounts including your latest account balances and transaction\r\ndetails.\r\n\r\nTo protect your personal information, please don't reply to this message.\r\nChase won't ask for confidential information in an email.\r\n\r\nIf you have concerns about the authenticity of this message or have\r\nquestions about your account visit chase.com/CustomerService\r\n<https://www.chase.com/digital/customer-service> for ways to contact us.\r\n\r\nYour privacy is important to us. See our online Security Center\r\n<https://www.chase.com/digital/resources/privacy-security> to learn how to\r\nprotect your information.\r\n\r\n© 2026 JPMorgan Chase & Co.\n---------- Forwarded message --------- From: Chase &lt;no.reply.alerts@chase.com&gt; Date: Thu, May 7, 2026 at 7:00 AM Subject: You received money with Zelle® To: &lt;lohith710@gmail.com&gt; Zelle®	2026-05-29 19:12:03+00	confirmed	2026-05-29 19:14:38.753101+00	2026-05-29 20:54:53.448998+00	gmail	19e7526c8b18b5a1	lohith710@gmail.com	zelle.eb1a@gmail.com	Fri, 29 May 2026 14:12:03 -0500	2026-05-07	29122698607	camp	{"memo": "camp", "snippet": "---------- Forwarded message --------- From: Chase &lt;no.reply.alerts@chase.com&gt; Date: Thu, May 7, 2026 at 7:00 AM Subject: You received money with Zelle® To: &lt;lohith710@gmail.com&gt; Zelle®", "subject": "Fwd: You received money with Zelle®", "provider": "gmail", "messageTo": {"name": "zelle.eb1a@gmail.com", "email": "zelle.eb1a@gmail.com"}, "messageFrom": {"name": "Lohith Deshpande", "email": "lohith710@gmail.com"}, "senderEmail": null, "senderNameRaw": "KARTHIK PAMARAJU", "amountReceived": 15, "transactionDate": "2026-05-07", "senderPhoneLast4": null, "transactionReference": "29122698607"}	applied	100009 · name · score 50 · No invoice matched yet	\N	2026-05-29 20:54:48.150652+00	lohith.deshpande@gmail.com	2026-05-29 20:54:53.448998+00	\N	\N	\N
pay-19e75ee458926374	customer-792a5a1c-b540-4879-bbbb-bec0da54bbeb	\N	Karthik Pamaraju	KARTHIK P	\N	\N	225.00	{manual_selection}	100	19e75ee458926374	Fwd: You received money with Zelle®	May 16	Fwd: You received money with Zelle®\n---------- Forwarded message ---------\r\nFrom: Chase <no.reply.alerts@chase.com>\r\nDate: Thu, May 7, 2026 at 7:00 AM\r\nSubject: You received money with Zelle®\r\nTo: <lohith710@gmail.com>\r\n\r\n\r\n[image: Chase Logo]\r\nZelle® payment\r\nKARTHIK P sent you money\r\nHere are the details:\r\nAmount $225.00\r\nSent on May 17, 2026\r\nTransaction number 29122698612\r\nMemo PROFILE 1\r\nKARTHIK P is registered with a Zelle® member bank that supports payments in\r\nreal time, so your money will usually be available in a few moments.\r\nGo to Zelle® <https://www.chase.com/personal/quickpay/login-quickpay>\r\nQuestions? Visit chase.com/Zelle <https://www.chase.com/zelle> or contact\r\nus at 1-800-935-9935.\r\nSecurely access your accounts in the Chase Mobile® app\r\n<https://www.chase.com/digital/mobile-banking> or at chase.com\r\n<https://secure.chase.com/web/auth/nav?navKey=requestDashboard>.\r\nAbout this message\r\n\r\nThe Chase Mobile® app is available for select mobile devices. Message and\r\ndata rates may apply.\r\n\r\nThis service email gives you updates and information about your Chase\r\nrelationship.\r\n\r\nChase cannot guarantee the delivery of alerts and notifications. Wireless\r\nor internet service provider outages or other circumstances could delay\r\nthem. You can always check chase.com or the Chase Mobile app for the status\r\nof your accounts including your latest account balances and transaction\r\ndetails.\r\n\r\nTo protect your personal information, please don't reply to this message.\r\nChase won't ask for confidential information in an email.\r\n\r\nIf you have concerns about the authenticity of this message or have\r\nquestions about your account visit chase.com/CustomerService\r\n<https://www.chase.com/digital/customer-service> for ways to contact us.\r\n\r\nYour privacy is important to us. See our online Security Center\r\n<https://www.chase.com/digital/resources/privacy-security> to learn how to\r\nprotect your information.\r\n\r\n© 2026 JPMorgan Chase & Co.\n---------- Forwarded message --------- From: Chase &lt;no.reply.alerts@chase.com&gt; Date: Thu, May 7, 2026 at 7:00 AM Subject: You received money with Zelle® To: &lt;lohith710@gmail.com&gt; Zelle®	2026-05-29 22:49:56+00	confirmed	2026-05-29 22:50:25.491495+00	2026-06-07 04:30:42.408378+00	gmail	19e7526c8b18b5a1	lohith710@gmail.com	zelle.eb1a@gmail.com	Fri, 29 May 2026 17:49:56 -0500	2026-05-17	29122698612	PROFILE 1	{"memo": "PROFILE 1", "snippet": "---------- Forwarded message --------- From: Chase &lt;no.reply.alerts@chase.com&gt; Date: Thu, May 7, 2026 at 7:00 AM Subject: You received money with Zelle® To: &lt;lohith710@gmail.com&gt; Zelle®", "subject": "Fwd: You received money with Zelle®", "provider": "gmail", "messageTo": {"name": "zelle.eb1a@gmail.com", "email": "zelle.eb1a@gmail.com"}, "messageFrom": {"name": "Lohith Deshpande", "email": "lohith710@gmail.com"}, "senderEmail": null, "senderNameRaw": "KARTHIK P", "amountReceived": 225, "transactionDate": "2026-05-17", "senderPhoneLast4": null, "transactionReference": "29122698612"}	applied	Customer selected manually. Review and apply the transaction.	\N	2026-05-29 23:04:05.415649+00	lohith.deshpande@gmail.com	2026-06-07 04:30:42.408378+00	\N	\N	\N
pay-19e74df00f704c52	customer-0d6ba0a0-aa6d-48e3-8eca-2552d6fe4f70	\N	Sandeep K Singh	SANDEEP K SINGH	\N	\N	120.00	{name}	50	19e74df00f704c52	Fwd: You received money with Zelle®	May 10	Fwd: You received money with Zelle®\n---------- Forwarded message ---------\r\nFrom: Chase <no.reply.alerts@chase.com>\r\nDate: Mon, May 11, 2026 at 7:11 PM\r\nSubject: You received money with Zelle®\r\nTo: <lohith710@gmail.com>\r\n\r\n\r\n[image: Chase Logo]\r\nZelle® payment\r\nSANDEEP K SINGH sent you money\r\nHere are the details:\r\nAmount $120.00\r\nSent on May 11, 2026\r\nTransaction number 29182954384\r\nMemo Dinner and Camp site\r\nSANDEEP K SINGH is registered with a Zelle® member bank that supports\r\npayments in real time, so your money will usually be available in a few\r\nmoments.\r\nGo to Zelle® <https://www.chase.com/personal/quickpay/login-quickpay>\r\nQuestions? Visit chase.com/Zelle <https://www.chase.com/zelle> or contact\r\nus at 1-800-935-9935.\r\nSecurely access your accounts in the Chase Mobile® app\r\n<https://www.chase.com/digital/mobile-banking> or at chase.com\r\n<https://secure.chase.com/web/auth/nav?navKey=requestDashboard>.\r\nAbout this message\r\n\r\nThe Chase Mobile® app is available for select mobile devices. Message and\r\ndata rates may apply.\r\n\r\nThis service email gives you updates and information about your Chase\r\nrelationship.\r\n\r\nChase cannot guarantee the delivery of alerts and notifications. Wireless\r\nor internet service provider outages or other circumstances could delay\r\nthem. You can always check chase.com or the Chase Mobile app for the status\r\nof your accounts including your latest account balances and transaction\r\ndetails.\r\n\r\nTo protect your personal information, please don't reply to this message.\r\nChase won't ask for confidential information in an email.\r\n\r\nIf you have concerns about the authenticity of this message or have\r\nquestions about your account visit chase.com/CustomerService\r\n<https://www.chase.com/digital/customer-service> for ways to contact us.\r\n\r\nYour privacy is important to us. See our online Security Center\r\n<https://www.chase.com/digital/resources/privacy-security> to learn how to\r\nprotect your information.\r\n\r\n© 2026 JPMorgan Chase & Co.\n---------- Forwarded message --------- From: Chase &lt;no.reply.alerts@chase.com&gt; Date: Mon, May 11, 2026 at 7:11 PM Subject: You received money with Zelle® To: &lt;lohith710@gmail.com&gt; Zelle®	2026-05-29 17:53:39+00	pending	2026-05-29 18:58:30.202064+00	2026-05-31 20:46:13.722019+00	gmail	19e74df00f704c52	lohith710@gmail.com	zelle.eb1a@gmail.com	Fri, 29 May 2026 12:53:39 -0500	2026-05-11	29182954384	Dinner and Camp site	{"memo": "Dinner and Camp site", "snippet": "---------- Forwarded message --------- From: Chase &lt;no.reply.alerts@chase.com&gt; Date: Mon, May 11, 2026 at 7:11 PM Subject: You received money with Zelle® To: &lt;lohith710@gmail.com&gt; Zelle®", "subject": "Fwd: You received money with Zelle®", "provider": "gmail", "messageTo": {"name": "zelle.eb1a@gmail.com", "email": "zelle.eb1a@gmail.com"}, "messageFrom": {"name": "Lohith Deshpande", "email": "lohith710@gmail.com"}, "senderEmail": null, "senderNameRaw": "SANDEEP K SINGH", "amountReceived": 120, "transactionDate": "2026-05-11", "senderPhoneLast4": null, "transactionReference": "29182954384"}	matched	100008 · name · score 50 · No invoice matched yet	\N	\N	\N	\N	\N	\N	\N
pay-19e8311d4bcd4f18	customer-792a5a1c-b540-4879-bbbb-bec0da54bbeb	\N	Karthik Pamaraju	KARTHIK PAMARAJU	\N	\N	1000.20	{}	100	19e8311d4bcd4f18	Fwd: You received money with Zelle®	May 30	Fwd: You received money with Zelle®\n---------- Forwarded message ---------\r\nFrom: Chase <no.reply.alerts@chase.com>\r\nDate: Mon, May 25, 2026 at 11:13 PM\r\nSubject: You received money with Zelle®\r\nTo: <lohith710@gmail.com>\r\n\r\n\r\n[image: Chase Logo]\r\nZelle® payment\r\nKARTHIK PAMARAJU sent you money\r\nHere are the details:\r\nAmount $1000.20\r\nSent on May 31, 2026\r\nTransaction number 29358007012\r\nMemo PROFILE BUILD\r\nKARTHIK PAMARAJU is registered with a Zelle® member bank that supports\r\npayments in real time, so your money will usually be available in a few\r\nmoments.\r\nGo to Zelle® <https://www.chase.com/personal/quickpay/login-quickpay>\r\nQuestions? Visit chase.com/Zelle <https://www.chase.com/zelle> or contact\r\nus at 1-800-935-9935.\r\nSecurely access your accounts in the Chase Mobile® app\r\n<https://www.chase.com/digital/mobile-banking> or at chase.com\r\n<https://secure.chase.com/web/auth/nav?navKey=requestDashboard>.\r\nAbout this message\r\n\r\nThe Chase Mobile® app is available for select mobile devices. Message and\r\ndata rates may apply.\r\n\r\nThis service email gives you updates and information about your Chase\r\nrelationship.\r\n\r\nChase cannot guarantee the delivery of alerts and notifications. Wireless\r\nor internet service provider outages or other circumstances could delay\r\nthem. You can always check chase.com or the Chase Mobile app for the status\r\nof your accounts including your latest account balances and transaction\r\ndetails.\r\n\r\nTo protect your personal information, please don't reply to this message.\r\nChase won't ask for confidential information in an email.\r\n\r\nIf you have concerns about the authenticity of this message or have\r\nquestions about your account visit chase.com/CustomerService\r\n<https://www.chase.com/digital/customer-service> for ways to contact us.\r\n\r\nYour privacy is important to us. See our online Security Center\r\n<https://www.chase.com/digital/resources/privacy-security> to learn how to\r\nprotect your information.\r\n\r\n© 2026 JPMorgan Chase & Co.\n---------- Forwarded message --------- From: Chase &lt;no.reply.alerts@chase.com&gt; Date: Mon, May 25, 2026 at 11:13 PM Subject: You received money with Zelle® To: &lt;lohith710@gmail.com&gt; Zelle®	2026-06-01 12:03:49+00	exception	2026-06-01 12:08:10.866662+00	2026-06-01 17:36:41.032504+00	gmail	19e74deac611b59e	lohith710@gmail.com	zelle.eb1a@gmail.com	Mon, 1 Jun 2026 07:03:49 -0500	2026-05-31	29358007012	PROFILE BUILD	{"memo": "PROFILE BUILD", "snippet": "---------- Forwarded message --------- From: Chase &lt;no.reply.alerts@chase.com&gt; Date: Mon, May 25, 2026 at 11:13 PM Subject: You received money with Zelle® To: &lt;lohith710@gmail.com&gt; Zelle®", "subject": "Fwd: You received money with Zelle®", "provider": "gmail", "messageTo": {"name": "zelle.eb1a@gmail.com", "email": "zelle.eb1a@gmail.com"}, "messageFrom": {"name": "Lohith Deshpande", "email": "lohith710@gmail.com"}, "senderEmail": null, "senderNameRaw": "KARTHIK PAMARAJU", "amountReceived": 1000.20, "transactionDate": "2026-05-31", "senderPhoneLast4": null, "transactionReference": "29358007012"}	unmatched	Potential duplicate payment blocked. Transaction ref 29358007012 was already applied. Existing applied payment: 100009.	Potential duplicate payment blocked. Transaction ref 29358007012 was already applied. Existing applied payment: 100009.	\N	\N	\N	pay-19e74deac611b59e	\N	\N
pay-19e84f1ff1165a15	\N	\N	\N	Lohith Deshpande	\N	\N	3500.00	{}	0	19e84f1ff1165a15	Fwd: You received money with Zelle®	May 31	Fwd: You received money with Zelle®\n---------- Forwarded message ---------\r\nFrom: Chase <no.reply.alerts@chase.com>\r\nDate: Mon, May 25, 2026 at 11:58 PM\r\nSubject: You received money with Zelle®\r\nTo: <lohith710@gmail.com>\r\n\r\n\r\n[image: Chase Logo]\r\nZelle® payment\r\nLohith Deshpande sent you money\r\nHere are the details:\r\nAmount $3500\r\nSent on June 1, 2026\r\nTransaction number 293581895111\r\nMemo Drafting\r\nURVISH PANDYA is registered with a Zelle® member bank that supports\r\npayments in real time, so your money will usually be available in a few\r\nmoments.\r\nGo to Zelle® <https://www.chase.com/personal/quickpay/login-quickpay>\r\nQuestions? Visit chase.com/Zelle <https://www.chase.com/zelle> or contact\r\nus at 1-800-935-9935.\r\nSecurely access your accounts in the Chase Mobile® app\r\n<https://www.chase.com/digital/mobile-banking> or at chase.com\r\n<https://secure.chase.com/web/auth/nav?navKey=requestDashboard>.\r\nAbout this message\r\n\r\nThe Chase Mobile® app is available for select mobile devices. Message and\r\ndata rates may apply.\r\n\r\nThis service email gives you updates and information about your Chase\r\nrelationship.\r\n\r\nChase cannot guarantee the delivery of alerts and notifications. Wireless\r\nor internet service provider outages or other circumstances could delay\r\nthem. You can always check chase.com or the Chase Mobile app for the status\r\nof your accounts including your latest account balances and transaction\r\ndetails.\r\n\r\nTo protect your personal information, please don't reply to this message.\r\nChase won't ask for confidential information in an email.\r\n\r\nIf you have concerns about the authenticity of this message or have\r\nquestions about your account visit chase.com/CustomerService\r\n<https://www.chase.com/digital/customer-service> for ways to contact us.\r\n\r\nYour privacy is important to us. See our online Security Center\r\n<https://www.chase.com/digital/resources/privacy-security> to learn how to\r\nprotect your information.\r\n\r\n© 2026 JPMorgan Chase & Co.\n---------- Forwarded message --------- From: Chase &lt;no.reply.alerts@chase.com&gt; Date: Mon, May 25, 2026 at 11:58 PM Subject: You received money with Zelle® To: &lt;lohith710@gmail.com&gt; Zelle®	2026-06-01 20:48:19+00	exception	2026-06-01 20:53:11.845651+00	2026-06-01 20:53:11.845651+00	gmail	19e84f1ff1165a15	lohith710@gmail.com	zelle.eb1a@gmail.com	Mon, 1 Jun 2026 15:48:19 -0500	2026-06-01	293581895111	Drafting	{"memo": "Drafting", "snippet": "---------- Forwarded message --------- From: Chase &lt;no.reply.alerts@chase.com&gt; Date: Mon, May 25, 2026 at 11:58 PM Subject: You received money with Zelle® To: &lt;lohith710@gmail.com&gt; Zelle®", "subject": "Fwd: You received money with Zelle®", "provider": "gmail", "messageTo": {"name": "zelle.eb1a@gmail.com", "email": "zelle.eb1a@gmail.com"}, "messageFrom": {"name": "Lohith Deshpande", "email": "lohith710@gmail.com"}, "senderEmail": null, "senderNameRaw": "Lohith Deshpande", "amountReceived": 3500, "transactionDate": "2026-06-01", "senderPhoneLast4": null, "transactionReference": "293581895111"}	unmatched	No customer record matched the parsed payment details	\N	\N	\N	\N	\N	\N	\N
smoke-pay-mq3b5ql8	\N	\N	Smoke Test Sender	Smoke Test Sender	\N	\N	12.34	{}	0	smoke-message-mq3b5ql8	You received money with Zelle	6/6/2026	Smoke test raw Zelle email body	2026-06-07 04:54:52.925082+00	history	2026-06-07 04:54:52.925082+00	2026-06-07 04:54:52.955873+00	gmail	\N	\N	\N	\N	\N	SMOKE-mq3b5ql8	\N	{}	unmatched	Synthetic local smoke exception	Rejected and archived by finance ops.	\N	\N	\N	\N	\N	\N
smoke-pay-mq3b78uo	\N	\N	Smoke Test Sender	Smoke Test Sender	\N	\N	12.34	{}	0	smoke-message-mq3b78uo	You received money with Zelle	6/6/2026	Smoke test raw Zelle email body	2026-06-07 04:56:03.26006+00	history	2026-06-07 04:56:03.26006+00	2026-06-07 04:56:03.31998+00	gmail	\N	\N	\N	\N	\N	SMOKE-mq3b78uo	\N	{}	unmatched	Synthetic local smoke exception	Rejected and archived by finance ops.	\N	\N	\N	\N	\N	\N
\.


--
-- Data for Name: processed_messages; Type: TABLE DATA; Schema: public; Owner: setu
--

COPY public.processed_messages (message_id, processed_at) FROM stdin;
19e7511bde6d5eb1	2026-05-29 18:58:30.202064+00
19e74f91c5c693b5	2026-05-29 18:58:30.202064+00
19e74eb8eb7da606	2026-05-29 18:58:30.202064+00
19e74df00f704c52	2026-05-29 18:58:30.202064+00
19e74deac611b59e	2026-05-29 18:58:30.202064+00
19e7526c8b18b5a1	2026-05-29 19:14:38.753101+00
19e754cde7d45ac0	2026-05-29 19:53:58.403087+00
19e75ee458926374	2026-05-29 22:50:25.491495+00
19e8311d4bcd4f18	2026-06-01 12:08:10.866662+00
19e84f1ff1165a15	2026-06-01 20:53:11.845651+00
\.


--
-- Data for Name: recommendations; Type: TABLE DATA; Schema: public; Owner: setu
--

COPY public.recommendations (id, client_id, event_id, score, criterion_gap_score, credibility_score, keyword_score, actionability_score, location_score, explanation, status, created_at, updated_at) FROM stdin;
\.


--
-- Data for Name: referral_events; Type: TABLE DATA; Schema: public; Owner: setu
--

COPY public.referral_events (id, referral_id, referral_code, event_type, from_status, to_status, actor_username, actor_kind, detail, payload, created_at) FROM stdin;
evt-backfill-intake-approved-ref-rohan-priya	ref-rohan-priya	REF-2026-000001	intake_approved	pending_review	verified	system	system	Grandfathered on migration	{"migration": "019_referral_program_rules_backfill"}	2026-06-05 17:42:52.511177+00
\.


--
-- Data for Name: referral_intake; Type: TABLE DATA; Schema: public; Owner: setu
--

COPY public.referral_intake (id, ref_code, referrer_resolution, referrer_kind, referrer_party_type, referrer_party_id, referrer_name, referrer_contact_method, referrer_email, referrer_phone, referrer_employee_id, consent_identity_at, client_name, client_email_norm, client_phone_norm, client_email_raw, client_phone_raw, relationship, reward_type, reward_estimate, reward_snapshot, duplicate_of_intake_id, duplicate_reason, agreement_terms_at, status, source, ip_hash, user_agent_hash, reviewed_by_username, reviewed_at, review_notes, resolved_referrer_party_type, resolved_referrer_party_id, created_referral_id, created_payout_id, created_reward_id, created_at, updated_at) FROM stdin;
rintake-102b2ec7-cc59-4160-8ae8-673e263e148e	REF-2026-000001	auto	employee	employee	employee-aanya-rao	Aanya Rao	employee_id	aanya@ascendhsi.com	15551101	EMP-2026-000001	2026-06-07 07:40:01.213+00	Fabricated Referral 1780818001172	fabricated.referral.1780818001172@example.com	15558001172	fabricated.referral.1780818001172@example.com	+1 5558001172	professional_network	cash_bonus	750.00	{"services": [{"key": "pb_full", "label": "Profile Build - Full", "employeeBonus": 500}, {"key": "media", "label": "Media Service", "employeeBonus": 250}], "computedAt": "2026-06-07T07:40:01.220Z", "employeeCashCap": 1000}	\N	\N	2026-06-07 07:40:01.234711+00	qualified	portal	3e48ef9d22e096da6838540fb846999890462c8a32730a4f7a5eaee6945315f7	545ea538461003efdc8c81c244531b003f6f26cfccf6c0073b3239fdedf49446	admin	2026-06-07 07:40:23.70282+00	Automated local smoke approval.	employee	employee-aanya-rao	\N	payout-rintake-102b2ec7-cc59-4160-8ae8-673e263e148e	\N	2026-06-07 07:40:01.234711+00	2026-06-07 07:40:23.724324+00
rintake-9d4da84d-8dd1-404f-b1b4-bfa69db6498e	REF-2026-000002	auto	employee	employee	employee-aanya-rao	Aanya Rao	employee_id	aanya@ascendhsi.com	15551101	EMP-2026-000001	2026-06-07 07:40:48.996+00	Duplicate Referral	fabricated.referral.1780818001172@example.com	\N	fabricated.referral.1780818001172@example.com	\N	colleague	tbd	\N	{"services": [{"key": "media", "label": "Media Service", "employeeBonus": 250}], "computedAt": "2026-06-07T07:40:49.000Z", "employeeCashCap": 1000}	rintake-102b2ec7-cc59-4160-8ae8-673e263e148e	Contact already belongs to REF-2026-000001	2026-06-07 07:40:49.017359+00	duplicate	portal	3e48ef9d22e096da6838540fb846999890462c8a32730a4f7a5eaee6945315f7	545ea538461003efdc8c81c244531b003f6f26cfccf6c0073b3239fdedf49446	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-07 07:40:49.017359+00	2026-06-07 07:40:49.017359+00
rintake-5b7e5260-d7ef-4ca1-bc52-eb8f9310f779	REF-2026-000003	auto	employee	employee	employee-rohan-khanna	Rohan Khanna	employee_id	rohan@ascendhsi.com	15551102	EMP-2026-000002	2026-06-07 07:46:52.662+00	Browser Referral 1780818402321	browser.referral.1780818402321@example.com	15558402321	browser.referral.1780818402321@example.com	+1 5558402321	professional_network	cash_bonus	900.00	{"services": [{"key": "pb_full", "label": "Profile Build - Full", "employeeBonus": 500}, {"key": "attorney", "label": "EB1A Attorney Service", "employeeBonus": 400}], "computedAt": "2026-06-07T07:46:52.669Z", "employeeCashCap": 1000}	\N	\N	2026-06-07 07:46:52.69498+00	pending_review	portal	3e48ef9d22e096da6838540fb846999890462c8a32730a4f7a5eaee6945315f7	365d59e9b0d62fad2f7a80ba5727b69d992e812c8acfc819ac36e33ca4f522bd	\N	\N	\N	\N	\N	\N	\N	\N	2026-06-07 07:46:52.69498+00	2026-06-07 07:46:52.69498+00
\.


--
-- Data for Name: referral_intake_events; Type: TABLE DATA; Schema: public; Owner: setu
--

COPY public.referral_intake_events (id, intake_id, ref_code, event_type, from_status, to_status, actor_username, actor_kind, detail, payload, created_at) FROM stdin;
rie-4feb25ac-3bb0-4ea0-b9cb-c080e44a49ea	rintake-102b2ec7-cc59-4160-8ae8-673e263e148e	REF-2026-000001	submitted	\N	pending_review	public-referrer	public_referrer	Referral intake submitted for finance review.	{"serviceKeys": ["pb_full", "media"], "referrerKind": "employee", "relationship": "professional_network"}	2026-06-07 07:40:01.234711+00
rie-9f404351-cf6d-4458-b911-e81ca68e5f4a	rintake-102b2ec7-cc59-4160-8ae8-673e263e148e	REF-2026-000001	approved	pending_review	verified	admin	admin	Finance approved the referral intake. Relationship will link after onboarding if needed.	{}	2026-06-07 07:40:23.70282+00
rie-cf87f9cb-4886-47de-92e4-5a3d373d5a90	rintake-102b2ec7-cc59-4160-8ae8-673e263e148e	REF-2026-000001	qualified	verified	qualified	admin	admin	Employee cash payout scheduled.	{}	2026-06-07 07:40:23.724324+00
rie-a65a7c98-4822-48d6-a13c-ef4a0eaec652	rintake-9d4da84d-8dd1-404f-b1b4-bfa69db6498e	REF-2026-000002	duplicate_detected	\N	duplicate	public-referrer	public_referrer	Duplicate referral contact blocked; original REF-2026-000001.	{"serviceKeys": ["media"], "referrerKind": "employee", "relationship": "colleague"}	2026-06-07 07:40:49.017359+00
rie-440d2f27-a3b6-4a1f-a5cf-5bbceac9ad83	rintake-5b7e5260-d7ef-4ca1-bc52-eb8f9310f779	REF-2026-000003	submitted	\N	pending_review	public-referrer	public_referrer	Referral intake submitted for finance review.	{"serviceKeys": ["pb_full", "attorney"], "referrerKind": "employee", "relationship": "professional_network"}	2026-06-07 07:46:52.69498+00
\.


--
-- Data for Name: referral_intake_services; Type: TABLE DATA; Schema: public; Owner: setu
--

COPY public.referral_intake_services (id, intake_id, service_key, service_label, created_at) FROM stdin;
rsvc-f7b42984-af81-4a1a-869f-eb871803ed73	rintake-102b2ec7-cc59-4160-8ae8-673e263e148e	pb_full	Profile Build - Full	2026-06-07 07:40:01.234711+00
rsvc-1cba2ac4-c3dd-4a1f-8d77-550477f37a5e	rintake-102b2ec7-cc59-4160-8ae8-673e263e148e	media	Media Service	2026-06-07 07:40:01.234711+00
rsvc-623dbbcb-3e3b-4178-899a-f7f9ba35a618	rintake-9d4da84d-8dd1-404f-b1b4-bfa69db6498e	media	Media Service	2026-06-07 07:40:49.017359+00
rsvc-2c92c5c7-79d4-46d1-8189-db398228a8b1	rintake-5b7e5260-d7ef-4ca1-bc52-eb8f9310f779	pb_full	Profile Build - Full	2026-06-07 07:46:52.69498+00
rsvc-7d46a1d8-cdab-40fb-b038-b58c9410e284	rintake-5b7e5260-d7ef-4ca1-bc52-eb8f9310f779	attorney	EB1A Attorney Service	2026-06-07 07:46:52.69498+00
\.


--
-- Data for Name: referral_parties; Type: TABLE DATA; Schema: public; Owner: setu
--

COPY public.referral_parties (id, party_type, display_name, email, phone_digits, customer_id, referral_code, payout_method, payout_handle, tax_status, status, created_at, updated_at) FROM stdin;
party-client-rohan-sharma	client	Rohan Sharma	rohan.sharma@gmail.com	8475554471	rohan-sharma	PTY-100001	invoice_discount	\N	not_required	active	2026-06-05 17:42:52.511177+00	2026-06-05 17:42:52.511177+00
party-employee-rohan-khanna	employee	Rohan Khanna	rohan@ascendhsi.com	15551102	\N	PTY-EMP-000002	payroll	EMP-2026-000002	collected	active	2026-06-07 06:15:51.092064+00	2026-06-07 06:15:51.092064+00
party-employee-tunde-adebayo	employee	Tunde Adebayo	tunde@ascendhsi.com	2345551103	\N	PTY-EMP-000004	payroll	EMP-2026-000004	collected	active	2026-06-07 06:15:51.092064+00	2026-06-07 06:15:51.092064+00
party-employee-aanya-rao	employee	Aanya Rao	aanya@ascendhsi.com	15551101	\N	PTY-EMP-000001	payroll	EMP-2026-000001	collected	active	2026-06-07 06:15:51.092064+00	2026-06-07 07:40:23.724324+00
\.


--
-- Data for Name: referral_payouts; Type: TABLE DATA; Schema: public; Owner: setu
--

COPY public.referral_payouts (id, party_id, referral_id, reward_ledger_id, amount, payout_method, payout_status, scheduled_at, paid_at, notes, created_by, created_at, updated_at) FROM stdin;
payout-rintake-102b2ec7-cc59-4160-8ae8-673e263e148e	party-employee-aanya-rao	\N	\N	750.00	payroll	scheduled	2026-06-07 07:40:23.724324+00	\N	Employee referral payout for REF-2026-000001	admin	2026-06-07 07:40:23.724324+00	2026-06-07 07:40:23.724324+00
\.


--
-- Data for Name: referral_submissions; Type: TABLE DATA; Schema: public; Owner: setu
--

COPY public.referral_submissions (id, referrer_customer_id, matched_customer_id, converted_customer_id, converted_referral_id, source, status, referrer_email, referred_full_name, referred_email, referred_normalized_email, referred_phone, referred_phone_digits, relationship_label, notes, submitted_at, converted_at, dismissed_at, reviewed_by_username, review_notes, created_at, updated_at, referrer_party_id) FROM stdin;
\.


--
-- Data for Name: review_items; Type: TABLE DATA; Schema: public; Owner: setu
--

COPY public.review_items (id, run_id, event_id, source_id, page_url, title, reason, confidence, status, payload, created_at, updated_at) FROM stdin;
\.


--
-- Data for Name: schema_migrations; Type: TABLE DATA; Schema: public; Owner: setu
--

COPY public.schema_migrations (version, applied_at) FROM stdin;
001_portal_core.sql	2026-05-29 02:12:14.911567+00
002_customer_profiles.sql	2026-05-29 11:38:24.023502+00
003_service_history_and_address.sql	2026-05-29 12:02:20.738924+00
004_transactions_customer_codes_and_referrals.sql	2026-05-29 13:20:14.983852+00
005_duplicate_payment_guards.sql	2026-05-29 15:31:42.00071+00
006_numeric_customer_and_invoice_ids.sql	2026-05-29 17:29:33.280949+00
007_exception_history_and_actor.sql	2026-05-29 23:01:06.366554+00
008_backfill_exception_history.sql	2026-05-29 23:02:02.832618+00
009_contract_intake_and_customer_routes.sql	2026-05-31 12:02:55.115471+00
010_customer_profile_fee_type.sql	2026-05-31 14:06:06.030318+00
011_referral_program_enhancements.sql	2026-05-31 18:45:57.357511+00
012_referral_program_backfill.sql	2026-05-31 18:47:26.635362+00
013_public_referral_submissions.sql	2026-05-31 20:43:30.341729+00
014_fix_uncommaed_zelle_amounts.sql	2026-06-01 17:36:41.032504+00
015_exception_accept_override.sql	2026-06-01 17:45:30.96422+00
016_harden_payment_reference_guards.sql	2026-06-01 17:54:10.655924+00
015_harden_payment_reference_guards.sql	2026-06-01 17:57:09.424125+00
016_feedback_submissions.sql	2026-06-01 21:30:38.527196+00
017_referral_parties.sql	2026-06-05 17:42:52.511177+00
018_referral_payouts.sql	2026-06-05 17:42:52.511177+00
019_referral_program_rules_backfill.sql	2026-06-05 17:42:52.511177+00
020_engagement_status.sql	2026-06-06 00:39:24.548989+00
021_auth_audit_events.sql	2026-06-06 19:51:55.554247+00
022_exception_archive_bucket.sql	2026-06-07 04:50:53.862329+00
023_referral_engine_people_payables.sql	2026-06-07 06:15:51.092064+00
024_referral_engine_sequence_repairs.sql	2026-06-07 07:41:40.502742+00
025_other_expense_sequence_repair.sql	2026-06-07 07:42:32.498708+00
026_people_directory_payslips.sql	2026-06-07 12:28:56.955516+00
027_employee_region_currency_backfill.sql	2026-06-07 12:28:56.955516+00
028_employee_region_currency_repair.sql	2026-06-07 12:33:10.028982+00
029_employee_controlled_values_repair.sql	2026-06-07 12:38:39.106296+00
030_contract_library_and_employee_downloads.sql	2026-06-07 15:20:57.676926+00
\.


--
-- Data for Name: sessions; Type: TABLE DATA; Schema: public; Owner: setu
--

COPY public.sessions (id, user_id, expires_at, created_at) FROM stdin;
ses_09c154bc753e4d60	usr_admin	2026-06-21 21:01:53.788097+00	2026-06-07 21:01:53.788097+00
ses_e28e59fcf8be4ed0	usr_admin	2026-06-21 21:02:05.860756+00	2026-06-07 21:02:05.860756+00
ses_eefc655e8de84927	usr_admin	2026-06-21 21:05:02.258309+00	2026-06-07 21:05:02.258309+00
ses_5e97fddf400c4313	usr_admin	2026-06-21 21:09:41.678511+00	2026-06-07 21:09:41.678511+00
ses_b06d258f58bd4844	usr_admin	2026-06-22 11:42:08.805249+00	2026-06-08 11:42:08.805249+00
ses_783d84d216b747d0	usr_admin	2026-06-22 11:43:11.253102+00	2026-06-08 11:43:11.253102+00
ses_7d6acfd506324fcc	usr_admin	2026-06-22 11:47:39.29722+00	2026-06-08 11:47:39.29722+00
ses_95b0daea757e4e86	usr_admin	2026-06-22 11:49:07.306888+00	2026-06-08 11:49:07.306888+00
ses_78002d50ba9c4dae	usr_admin	2026-06-22 12:34:30.36266+00	2026-06-08 12:34:30.36266+00
ses_26aefc30713d48c0	usr_admin	2026-06-22 12:43:54.303584+00	2026-06-08 12:43:54.303584+00
ses_77f79f2155a8409a	usr_team	2026-06-22 12:43:54.339501+00	2026-06-08 12:43:54.339501+00
\.


--
-- Data for Name: source_pages; Type: TABLE DATA; Schema: public; Owner: setu
--

COPY public.source_pages (id, source_id, url, label, status, discovered_by, last_content_hash, last_fetched_at, last_changed_at, created_at, updated_at) FROM stdin;
pg_eb1a_003_acm	src_eb1a_003_acm	https://cacm.acm.org/	Registry seed page	active	manual	\N	\N	\N	2026-06-07 20:58:11.807502+00	2026-06-08 11:47:59.559222+00
pg_eb1a_004_springer_nature	src_eb1a_004_springer_nature	https://www.nature.com/	Registry seed page	active	manual	\N	\N	\N	2026-06-07 20:58:11.811499+00	2026-06-08 11:47:59.560001+00
pg_eb1a_005_hbr	src_eb1a_005_hbr	https://hbr.org/guidelines-for-authors	Registry seed page	active	manual	\N	\N	\N	2026-06-07 20:58:11.814893+00	2026-06-08 11:47:59.560799+00
pg_eb1a_006_ieee	src_eb1a_006_ieee	https://spectrum.ieee.org/	Registry seed page	active	manual	\N	\N	\N	2026-06-07 20:58:11.820476+00	2026-06-08 11:47:59.561653+00
pg_eb1a_007_frontiers	src_eb1a_007_frontiers	https://www.frontiersin.org/	Registry seed page	active	manual	\N	\N	\N	2026-06-07 20:58:11.823959+00	2026-06-08 11:47:59.563046+00
pg_eb1a_008_plos	src_eb1a_008_plos	https://plos.org/	Registry seed page	active	manual	\N	\N	\N	2026-06-07 20:58:11.827258+00	2026-06-08 11:47:59.563841+00
pg_eb1a_009_nih	src_eb1a_009_nih	https://public.csr.nih.gov/ForReviewers/BecomeAReviewer/ECR	Registry seed page	active	manual	\N	\N	\N	2026-06-07 20:58:11.829987+00	2026-06-08 11:47:59.564664+00
pg_eb1a_010_nsf	src_eb1a_010_nsf	https://www.nsf.gov/funding/merit-review/volunteer	Registry seed page	active	manual	\N	\N	\N	2026-06-07 20:58:11.832519+00	2026-06-08 11:47:59.565445+00
pg_eb1a_011_elsevier	src_eb1a_011_elsevier	https://www.elsevier.com/	Registry seed page	active	manual	\N	\N	\N	2026-06-07 20:58:11.83502+00	2026-06-08 11:47:59.56616+00
pg_eb1a_012_springer_nature	src_eb1a_012_springer_nature	https://www.springernature.com/	Registry seed page	active	manual	\N	\N	\N	2026-06-07 20:58:11.837913+00	2026-06-08 11:47:59.566909+00
pg_eb1a_013_acm	src_eb1a_013_acm	https://www.acm.org/conferences	Registry seed page	active	manual	\N	\N	\N	2026-06-07 20:58:11.840679+00	2026-06-08 11:47:59.567594+00
pg_eb1a_014_ieee	src_eb1a_014_ieee	https://www.ieee.org/conferences/	Registry seed page	active	manual	\N	\N	\N	2026-06-07 20:58:11.84318+00	2026-06-08 11:47:59.568287+00
pg_eb1a_015_usenix	src_eb1a_015_usenix	https://www.usenix.org/conferences	Registry seed page	active	manual	\N	\N	\N	2026-06-07 20:58:11.845955+00	2026-06-08 11:47:59.568939+00
pg_eb1a_016_acm	src_eb1a_016_acm	https://www.kdd.org/	Registry seed page	active	manual	\N	\N	\N	2026-06-07 20:58:11.856223+00	2026-06-08 11:47:59.569568+00
pg_eb1a_017_amia	src_eb1a_017_amia	https://amia.org/	Registry seed page	active	manual	\N	\N	\N	2026-06-07 20:58:11.860348+00	2026-06-08 11:47:59.570217+00
pg_eb1a_018_himss	src_eb1a_018_himss	https://www.himss.org/	Registry seed page	active	manual	\N	\N	\N	2026-06-07 20:58:11.863228+00	2026-06-08 11:47:59.570856+00
pg_eb1a_019_odsc	src_eb1a_019_odsc	https://odsc.com/	Registry seed page	active	manual	\N	\N	\N	2026-06-07 20:58:11.865934+00	2026-06-08 11:47:59.571551+00
pg_eb1a_020_infoq_c4media	src_eb1a_020_infoq_c4media	https://qconferences.com/	Registry seed page	active	manual	\N	\N	\N	2026-06-07 20:58:11.869326+00	2026-06-08 11:47:59.572481+00
pg_eb1a_021_ted	src_eb1a_021_ted	https://www.ted.com/participate/nominate	Registry seed page	active	manual	\N	\N	\N	2026-06-07 20:58:11.87189+00	2026-06-08 11:47:59.573265+00
pg_eb1a_022_ted	src_eb1a_022_ted	https://www.ted.com/about/programs-initiatives/tedx-program	Registry seed page	active	manual	\N	\N	\N	2026-06-07 20:58:11.874519+00	2026-06-08 11:47:59.574005+00
pg_eb1a_023_ieee	src_eb1a_023_ieee	https://www.ieee.org/about/awards/	Registry seed page	active	manual	\N	\N	\N	2026-06-07 20:58:11.878286+00	2026-06-08 11:47:59.574796+00
pg_eb1a_024_acm	src_eb1a_024_acm	https://awards.acm.org/	Registry seed page	active	manual	\N	\N	\N	2026-06-07 20:58:11.880887+00	2026-06-08 11:47:59.575485+00
pg_eb1a_025_aaas	src_eb1a_025_aaas	https://www.aaas.org/awards	Registry seed page	active	manual	\N	\N	\N	2026-06-07 20:58:11.894006+00	2026-06-08 11:47:59.576183+00
pg_eb1a_026_mit_technology_review	src_eb1a_026_mit_technology_review	https://www.technologyreview.com/innovators-under-35/	Registry seed page	active	manual	\N	\N	\N	2026-06-07 20:58:11.899458+00	2026-06-08 11:47:59.576845+00
pg_eb1a_027_forbes	src_eb1a_027_forbes	https://www.forbes.com/30-under-30/	Registry seed page	active	manual	\N	\N	\N	2026-06-07 20:58:11.90258+00	2026-06-08 11:47:59.577504+00
pg_eb1a_028_core77	src_eb1a_028_core77	https://designawards.core77.com/	Registry seed page	active	manual	\N	\N	\N	2026-06-07 20:58:11.906377+00	2026-06-08 11:47:59.578135+00
pg_eb1a_029_ieee	src_eb1a_029_ieee	https://www.ieee.org/membership/senior/	Registry seed page	active	manual	\N	\N	\N	2026-06-07 20:58:11.909391+00	2026-06-08 11:47:59.57881+00
pg_eb1a_030_ieee	src_eb1a_030_ieee	https://www.ieee.org/membership/fellows/index.html	Registry seed page	active	manual	\N	\N	\N	2026-06-07 20:58:11.911772+00	2026-06-08 11:47:59.579494+00
pg_eb1a_031_acm	src_eb1a_031_acm	https://www.acm.org/membership/senior-members	Registry seed page	active	manual	\N	\N	\N	2026-06-07 20:58:11.917698+00	2026-06-08 11:47:59.580318+00
pg_eb1a_032_acm	src_eb1a_032_acm	https://awards.acm.org/	Registry seed page	active	manual	\N	\N	\N	2026-06-07 20:58:11.922859+00	2026-06-08 11:47:59.581027+00
pg_eb1a_033_aaas	src_eb1a_033_aaas	https://www.aaas.org/fellows	Registry seed page	active	manual	\N	\N	\N	2026-06-07 20:58:11.925668+00	2026-06-08 11:47:59.581725+00
pg_eb1a_034_national_academy_of_inventors	src_eb1a_034_national_academy_of_inventors	https://academyofinventors.org/about-the-senior-members-program/	Registry seed page	active	manual	\N	\N	\N	2026-06-07 20:58:11.934702+00	2026-06-08 11:47:59.58292+00
pg_eb1a_035_sigma_xi	src_eb1a_035_sigma_xi	https://www.sigmaxi.org/	Registry seed page	active	manual	\N	\N	\N	2026-06-07 20:58:11.93785+00	2026-06-08 11:47:59.583721+00
pg_eb1a_036_royal_society_of_medicine	src_eb1a_036_royal_society_of_medicine	https://www.rsm.ac.uk/	Registry seed page	active	manual	\N	\N	\N	2026-06-07 20:58:11.940812+00	2026-06-08 11:47:59.584497+00
pg_eb1a_037_bcs_chartered_institute_for_it	src_eb1a_037_bcs_chartered_institute_for_it	https://www.bcs.org/	Registry seed page	active	manual	\N	\N	\N	2026-06-07 20:58:11.944099+00	2026-06-08 11:47:59.585192+00
pg_eb1a_038_frontiers	src_eb1a_038_frontiers	https://www.frontiersin.org/	Registry seed page	active	manual	\N	\N	\N	2026-06-07 20:58:11.947023+00	2026-06-08 11:47:59.585885+00
pg_eb1a_039_springer_nature	src_eb1a_039_springer_nature	https://www.springernature.com/	Registry seed page	active	manual	\N	\N	\N	2026-06-07 20:58:11.949693+00	2026-06-08 11:47:59.586567+00
pg_eb1a_040_ietf	src_eb1a_040_ietf	https://www.ietf.org/	Registry seed page	active	manual	\N	\N	\N	2026-06-07 20:58:11.953434+00	2026-06-08 11:47:59.587326+00
pg_eb1a_041_w3c	src_eb1a_041_w3c	https://www.w3.org/	Registry seed page	active	manual	\N	\N	\N	2026-06-07 20:58:11.956753+00	2026-06-08 11:47:59.58799+00
pg_eb1a_042_scientific_american	src_eb1a_042_scientific_american	https://www.scientificamerican.com/	Registry seed page	active	manual	\N	\N	\N	2026-06-07 20:58:11.965203+00	2026-06-08 11:47:59.588618+00
pg_eb1a_043_stat_news	src_eb1a_043_stat_news	https://www.statnews.com/category/first-opinion/	Registry seed page	active	manual	\N	\N	\N	2026-06-07 20:58:11.97216+00	2026-06-08 11:47:59.589217+00
pg_eb1a_044_acm_siggraph	src_eb1a_044_acm_siggraph	https://www.siggraph.org/	Registry seed page	active	manual	\N	\N	\N	2026-06-07 20:58:11.976369+00	2026-06-08 11:47:59.589804+00
pg_eb1a_045_ixda	src_eb1a_045_ixda	https://ixda.org/	Registry seed page	active	manual	\N	\N	\N	2026-06-07 20:58:11.982167+00	2026-06-08 11:47:59.590401+00
pg_eb1a_001_the_conversation	src_eb1a_001_the_conversation	https://theconversation.com/us/pitches	Registry seed page	active	manual	\N	\N	\N	2026-06-07 20:58:11.797504+00	2026-06-08 11:47:59.557098+00
pg_eb1a_002_ieee	src_eb1a_002_ieee	https://www.ieee.org/publications/	Registry seed page	active	manual	\N	\N	\N	2026-06-07 20:58:11.803581+00	2026-06-08 11:47:59.55834+00
\.


--
-- Data for Name: sources; Type: TABLE DATA; Schema: public; Owner: setu
--

COPY public.sources (id, name, organization, source_category, criteria_tags, typical_fee, registry_rank, canonical_domain, seed_url, credibility_tier, status, refresh_enabled, notes, created_at, updated_at) FROM stdin;
src_eb1a_004_springer_nature	Nature Portfolio — Collections & Comment	Springer Nature	Authorship	{"Scholarly Articles"}	OA fees vary	4	nature.com	https://www.nature.com/	1	active	t	Special collections; Comment / World View pitches.	2026-06-07 20:58:11.809814+00	2026-06-08 11:47:59.559604+00
src_eb1a_005_hbr	Harvard Business Review — Author Guidelines	HBR	Authorship	{"Scholarly Articles"}	Free	5	hbr.org	https://hbr.org/guidelines-for-authors	1	active	t	Management/business audience. Confirm current path.	2026-06-07 20:58:11.813467+00	2026-06-08 11:47:59.560381+00
src_eb1a_006_ieee	IEEE Spectrum — Contribute	IEEE	Authorship	{"Scholarly Articles","Published Material"}	Free	6	spectrum.ieee.org	https://spectrum.ieee.org/	2	active	t	Tech features / opinion for a broad audience.	2026-06-07 20:58:11.818668+00	2026-06-08 11:47:59.561183+00
src_eb1a_007_frontiers	Frontiers — Research Topics (article collections)	Frontiers	Authorship	{"Scholarly Articles"}	OA fees	7	frontiersin.org	https://www.frontiersin.org/	2	active	t	Propose or contribute to Research Topics.	2026-06-07 20:58:11.82214+00	2026-06-08 11:47:59.56247+00
src_eb1a_008_plos	PLOS — Journals	PLOS	Authorship	{"Scholarly Articles"}	OA fees	8	plos.org	https://plos.org/	2	active	t	Reputable open-access publisher.	2026-06-07 20:58:11.825705+00	2026-06-08 11:47:59.563456+00
src_eb1a_009_nih	NIH CSR — Early Career Reviewer Program	NIH	Judging	{Judging}	Free	9	public.csr.nih.gov	https://public.csr.nih.gov/ForReviewers/BecomeAReviewer/ECR	1	active	t	Grant peer review. Needs doctorate + faculty/equivalent role.	2026-06-07 20:58:11.828573+00	2026-06-08 11:47:59.564248+00
src_eb1a_010_nsf	Volunteer to Review (panelist / ad hoc)	NSF	Judging	{Judging}	Free	10	nsf.gov	https://www.nsf.gov/funding/merit-review/volunteer	1	active	t	Register via Research.gov; panels in-person or virtual.	2026-06-07 20:58:11.831272+00	2026-06-08 11:47:59.565056+00
src_eb1a_011_elsevier	Reviewer Hub — become a peer reviewer	Elsevier	Judging	{Judging}	Free	11	elsevier.com	https://www.elsevier.com/	2	active	t	Journal peer review across titles. Confirm reviewer-hub path.	2026-06-07 20:58:11.833811+00	2026-06-08 11:47:59.565775+00
src_eb1a_012_springer_nature	For Reviewers — peer review	Springer Nature	Judging	{Judging}	Free	12	springernature.com	https://www.springernature.com/	2	active	t	Reviewer opportunities. Confirm reviewer path.	2026-06-07 20:58:11.836208+00	2026-06-08 11:47:59.566555+00
src_eb1a_013_acm	Conferences — CFPs + Program Committees	ACM	Speaking	{"Original Contributions","Leading/Critical Role",Judging}	Free	13	acm.org	https://www.acm.org/conferences	1	active	t	Talks plus program-committee / reviewer roles across SIGs.	2026-06-07 20:58:11.839319+00	2026-06-08 11:47:59.567247+00
src_eb1a_014_ieee	Conferences — CFPs + Technical Program Committees	IEEE	Speaking	{"Original Contributions","Leading/Critical Role",Judging}	Free	14	ieee.org	https://www.ieee.org/conferences/	1	active	t	Talks plus TPC roles.	2026-06-07 20:58:11.842018+00	2026-06-08 11:47:59.567923+00
src_eb1a_015_usenix	Conferences — Calls for Papers	USENIX	Speaking	{"Original Contributions","Leading/Critical Role"}	Free	15	usenix.org	https://www.usenix.org/conferences	1	active	t	Systems, security and related venues.	2026-06-07 20:58:11.844311+00	2026-06-08 11:47:59.568595+00
src_eb1a_016_acm	ACM SIGKDD — KDD Call for Papers	ACM	Speaking	{"Original Contributions","Scholarly Articles","Leading/Critical Role"}	Free	16	kdd.org	https://www.kdd.org/	1	active	t	Top data-mining / data-science venue.	2026-06-07 20:58:11.847062+00	2026-06-08 11:47:59.569256+00
src_eb1a_017_amia	Annual Symposium — Call for Participation	AMIA	Speaking	{"Original Contributions","Scholarly Articles","Leading/Critical Role"}	Free	17	amia.org	https://amia.org/	2	active	t	Biomedical & health informatics (healthcare clients).	2026-06-07 20:58:11.858807+00	2026-06-08 11:47:59.569896+00
src_eb1a_018_himss	Global Conference — Call for Proposals	HIMSS	Speaking	{"Original Contributions","Leading/Critical Role"}	Free	18	himss.org	https://www.himss.org/	2	active	t	Health IT.	2026-06-07 20:58:11.861898+00	2026-06-08 11:47:59.570524+00
src_eb1a_019_odsc	Open Data Science Conference — Call for Speakers	ODSC	Speaking	{"Original Contributions","Leading/Critical Role"}	Free	19	odsc.com	https://odsc.com/	2	active	t	Applied data science / AI.	2026-06-07 20:58:11.864501+00	2026-06-08 11:47:59.5712+00
src_eb1a_020_infoq_c4media	QCon — Call for Speakers	InfoQ / C4Media	Speaking	{"Original Contributions","Leading/Critical Role"}	Free	20	qconferences.com	https://qconferences.com/	2	active	t	Senior software practitioners. Confirm current path.	2026-06-07 20:58:11.867975+00	2026-06-08 11:47:59.571892+00
src_eb1a_021_ted	Speaker Nomination	TED	Speaking	{"Original Contributions","Leading/Critical Role"}	Free	21	ted.com	https://www.ted.com/participate/nominate	2	active	t	Main TED stage; highly selective. Self- or third-party nomination.	2026-06-07 20:58:11.870657+00	2026-06-08 11:47:59.572888+00
src_eb1a_022_ted	TEDx Program — local events	TED	Speaking	{"Original Contributions","Leading/Critical Role"}	Free	22	ted.com	https://www.ted.com/about/programs-initiatives/tedx-program	2	active	t	Distributed: each local event runs its own CFP.	2026-06-07 20:58:11.873163+00	2026-06-08 11:47:59.573628+00
src_eb1a_023_ieee	Awards	IEEE	Awards & Nominations	{Awards}	Free	23	ieee.org	https://www.ieee.org/about/awards/	1	active	t	Technical-field and society awards.	2026-06-07 20:58:11.876498+00	2026-06-08 11:47:59.574371+00
src_eb1a_024_acm	Awards	ACM	Awards & Nominations	{Awards}	Free	24	awards.acm.org	https://awards.acm.org/	1	active	t	Includes major ACM honors.	2026-06-07 20:58:11.879663+00	2026-06-08 11:47:59.575151+00
src_eb1a_025_aaas	Awards & Prizes	AAAS	Awards & Nominations	{Awards}	Free	25	aaas.org	https://www.aaas.org/awards	1	active	t	Confirm current awards path.	2026-06-07 20:58:11.886461+00	2026-06-08 11:47:59.575791+00
src_eb1a_026_mit_technology_review	Innovators Under 35	MIT Technology Review	Awards & Nominations	{Awards}	Free	26	technologyreview.com	https://www.technologyreview.com/innovators-under-35/	1	active	t	Age-limited (35 or under).	2026-06-07 20:58:11.897458+00	2026-06-08 11:47:59.576513+00
src_eb1a_027_forbes	30 Under 30 — Nominations	Forbes	Awards & Nominations	{Awards}	Free	27	forbes.com	https://www.forbes.com/30-under-30/	2	active	t	Age-limited; recognized recognition list.	2026-06-07 20:58:11.901164+00	2026-06-08 11:47:59.577152+00
src_eb1a_002_ieee	Publications: Special Issues & Calls for Papers	IEEE	Authorship	{"Scholarly Articles"}	Free (OA fees vary)	2	ieee.org	https://www.ieee.org/publications/	1	active	t	Transactions & magazines special issues and CFPs.	2026-06-07 20:58:11.800846+00	2026-06-08 11:47:59.557773+00
src_eb1a_003_acm	Communications of the ACM — Contributed Articles	ACM	Authorship	{"Scholarly Articles"}	Free	3	cacm.acm.org	https://cacm.acm.org/	1	active	t	Practitioner-facing computer-science articles.	2026-06-07 20:58:11.805543+00	2026-06-08 11:47:59.558808+00
src_eb1a_038_frontiers	Review Editor / Editorial Board	Frontiers	Editorial / Board / Leadership	{"Leading/Critical Role",Judging}	Free	38	frontiersin.org	https://www.frontiersin.org/	2	active	t	Apply to join review / editorial boards.	2026-06-07 20:58:11.945435+00	2026-06-08 11:47:59.585523+00
src_eb1a_039_springer_nature	Editorial Board recruitment	Springer Nature	Editorial / Board / Leadership	{"Leading/Critical Role"}	Free	39	springernature.com	https://www.springernature.com/	2	active	t	Periodic board calls. Confirm path.	2026-06-07 20:58:11.948448+00	2026-06-08 11:47:59.586226+00
src_eb1a_040_ietf	Working Groups — participation & leadership	IETF	Editorial / Board / Leadership	{"Leading/Critical Role","Original Contributions"}	Free	40	ietf.org	https://www.ietf.org/	1	active	t	Internet standards; open participation, leadership via WG roles.	2026-06-07 20:58:11.951262+00	2026-06-08 11:47:59.586971+00
src_eb1a_041_w3c	Working & Community Groups	W3C	Editorial / Board / Leadership	{"Leading/Critical Role","Original Contributions"}	Free (some need membership)	41	w3.org	https://www.w3.org/	1	active	t	Web standards participation / leadership.	2026-06-07 20:58:11.955014+00	2026-06-08 11:47:59.58766+00
src_eb1a_042_scientific_american	Submissions / Pitch	Scientific American	Media & Interview	{"Published Material","Scholarly Articles"}	Free	42	scientificamerican.com	https://www.scientificamerican.com/	2	active	t	Feature / opinion pitches. Confirm submissions page.	2026-06-07 20:58:11.95825+00	2026-06-08 11:47:59.588298+00
src_eb1a_043_stat_news	First Opinion	STAT News	Media & Interview	{"Published Material"}	Free	43	statnews.com	https://www.statnews.com/category/first-opinion/	2	active	t	Health & medicine commentary (healthcare clients).	2026-06-07 20:58:11.96919+00	2026-06-08 11:47:59.588906+00
src_eb1a_044_acm_siggraph	ACM SIGGRAPH — Submissions (Art Gallery, Emerging Tech, Posters)	ACM SIGGRAPH	Exhibitions & Showcases	{Exhibitions/Showcases,"Original Contributions"}	Varies	44	siggraph.org	https://www.siggraph.org/	1	active	t	Computer graphics / interactive techniques.	2026-06-07 20:58:11.974711+00	2026-06-08 11:47:59.589506+00
src_eb1a_045_ixda	Interaction Awards & Conference	IxDA	Exhibitions & Showcases	{Exhibitions/Showcases,"Original Contributions"}	Varies	45	ixda.org	https://ixda.org/	2	active	t	Interaction-design showcase + talks.	2026-06-07 20:58:11.978689+00	2026-06-08 11:47:59.590086+00
src_eb1a_001_the_conversation	The Conversation (US) — Pitch an article	The Conversation	Authorship	{"Scholarly Articles","Published Material"}	Free	1	theconversation.com	https://theconversation.com/us/pitches	1	active	t	Requires university/research affiliation; PhD candidates eligible. Builds authorship + media-about-you.	2026-06-07 20:58:11.794044+00	2026-06-08 11:47:59.556198+00
src_eb1a_028_core77	Design Awards	Core77	Awards & Nominations	{Awards,Exhibitions/Showcases}	Paid entry	28	designawards.core77.com	https://designawards.core77.com/	2	active	t	Design fields; juried; submission fee applies.	2026-06-07 20:58:11.90405+00	2026-06-08 11:47:59.577804+00
src_eb1a_029_ieee	Senior Member	IEEE	Memberships & Fellowships	{Memberships}	Membership dues	29	ieee.org	https://www.ieee.org/membership/senior/	1	active	t	Self-nominate; experience + 3 references.	2026-06-07 20:58:11.908029+00	2026-06-08 11:47:59.578467+00
src_eb1a_030_ieee	Fellow	IEEE	Memberships & Fellowships	{Memberships}	Membership dues	30	ieee.org	https://www.ieee.org/membership/fellows/index.html	1	active	t	Must hold Senior Member; nomination. Confirm path.	2026-06-07 20:58:11.910576+00	2026-06-08 11:47:59.579144+00
src_eb1a_031_acm	Senior Member	ACM	Memberships & Fellowships	{Memberships}	Membership dues	31	acm.org	https://www.acm.org/membership/senior-members	1	active	t	10 yrs experience + 5 yrs professional membership.	2026-06-07 20:58:11.914977+00	2026-06-08 11:47:59.579817+00
src_eb1a_032_acm	Distinguished Member / Fellow	ACM	Memberships & Fellowships	{Memberships}	Membership dues	32	awards.acm.org	https://awards.acm.org/	1	active	t	Recognition grades by nomination.	2026-06-07 20:58:11.921042+00	2026-06-08 11:47:59.580676+00
src_eb1a_033_aaas	Fellow	AAAS	Memberships & Fellowships	{Memberships}	Membership + dues	33	aaas.org	https://www.aaas.org/fellows	1	active	t	4 yrs continuous membership; nominated by 3 existing Fellows.	2026-06-07 20:58:11.924251+00	2026-06-08 11:47:59.58137+00
src_eb1a_034_national_academy_of_inventors	Senior Member Program	National Academy of Inventors	Memberships & Fellowships	{Memberships}	—	34	academyofinventors.org	https://academyofinventors.org/about-the-senior-members-program/	1	active	t	Requires patents + affiliation with an NAI member institution.	2026-06-07 20:58:11.928651+00	2026-06-08 11:47:59.582259+00
src_eb1a_035_sigma_xi	Membership (by nomination)	Sigma Xi	Memberships & Fellowships	{Memberships}	Membership dues	35	sigmaxi.org	https://www.sigmaxi.org/	2	active	t	Research honor society; nomination-based.	2026-06-07 20:58:11.9364+00	2026-06-08 11:47:59.583331+00
src_eb1a_036_royal_society_of_medicine	Fellowship	Royal Society of Medicine	Memberships & Fellowships	{Memberships}	Membership dues	36	rsm.ac.uk	https://www.rsm.ac.uk/	2	active	t	UK; medical & health professions.	2026-06-07 20:58:11.939415+00	2026-06-08 11:47:59.584115+00
src_eb1a_037_bcs_chartered_institute_for_it	Fellow / Member	BCS — Chartered Institute for IT	Memberships & Fellowships	{Memberships}	Membership dues	37	bcs.org	https://www.bcs.org/	2	active	t	UK chartered professional IT body.	2026-06-07 20:58:11.942115+00	2026-06-08 11:47:59.584846+00
\.


--
-- Data for Name: system_settings; Type: TABLE DATA; Schema: public; Owner: setu
--

COPY public.system_settings (setting_key, setting_json, updated_at) FROM stdin;
referral_program	{"enabled": true, "bonusAmount": 500, "qualificationMonths": 6, "qualifyingPaidAmount": 3000}	2026-05-29 15:33:18.620986+00
referral_party_backfill	{"cutoff": "2026-06-05T17:42:52.511177+00:00"}	2026-06-05 17:42:52.511177+00
\.


--
-- Data for Name: users; Type: TABLE DATA; Schema: public; Owner: setu
--

COPY public.users (id, name, email, password_hash, role, created_at) FROM stdin;
usr_admin	Discover Admin	admin@discover.local	ca2cba8ee9af9386f0a6ecb033cff8c8:6e55e2f8e179ff537f8e3a83a8abfeace5bfa9a414d7b245a5def09546d199bcb973122561fa60124189e646e16950c2beddef18da6ac1ff22dba3d9052f3db9	admin	2026-06-07 20:58:11.711693+00
usr_team	Discover Team Member	teammate@discover.local	76b770ce662dc5a7e323ed7b19b240c1:9e76961bfa26e2e06282b5b56851920e11eafb8d1d628755f2ce45d913c72345d1ae4396e029e47fe5f181b54b1bf661abbaa3d500a72586d126569bcf35a6be	team	2026-06-07 20:58:11.787981+00
\.


--
-- Name: integration_sync_log_id_seq; Type: SEQUENCE SET; Schema: public; Owner: setu
--

SELECT pg_catalog.setval('public.integration_sync_log_id_seq', 1, false);


--
-- Name: media_assignment_code_seq; Type: SEQUENCE SET; Schema: public; Owner: setu
--

SELECT pg_catalog.setval('public.media_assignment_code_seq', 5, true);


--
-- Name: activity_events activity_events_pkey; Type: CONSTRAINT; Schema: public; Owner: setu
--

ALTER TABLE ONLY public.activity_events
    ADD CONSTRAINT activity_events_pkey PRIMARY KEY (id);


--
-- Name: app_sequences app_sequences_pkey; Type: CONSTRAINT; Schema: public; Owner: setu
--

ALTER TABLE ONLY public.app_sequences
    ADD CONSTRAINT app_sequences_pkey PRIMARY KEY (sequence_name);


--
-- Name: applications applications_client_id_event_id_key; Type: CONSTRAINT; Schema: public; Owner: setu
--

ALTER TABLE ONLY public.applications
    ADD CONSTRAINT applications_client_id_event_id_key UNIQUE (client_id, event_id);


--
-- Name: applications applications_pkey; Type: CONSTRAINT; Schema: public; Owner: setu
--

ALTER TABLE ONLY public.applications
    ADD CONSTRAINT applications_pkey PRIMARY KEY (id);


--
-- Name: auth_audit_events auth_audit_events_pkey; Type: CONSTRAINT; Schema: public; Owner: setu
--

ALTER TABLE ONLY public.auth_audit_events
    ADD CONSTRAINT auth_audit_events_pkey PRIMARY KEY (id);


--
-- Name: business_contracts business_contracts_pkey; Type: CONSTRAINT; Schema: public; Owner: setu
--

ALTER TABLE ONLY public.business_contracts
    ADD CONSTRAINT business_contracts_pkey PRIMARY KEY (id);


--
-- Name: clients clients_pkey; Type: CONSTRAINT; Schema: public; Owner: setu
--

ALTER TABLE ONLY public.clients
    ADD CONSTRAINT clients_pkey PRIMARY KEY (id);


--
-- Name: customer_aliases customer_aliases_pkey; Type: CONSTRAINT; Schema: public; Owner: setu
--

ALTER TABLE ONLY public.customer_aliases
    ADD CONSTRAINT customer_aliases_pkey PRIMARY KEY (id);


--
-- Name: customer_contracts customer_contracts_pkey; Type: CONSTRAINT; Schema: public; Owner: setu
--

ALTER TABLE ONLY public.customer_contracts
    ADD CONSTRAINT customer_contracts_pkey PRIMARY KEY (id);


--
-- Name: customer_emails customer_emails_pkey; Type: CONSTRAINT; Schema: public; Owner: setu
--

ALTER TABLE ONLY public.customer_emails
    ADD CONSTRAINT customer_emails_pkey PRIMARY KEY (id);


--
-- Name: customer_phones customer_phones_pkey; Type: CONSTRAINT; Schema: public; Owner: setu
--

ALTER TABLE ONLY public.customer_phones
    ADD CONSTRAINT customer_phones_pkey PRIMARY KEY (id);


--
-- Name: customer_profiles customer_profiles_pkey; Type: CONSTRAINT; Schema: public; Owner: setu
--

ALTER TABLE ONLY public.customer_profiles
    ADD CONSTRAINT customer_profiles_pkey PRIMARY KEY (customer_id);


--
-- Name: customer_referrals customer_referrals_pkey; Type: CONSTRAINT; Schema: public; Owner: setu
--

ALTER TABLE ONLY public.customer_referrals
    ADD CONSTRAINT customer_referrals_pkey PRIMARY KEY (id);


--
-- Name: customer_referrals customer_referrals_referral_code_key; Type: CONSTRAINT; Schema: public; Owner: setu
--

ALTER TABLE ONLY public.customer_referrals
    ADD CONSTRAINT customer_referrals_referral_code_key UNIQUE (referral_code);


--
-- Name: customer_referrals customer_referrals_referred_customer_id_key; Type: CONSTRAINT; Schema: public; Owner: setu
--

ALTER TABLE ONLY public.customer_referrals
    ADD CONSTRAINT customer_referrals_referred_customer_id_key UNIQUE (referred_customer_id);


--
-- Name: customer_reward_ledger customer_reward_ledger_pkey; Type: CONSTRAINT; Schema: public; Owner: setu
--

ALTER TABLE ONLY public.customer_reward_ledger
    ADD CONSTRAINT customer_reward_ledger_pkey PRIMARY KEY (id);


--
-- Name: customer_service_enrollments customer_service_enrollments_pkey; Type: CONSTRAINT; Schema: public; Owner: setu
--

ALTER TABLE ONLY public.customer_service_enrollments
    ADD CONSTRAINT customer_service_enrollments_pkey PRIMARY KEY (id);


--
-- Name: customer_services customer_services_pkey; Type: CONSTRAINT; Schema: public; Owner: setu
--

ALTER TABLE ONLY public.customer_services
    ADD CONSTRAINT customer_services_pkey PRIMARY KEY (customer_id, service_name);


--
-- Name: customers customers_pkey; Type: CONSTRAINT; Schema: public; Owner: setu
--

ALTER TABLE ONLY public.customers
    ADD CONSTRAINT customers_pkey PRIMARY KEY (id);


--
-- Name: dashboard_aging_buckets dashboard_aging_buckets_pkey; Type: CONSTRAINT; Schema: public; Owner: setu
--

ALTER TABLE ONLY public.dashboard_aging_buckets
    ADD CONSTRAINT dashboard_aging_buckets_pkey PRIMARY KEY (period_key, sort_order);


--
-- Name: dashboard_collection_series dashboard_collection_series_pkey; Type: CONSTRAINT; Schema: public; Owner: setu
--

ALTER TABLE ONLY public.dashboard_collection_series
    ADD CONSTRAINT dashboard_collection_series_pkey PRIMARY KEY (period_key, sort_order);


--
-- Name: dashboard_snapshots dashboard_snapshots_pkey; Type: CONSTRAINT; Schema: public; Owner: setu
--

ALTER TABLE ONLY public.dashboard_snapshots
    ADD CONSTRAINT dashboard_snapshots_pkey PRIMARY KEY (period_key);


--
-- Name: denylisted_domains denylisted_domains_domain_key; Type: CONSTRAINT; Schema: public; Owner: setu
--

ALTER TABLE ONLY public.denylisted_domains
    ADD CONSTRAINT denylisted_domains_domain_key UNIQUE (domain);


--
-- Name: denylisted_domains denylisted_domains_pkey; Type: CONSTRAINT; Schema: public; Owner: setu
--

ALTER TABLE ONLY public.denylisted_domains
    ADD CONSTRAINT denylisted_domains_pkey PRIMARY KEY (id);


--
-- Name: email_logs email_logs_pkey; Type: CONSTRAINT; Schema: public; Owner: setu
--

ALTER TABLE ONLY public.email_logs
    ADD CONSTRAINT email_logs_pkey PRIMARY KEY (id);


--
-- Name: employee_payments employee_payments_pkey; Type: CONSTRAINT; Schema: public; Owner: setu
--

ALTER TABLE ONLY public.employee_payments
    ADD CONSTRAINT employee_payments_pkey PRIMARY KEY (id);


--
-- Name: employee_payslips employee_payslips_employee_id_pay_period_label_key; Type: CONSTRAINT; Schema: public; Owner: setu
--

ALTER TABLE ONLY public.employee_payslips
    ADD CONSTRAINT employee_payslips_employee_id_pay_period_label_key UNIQUE (employee_id, pay_period_label);


--
-- Name: employee_payslips employee_payslips_pkey; Type: CONSTRAINT; Schema: public; Owner: setu
--

ALTER TABLE ONLY public.employee_payslips
    ADD CONSTRAINT employee_payslips_pkey PRIMARY KEY (id);


--
-- Name: employees employees_employee_code_key; Type: CONSTRAINT; Schema: public; Owner: setu
--

ALTER TABLE ONLY public.employees
    ADD CONSTRAINT employees_employee_code_key UNIQUE (employee_code);


--
-- Name: employees employees_pkey; Type: CONSTRAINT; Schema: public; Owner: setu
--

ALTER TABLE ONLY public.employees
    ADD CONSTRAINT employees_pkey PRIMARY KEY (id);


--
-- Name: events events_pkey; Type: CONSTRAINT; Schema: public; Owner: setu
--

ALTER TABLE ONLY public.events
    ADD CONSTRAINT events_pkey PRIMARY KEY (id);


--
-- Name: exception_candidates exception_candidates_pkey; Type: CONSTRAINT; Schema: public; Owner: setu
--

ALTER TABLE ONLY public.exception_candidates
    ADD CONSTRAINT exception_candidates_pkey PRIMARY KEY (exception_id, customer_id);


--
-- Name: exception_resolution_history exception_resolution_history_pkey; Type: CONSTRAINT; Schema: public; Owner: setu
--

ALTER TABLE ONLY public.exception_resolution_history
    ADD CONSTRAINT exception_resolution_history_pkey PRIMARY KEY (id);


--
-- Name: exceptions exceptions_pkey; Type: CONSTRAINT; Schema: public; Owner: setu
--

ALTER TABLE ONLY public.exceptions
    ADD CONSTRAINT exceptions_pkey PRIMARY KEY (id);


--
-- Name: feedback_submissions feedback_submissions_pkey; Type: CONSTRAINT; Schema: public; Owner: setu
--

ALTER TABLE ONLY public.feedback_submissions
    ADD CONSTRAINT feedback_submissions_pkey PRIMARY KEY (id);


--
-- Name: ingestion_items ingestion_items_pkey; Type: CONSTRAINT; Schema: public; Owner: setu
--

ALTER TABLE ONLY public.ingestion_items
    ADD CONSTRAINT ingestion_items_pkey PRIMARY KEY (id);


--
-- Name: ingestion_runs ingestion_runs_pkey; Type: CONSTRAINT; Schema: public; Owner: setu
--

ALTER TABLE ONLY public.ingestion_runs
    ADD CONSTRAINT ingestion_runs_pkey PRIMARY KEY (id);


--
-- Name: integration_states integration_states_pkey; Type: CONSTRAINT; Schema: public; Owner: setu
--

ALTER TABLE ONLY public.integration_states
    ADD CONSTRAINT integration_states_pkey PRIMARY KEY (integration_key);


--
-- Name: integration_sync_log integration_sync_log_pkey; Type: CONSTRAINT; Schema: public; Owner: setu
--

ALTER TABLE ONLY public.integration_sync_log
    ADD CONSTRAINT integration_sync_log_pkey PRIMARY KEY (id);


--
-- Name: invoice_reward_applications invoice_reward_applications_pkey; Type: CONSTRAINT; Schema: public; Owner: setu
--

ALTER TABLE ONLY public.invoice_reward_applications
    ADD CONSTRAINT invoice_reward_applications_pkey PRIMARY KEY (id);


--
-- Name: invoice_reward_applications invoice_reward_applications_reward_id_key; Type: CONSTRAINT; Schema: public; Owner: setu
--

ALTER TABLE ONLY public.invoice_reward_applications
    ADD CONSTRAINT invoice_reward_applications_reward_id_key UNIQUE (reward_id);


--
-- Name: invoices invoices_invoice_code_key; Type: CONSTRAINT; Schema: public; Owner: setu
--

ALTER TABLE ONLY public.invoices
    ADD CONSTRAINT invoices_invoice_code_key UNIQUE (invoice_code);


--
-- Name: invoices invoices_pkey; Type: CONSTRAINT; Schema: public; Owner: setu
--

ALTER TABLE ONLY public.invoices
    ADD CONSTRAINT invoices_pkey PRIMARY KEY (id);


--
-- Name: media_assignment_events media_assignment_events_pkey; Type: CONSTRAINT; Schema: public; Owner: setu
--

ALTER TABLE ONLY public.media_assignment_events
    ADD CONSTRAINT media_assignment_events_pkey PRIMARY KEY (id);


--
-- Name: media_assignments media_assignments_code_key; Type: CONSTRAINT; Schema: public; Owner: setu
--

ALTER TABLE ONLY public.media_assignments
    ADD CONSTRAINT media_assignments_code_key UNIQUE (code);


--
-- Name: media_assignments media_assignments_pkey; Type: CONSTRAINT; Schema: public; Owner: setu
--

ALTER TABLE ONLY public.media_assignments
    ADD CONSTRAINT media_assignments_pkey PRIMARY KEY (id);


--
-- Name: media_sessions media_sessions_pkey; Type: CONSTRAINT; Schema: public; Owner: setu
--

ALTER TABLE ONLY public.media_sessions
    ADD CONSTRAINT media_sessions_pkey PRIMARY KEY (id);


--
-- Name: media_users media_users_email_key; Type: CONSTRAINT; Schema: public; Owner: setu
--

ALTER TABLE ONLY public.media_users
    ADD CONSTRAINT media_users_email_key UNIQUE (email);


--
-- Name: media_users media_users_pkey; Type: CONSTRAINT; Schema: public; Owner: setu
--

ALTER TABLE ONLY public.media_users
    ADD CONSTRAINT media_users_pkey PRIMARY KEY (id);


--
-- Name: media_work_log media_work_log_pkey; Type: CONSTRAINT; Schema: public; Owner: setu
--

ALTER TABLE ONLY public.media_work_log
    ADD CONSTRAINT media_work_log_pkey PRIMARY KEY (id);


--
-- Name: other_expenses other_expenses_expense_code_key; Type: CONSTRAINT; Schema: public; Owner: setu
--

ALTER TABLE ONLY public.other_expenses
    ADD CONSTRAINT other_expenses_expense_code_key UNIQUE (expense_code);


--
-- Name: other_expenses other_expenses_pkey; Type: CONSTRAINT; Schema: public; Owner: setu
--

ALTER TABLE ONLY public.other_expenses
    ADD CONSTRAINT other_expenses_pkey PRIMARY KEY (id);


--
-- Name: payments payments_pkey; Type: CONSTRAINT; Schema: public; Owner: setu
--

ALTER TABLE ONLY public.payments
    ADD CONSTRAINT payments_pkey PRIMARY KEY (id);


--
-- Name: processed_messages processed_messages_pkey; Type: CONSTRAINT; Schema: public; Owner: setu
--

ALTER TABLE ONLY public.processed_messages
    ADD CONSTRAINT processed_messages_pkey PRIMARY KEY (message_id);


--
-- Name: recommendations recommendations_client_id_event_id_key; Type: CONSTRAINT; Schema: public; Owner: setu
--

ALTER TABLE ONLY public.recommendations
    ADD CONSTRAINT recommendations_client_id_event_id_key UNIQUE (client_id, event_id);


--
-- Name: recommendations recommendations_pkey; Type: CONSTRAINT; Schema: public; Owner: setu
--

ALTER TABLE ONLY public.recommendations
    ADD CONSTRAINT recommendations_pkey PRIMARY KEY (id);


--
-- Name: referral_events referral_events_pkey; Type: CONSTRAINT; Schema: public; Owner: setu
--

ALTER TABLE ONLY public.referral_events
    ADD CONSTRAINT referral_events_pkey PRIMARY KEY (id);


--
-- Name: referral_intake_events referral_intake_events_pkey; Type: CONSTRAINT; Schema: public; Owner: setu
--

ALTER TABLE ONLY public.referral_intake_events
    ADD CONSTRAINT referral_intake_events_pkey PRIMARY KEY (id);


--
-- Name: referral_intake referral_intake_pkey; Type: CONSTRAINT; Schema: public; Owner: setu
--

ALTER TABLE ONLY public.referral_intake
    ADD CONSTRAINT referral_intake_pkey PRIMARY KEY (id);


--
-- Name: referral_intake referral_intake_ref_code_key; Type: CONSTRAINT; Schema: public; Owner: setu
--

ALTER TABLE ONLY public.referral_intake
    ADD CONSTRAINT referral_intake_ref_code_key UNIQUE (ref_code);


--
-- Name: referral_intake_services referral_intake_services_intake_id_service_key_key; Type: CONSTRAINT; Schema: public; Owner: setu
--

ALTER TABLE ONLY public.referral_intake_services
    ADD CONSTRAINT referral_intake_services_intake_id_service_key_key UNIQUE (intake_id, service_key);


--
-- Name: referral_intake_services referral_intake_services_pkey; Type: CONSTRAINT; Schema: public; Owner: setu
--

ALTER TABLE ONLY public.referral_intake_services
    ADD CONSTRAINT referral_intake_services_pkey PRIMARY KEY (id);


--
-- Name: referral_parties referral_parties_pkey; Type: CONSTRAINT; Schema: public; Owner: setu
--

ALTER TABLE ONLY public.referral_parties
    ADD CONSTRAINT referral_parties_pkey PRIMARY KEY (id);


--
-- Name: referral_parties referral_parties_referral_code_key; Type: CONSTRAINT; Schema: public; Owner: setu
--

ALTER TABLE ONLY public.referral_parties
    ADD CONSTRAINT referral_parties_referral_code_key UNIQUE (referral_code);


--
-- Name: referral_payouts referral_payouts_pkey; Type: CONSTRAINT; Schema: public; Owner: setu
--

ALTER TABLE ONLY public.referral_payouts
    ADD CONSTRAINT referral_payouts_pkey PRIMARY KEY (id);


--
-- Name: referral_submissions referral_submissions_pkey; Type: CONSTRAINT; Schema: public; Owner: setu
--

ALTER TABLE ONLY public.referral_submissions
    ADD CONSTRAINT referral_submissions_pkey PRIMARY KEY (id);


--
-- Name: review_items review_items_pkey; Type: CONSTRAINT; Schema: public; Owner: setu
--

ALTER TABLE ONLY public.review_items
    ADD CONSTRAINT review_items_pkey PRIMARY KEY (id);


--
-- Name: schema_migrations schema_migrations_pkey; Type: CONSTRAINT; Schema: public; Owner: setu
--

ALTER TABLE ONLY public.schema_migrations
    ADD CONSTRAINT schema_migrations_pkey PRIMARY KEY (version);


--
-- Name: sessions sessions_pkey; Type: CONSTRAINT; Schema: public; Owner: setu
--

ALTER TABLE ONLY public.sessions
    ADD CONSTRAINT sessions_pkey PRIMARY KEY (id);


--
-- Name: source_pages source_pages_pkey; Type: CONSTRAINT; Schema: public; Owner: setu
--

ALTER TABLE ONLY public.source_pages
    ADD CONSTRAINT source_pages_pkey PRIMARY KEY (id);


--
-- Name: source_pages source_pages_source_id_url_key; Type: CONSTRAINT; Schema: public; Owner: setu
--

ALTER TABLE ONLY public.source_pages
    ADD CONSTRAINT source_pages_source_id_url_key UNIQUE (source_id, url);


--
-- Name: sources sources_pkey; Type: CONSTRAINT; Schema: public; Owner: setu
--

ALTER TABLE ONLY public.sources
    ADD CONSTRAINT sources_pkey PRIMARY KEY (id);


--
-- Name: system_settings system_settings_pkey; Type: CONSTRAINT; Schema: public; Owner: setu
--

ALTER TABLE ONLY public.system_settings
    ADD CONSTRAINT system_settings_pkey PRIMARY KEY (setting_key);


--
-- Name: users users_email_key; Type: CONSTRAINT; Schema: public; Owner: setu
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_email_key UNIQUE (email);


--
-- Name: users users_pkey; Type: CONSTRAINT; Schema: public; Owner: setu
--

ALTER TABLE ONLY public.users
    ADD CONSTRAINT users_pkey PRIMARY KEY (id);


--
-- Name: activity_events_created_at_idx; Type: INDEX; Schema: public; Owner: setu
--

CREATE INDEX activity_events_created_at_idx ON public.activity_events USING btree (created_at DESC);


--
-- Name: auth_audit_events_created_at_idx; Type: INDEX; Schema: public; Owner: setu
--

CREATE INDEX auth_audit_events_created_at_idx ON public.auth_audit_events USING btree (created_at DESC, id DESC);


--
-- Name: auth_audit_events_type_outcome_idx; Type: INDEX; Schema: public; Owner: setu
--

CREATE INDEX auth_audit_events_type_outcome_idx ON public.auth_audit_events USING btree (event_type, outcome, created_at DESC);


--
-- Name: auth_audit_events_username_idx; Type: INDEX; Schema: public; Owner: setu
--

CREATE INDEX auth_audit_events_username_idx ON public.auth_audit_events USING btree (username, created_at DESC) WHERE (username IS NOT NULL);


--
-- Name: business_contracts_owner_idx; Type: INDEX; Schema: public; Owner: setu
--

CREATE INDEX business_contracts_owner_idx ON public.business_contracts USING btree (owner_category, owner_id, created_at DESC, id DESC);


--
-- Name: business_contracts_search_idx; Type: INDEX; Schema: public; Owner: setu
--

CREATE INDEX business_contracts_search_idx ON public.business_contracts USING btree (owner_name, owner_code, file_name);


--
-- Name: business_contracts_storage_key_idx; Type: INDEX; Schema: public; Owner: setu
--

CREATE UNIQUE INDEX business_contracts_storage_key_idx ON public.business_contracts USING btree (storage_key);


--
-- Name: business_contracts_type_idx; Type: INDEX; Schema: public; Owner: setu
--

CREATE INDEX business_contracts_type_idx ON public.business_contracts USING btree (contract_type, created_at DESC);


--
-- Name: customer_aliases_email_idx; Type: INDEX; Schema: public; Owner: setu
--

CREATE INDEX customer_aliases_email_idx ON public.customer_aliases USING btree (normalized_email);


--
-- Name: customer_aliases_normalized_name_idx; Type: INDEX; Schema: public; Owner: setu
--

CREATE INDEX customer_aliases_normalized_name_idx ON public.customer_aliases USING btree (normalized_name);


--
-- Name: customer_aliases_phone_last4_idx; Type: INDEX; Schema: public; Owner: setu
--

CREATE INDEX customer_aliases_phone_last4_idx ON public.customer_aliases USING btree (phone_last4);


--
-- Name: customer_contracts_customer_created_idx; Type: INDEX; Schema: public; Owner: setu
--

CREATE INDEX customer_contracts_customer_created_idx ON public.customer_contracts USING btree (customer_id, created_at DESC, id DESC);


--
-- Name: customer_contracts_storage_key_idx; Type: INDEX; Schema: public; Owner: setu
--

CREATE UNIQUE INDEX customer_contracts_storage_key_idx ON public.customer_contracts USING btree (storage_key);


--
-- Name: customer_emails_normalized_email_idx; Type: INDEX; Schema: public; Owner: setu
--

CREATE INDEX customer_emails_normalized_email_idx ON public.customer_emails USING btree (normalized_email);


--
-- Name: customer_phones_last4_idx; Type: INDEX; Schema: public; Owner: setu
--

CREATE INDEX customer_phones_last4_idx ON public.customer_phones USING btree (phone_last4);


--
-- Name: customer_profiles_status_idx; Type: INDEX; Schema: public; Owner: setu
--

CREATE INDEX customer_profiles_status_idx ON public.customer_profiles USING btree (onboarding_status, onboarded_at DESC);


--
-- Name: customer_referrals_referred_status_idx; Type: INDEX; Schema: public; Owner: setu
--

CREATE INDEX customer_referrals_referred_status_idx ON public.customer_referrals USING btree (referred_customer_id, status, created_at DESC);


--
-- Name: customer_referrals_referrer_status_idx; Type: INDEX; Schema: public; Owner: setu
--

CREATE INDEX customer_referrals_referrer_status_idx ON public.customer_referrals USING btree (referrer_customer_id, status, created_at DESC);


--
-- Name: customer_reward_ledger_customer_status_idx; Type: INDEX; Schema: public; Owner: setu
--

CREATE INDEX customer_reward_ledger_customer_status_idx ON public.customer_reward_ledger USING btree (customer_id, status, earned_at DESC);


--
-- Name: customer_reward_ledger_referral_bonus_idx; Type: INDEX; Schema: public; Owner: setu
--

CREATE UNIQUE INDEX customer_reward_ledger_referral_bonus_idx ON public.customer_reward_ledger USING btree (referral_id, reward_type) WHERE (referral_id IS NOT NULL);


--
-- Name: customer_service_enrollments_customer_date_idx; Type: INDEX; Schema: public; Owner: setu
--

CREATE INDEX customer_service_enrollments_customer_date_idx ON public.customer_service_enrollments USING btree (customer_id, enrolled_at DESC, created_at DESC);


--
-- Name: customer_service_enrollments_service_code_idx; Type: INDEX; Schema: public; Owner: setu
--

CREATE INDEX customer_service_enrollments_service_code_idx ON public.customer_service_enrollments USING btree (service_code);


--
-- Name: customers_customer_code_idx; Type: INDEX; Schema: public; Owner: setu
--

CREATE UNIQUE INDEX customers_customer_code_idx ON public.customers USING btree (customer_code) WHERE (customer_code IS NOT NULL);


--
-- Name: customers_normalized_name_idx; Type: INDEX; Schema: public; Owner: setu
--

CREATE INDEX customers_normalized_name_idx ON public.customers USING btree (normalized_name);


--
-- Name: employee_payments_employee_idx; Type: INDEX; Schema: public; Owner: setu
--

CREATE INDEX employee_payments_employee_idx ON public.employee_payments USING btree (employee_id, payment_date DESC);


--
-- Name: employee_payments_region_idx; Type: INDEX; Schema: public; Owner: setu
--

CREATE INDEX employee_payments_region_idx ON public.employee_payments USING btree (region, payment_date DESC);


--
-- Name: employee_payments_status_idx; Type: INDEX; Schema: public; Owner: setu
--

CREATE INDEX employee_payments_status_idx ON public.employee_payments USING btree (status, payment_date DESC);


--
-- Name: employee_payslips_employee_idx; Type: INDEX; Schema: public; Owner: setu
--

CREATE INDEX employee_payslips_employee_idx ON public.employee_payslips USING btree (employee_id, period_start DESC, period_end DESC);


--
-- Name: employees_official_email_idx; Type: INDEX; Schema: public; Owner: setu
--

CREATE INDEX employees_official_email_idx ON public.employees USING btree (normalized_official_email);


--
-- Name: employees_official_mobile_idx; Type: INDEX; Schema: public; Owner: setu
--

CREATE INDEX employees_official_mobile_idx ON public.employees USING btree (official_mobile_digits);


--
-- Name: employees_personal_email_idx; Type: INDEX; Schema: public; Owner: setu
--

CREATE INDEX employees_personal_email_idx ON public.employees USING btree (normalized_personal_email);


--
-- Name: employees_personal_mobile_idx; Type: INDEX; Schema: public; Owner: setu
--

CREATE INDEX employees_personal_mobile_idx ON public.employees USING btree (personal_mobile_digits);


--
-- Name: employees_status_idx; Type: INDEX; Schema: public; Owner: setu
--

CREATE INDEX employees_status_idx ON public.employees USING btree (status, region, department);


--
-- Name: exception_resolution_history_customer_idx; Type: INDEX; Schema: public; Owner: setu
--

CREATE INDEX exception_resolution_history_customer_idx ON public.exception_resolution_history USING btree (resolved_customer_id, resolved_at DESC);


--
-- Name: exception_resolution_history_resolved_at_idx; Type: INDEX; Schema: public; Owner: setu
--

CREATE INDEX exception_resolution_history_resolved_at_idx ON public.exception_resolution_history USING btree (resolved_at DESC);


--
-- Name: exception_resolution_history_source_message_idx; Type: INDEX; Schema: public; Owner: setu
--

CREATE INDEX exception_resolution_history_source_message_idx ON public.exception_resolution_history USING btree (source_message_id, resolved_at DESC);


--
-- Name: exceptions_archived_idx; Type: INDEX; Schema: public; Owner: setu
--

CREATE INDEX exceptions_archived_idx ON public.exceptions USING btree (status, archived_at DESC, resolved_at DESC, created_at DESC);


--
-- Name: exceptions_deleted_idx; Type: INDEX; Schema: public; Owner: setu
--

CREATE INDEX exceptions_deleted_idx ON public.exceptions USING btree (status, deleted_at DESC, created_at DESC);


--
-- Name: exceptions_status_idx; Type: INDEX; Schema: public; Owner: setu
--

CREATE INDEX exceptions_status_idx ON public.exceptions USING btree (status, created_at DESC);


--
-- Name: feedback_submissions_customer_idx; Type: INDEX; Schema: public; Owner: setu
--

CREATE INDEX feedback_submissions_customer_idx ON public.feedback_submissions USING btree (customer_id, submitted_at DESC) WHERE (customer_id IS NOT NULL);


--
-- Name: feedback_submissions_email_idx; Type: INDEX; Schema: public; Owner: setu
--

CREATE INDEX feedback_submissions_email_idx ON public.feedback_submissions USING btree (normalized_email, submitted_at DESC);


--
-- Name: feedback_submissions_status_idx; Type: INDEX; Schema: public; Owner: setu
--

CREATE INDEX feedback_submissions_status_idx ON public.feedback_submissions USING btree (status, submitted_at DESC, created_at DESC);


--
-- Name: idx_clients_email; Type: INDEX; Schema: public; Owner: setu
--

CREATE INDEX idx_clients_email ON public.clients USING btree (email);


--
-- Name: idx_clients_lower_email; Type: INDEX; Schema: public; Owner: setu
--

CREATE INDEX idx_clients_lower_email ON public.clients USING btree (lower(email));


--
-- Name: idx_customer_referrals_legitimacy_status; Type: INDEX; Schema: public; Owner: setu
--

CREATE INDEX idx_customer_referrals_legitimacy_status ON public.customer_referrals USING btree (legitimacy_status);


--
-- Name: idx_customer_referrals_referral_code; Type: INDEX; Schema: public; Owner: setu
--

CREATE INDEX idx_customer_referrals_referral_code ON public.customer_referrals USING btree (referral_code);


--
-- Name: idx_customer_referrals_referrer_party_id; Type: INDEX; Schema: public; Owner: setu
--

CREATE INDEX idx_customer_referrals_referrer_party_id ON public.customer_referrals USING btree (referrer_party_id);


--
-- Name: idx_customer_reward_ledger_party_id; Type: INDEX; Schema: public; Owner: setu
--

CREATE INDEX idx_customer_reward_ledger_party_id ON public.customer_reward_ledger USING btree (party_id);


--
-- Name: idx_email_logs_client; Type: INDEX; Schema: public; Owner: setu
--

CREATE INDEX idx_email_logs_client ON public.email_logs USING btree (client_id);


--
-- Name: idx_events_category; Type: INDEX; Schema: public; Owner: setu
--

CREATE INDEX idx_events_category ON public.events USING btree (category);


--
-- Name: idx_events_deadline; Type: INDEX; Schema: public; Owner: setu
--

CREATE INDEX idx_events_deadline ON public.events USING btree (deadline);


--
-- Name: idx_ingestion_items_run; Type: INDEX; Schema: public; Owner: setu
--

CREATE INDEX idx_ingestion_items_run ON public.ingestion_items USING btree (run_id);


--
-- Name: idx_referral_events_created_at; Type: INDEX; Schema: public; Owner: setu
--

CREATE INDEX idx_referral_events_created_at ON public.referral_events USING btree (created_at);


--
-- Name: idx_referral_events_event_type; Type: INDEX; Schema: public; Owner: setu
--

CREATE INDEX idx_referral_events_event_type ON public.referral_events USING btree (event_type);


--
-- Name: idx_referral_events_referral_code; Type: INDEX; Schema: public; Owner: setu
--

CREATE INDEX idx_referral_events_referral_code ON public.referral_events USING btree (referral_code);


--
-- Name: idx_referral_events_referral_id; Type: INDEX; Schema: public; Owner: setu
--

CREATE INDEX idx_referral_events_referral_id ON public.referral_events USING btree (referral_id);


--
-- Name: idx_referral_parties_customer_id; Type: INDEX; Schema: public; Owner: setu
--

CREATE INDEX idx_referral_parties_customer_id ON public.referral_parties USING btree (customer_id);


--
-- Name: idx_referral_parties_email; Type: INDEX; Schema: public; Owner: setu
--

CREATE INDEX idx_referral_parties_email ON public.referral_parties USING btree (lower(email));


--
-- Name: idx_referral_parties_party_type; Type: INDEX; Schema: public; Owner: setu
--

CREATE INDEX idx_referral_parties_party_type ON public.referral_parties USING btree (party_type);


--
-- Name: idx_referral_parties_status; Type: INDEX; Schema: public; Owner: setu
--

CREATE INDEX idx_referral_parties_status ON public.referral_parties USING btree (status);


--
-- Name: idx_referral_payouts_party_id; Type: INDEX; Schema: public; Owner: setu
--

CREATE INDEX idx_referral_payouts_party_id ON public.referral_payouts USING btree (party_id);


--
-- Name: idx_referral_payouts_referral_id; Type: INDEX; Schema: public; Owner: setu
--

CREATE INDEX idx_referral_payouts_referral_id ON public.referral_payouts USING btree (referral_id);


--
-- Name: idx_referral_payouts_reward_ledger_id; Type: INDEX; Schema: public; Owner: setu
--

CREATE INDEX idx_referral_payouts_reward_ledger_id ON public.referral_payouts USING btree (reward_ledger_id);


--
-- Name: idx_referral_payouts_scheduled_at; Type: INDEX; Schema: public; Owner: setu
--

CREATE INDEX idx_referral_payouts_scheduled_at ON public.referral_payouts USING btree (scheduled_at);


--
-- Name: idx_referral_payouts_status; Type: INDEX; Schema: public; Owner: setu
--

CREATE INDEX idx_referral_payouts_status ON public.referral_payouts USING btree (payout_status);


--
-- Name: idx_referral_submissions_referrer_party_id; Type: INDEX; Schema: public; Owner: setu
--

CREATE INDEX idx_referral_submissions_referrer_party_id ON public.referral_submissions USING btree (referrer_party_id);


--
-- Name: idx_review_items_status; Type: INDEX; Schema: public; Owner: setu
--

CREATE INDEX idx_review_items_status ON public.review_items USING btree (status);


--
-- Name: idx_source_pages_source; Type: INDEX; Schema: public; Owner: setu
--

CREATE INDEX idx_source_pages_source ON public.source_pages USING btree (source_id);


--
-- Name: invoice_reward_applications_customer_idx; Type: INDEX; Schema: public; Owner: setu
--

CREATE INDEX invoice_reward_applications_customer_idx ON public.invoice_reward_applications USING btree (customer_id, created_at DESC);


--
-- Name: invoice_reward_applications_invoice_idx; Type: INDEX; Schema: public; Owner: setu
--

CREATE INDEX invoice_reward_applications_invoice_idx ON public.invoice_reward_applications USING btree (invoice_id, created_at DESC);


--
-- Name: invoices_customer_status_idx; Type: INDEX; Schema: public; Owner: setu
--

CREATE INDEX invoices_customer_status_idx ON public.invoices USING btree (customer_id, status);


--
-- Name: invoices_status_due_date_idx; Type: INDEX; Schema: public; Owner: setu
--

CREATE INDEX invoices_status_due_date_idx ON public.invoices USING btree (status, due_date DESC);


--
-- Name: ma_client_idx; Type: INDEX; Schema: public; Owner: setu
--

CREATE INDEX ma_client_idx ON public.media_assignments USING btree (discover_client_id);


--
-- Name: ma_status_idx; Type: INDEX; Schema: public; Owner: setu
--

CREATE INDEX ma_status_idx ON public.media_assignments USING btree (status, due_date);


--
-- Name: ma_writer_idx; Type: INDEX; Schema: public; Owner: setu
--

CREATE INDEX ma_writer_idx ON public.media_assignments USING btree (media_user_id, status);


--
-- Name: mae_assignment_idx; Type: INDEX; Schema: public; Owner: setu
--

CREATE INDEX mae_assignment_idx ON public.media_assignment_events USING btree (assignment_id, created_at DESC);


--
-- Name: media_sessions_user_idx; Type: INDEX; Schema: public; Owner: setu
--

CREATE INDEX media_sessions_user_idx ON public.media_sessions USING btree (media_user_id, expires_at);


--
-- Name: mwl_assignment_idx; Type: INDEX; Schema: public; Owner: setu
--

CREATE INDEX mwl_assignment_idx ON public.media_work_log USING btree (assignment_id, created_at DESC);


--
-- Name: mwl_writer_idx; Type: INDEX; Schema: public; Owner: setu
--

CREATE INDEX mwl_writer_idx ON public.media_work_log USING btree (media_user_id, created_at DESC);


--
-- Name: other_expenses_category_idx; Type: INDEX; Schema: public; Owner: setu
--

CREATE INDEX other_expenses_category_idx ON public.other_expenses USING btree (category, expense_date DESC);


--
-- Name: other_expenses_direction_idx; Type: INDEX; Schema: public; Owner: setu
--

CREATE INDEX other_expenses_direction_idx ON public.other_expenses USING btree (expense_direction, status, expense_date DESC);


--
-- Name: other_expenses_region_idx; Type: INDEX; Schema: public; Owner: setu
--

CREATE INDEX other_expenses_region_idx ON public.other_expenses USING btree (region, expense_date DESC);


--
-- Name: payments_confirmed_invoice_once_idx; Type: INDEX; Schema: public; Owner: setu
--

CREATE UNIQUE INDEX payments_confirmed_invoice_once_idx ON public.payments USING btree (invoice_id) WHERE ((invoice_id IS NOT NULL) AND (review_status = 'confirmed'::text));


--
-- Name: payments_confirmed_transaction_reference_once_idx; Type: INDEX; Schema: public; Owner: setu
--

CREATE UNIQUE INDEX payments_confirmed_transaction_reference_once_idx ON public.payments USING btree (source_provider, transaction_reference) WHERE ((transaction_reference IS NOT NULL) AND (review_status = 'confirmed'::text));


--
-- Name: payments_confirmed_zelle_transaction_reference_once_idx; Type: INDEX; Schema: public; Owner: setu
--

CREATE UNIQUE INDEX payments_confirmed_zelle_transaction_reference_once_idx ON public.payments USING btree (lower(transaction_reference)) WHERE ((transaction_reference IS NOT NULL) AND (review_status = 'confirmed'::text) AND (source_provider = ANY (ARRAY['gmail'::text, 'zelle'::text, 'manual_zelle'::text])));


--
-- Name: payments_duplicate_of_payment_id_idx; Type: INDEX; Schema: public; Owner: setu
--

CREATE INDEX payments_duplicate_of_payment_id_idx ON public.payments USING btree (duplicate_of_payment_id) WHERE (duplicate_of_payment_id IS NOT NULL);


--
-- Name: payments_match_status_idx; Type: INDEX; Schema: public; Owner: setu
--

CREATE INDEX payments_match_status_idx ON public.payments USING btree (match_status, created_at DESC);


--
-- Name: payments_review_status_idx; Type: INDEX; Schema: public; Owner: setu
--

CREATE INDEX payments_review_status_idx ON public.payments USING btree (review_status, created_at DESC);


--
-- Name: payments_source_message_id_idx; Type: INDEX; Schema: public; Owner: setu
--

CREATE UNIQUE INDEX payments_source_message_id_idx ON public.payments USING btree (source_message_id) WHERE (source_message_id IS NOT NULL);


--
-- Name: payments_transaction_reference_idx; Type: INDEX; Schema: public; Owner: setu
--

CREATE INDEX payments_transaction_reference_idx ON public.payments USING btree (transaction_reference);


--
-- Name: referral_intake_email_unique; Type: INDEX; Schema: public; Owner: setu
--

CREATE UNIQUE INDEX referral_intake_email_unique ON public.referral_intake USING btree (client_email_norm) WHERE ((client_email_norm IS NOT NULL) AND (status <> ALL (ARRAY['rejected'::text, 'duplicate'::text])));


--
-- Name: referral_intake_events_intake_idx; Type: INDEX; Schema: public; Owner: setu
--

CREATE INDEX referral_intake_events_intake_idx ON public.referral_intake_events USING btree (intake_id, created_at DESC);


--
-- Name: referral_intake_phone_unique; Type: INDEX; Schema: public; Owner: setu
--

CREATE UNIQUE INDEX referral_intake_phone_unique ON public.referral_intake USING btree (client_phone_norm) WHERE ((client_phone_norm IS NOT NULL) AND (status <> ALL (ARRAY['rejected'::text, 'duplicate'::text])));


--
-- Name: referral_intake_referrer_idx; Type: INDEX; Schema: public; Owner: setu
--

CREATE INDEX referral_intake_referrer_idx ON public.referral_intake USING btree (referrer_kind, referrer_party_id, created_at DESC);


--
-- Name: referral_intake_services_intake_idx; Type: INDEX; Schema: public; Owner: setu
--

CREATE INDEX referral_intake_services_intake_idx ON public.referral_intake_services USING btree (intake_id);


--
-- Name: referral_intake_status_idx; Type: INDEX; Schema: public; Owner: setu
--

CREATE INDEX referral_intake_status_idx ON public.referral_intake USING btree (status, created_at DESC);


--
-- Name: referral_submissions_open_email_idx; Type: INDEX; Schema: public; Owner: setu
--

CREATE UNIQUE INDEX referral_submissions_open_email_idx ON public.referral_submissions USING btree (referred_normalized_email) WHERE (status = 'submitted'::text);


--
-- Name: referral_submissions_open_phone_idx; Type: INDEX; Schema: public; Owner: setu
--

CREATE UNIQUE INDEX referral_submissions_open_phone_idx ON public.referral_submissions USING btree (referred_phone_digits) WHERE ((status = 'submitted'::text) AND (referred_phone_digits IS NOT NULL));


--
-- Name: referral_submissions_referrer_idx; Type: INDEX; Schema: public; Owner: setu
--

CREATE INDEX referral_submissions_referrer_idx ON public.referral_submissions USING btree (referrer_customer_id, status, submitted_at DESC);


--
-- Name: referral_submissions_status_idx; Type: INDEX; Schema: public; Owner: setu
--

CREATE INDEX referral_submissions_status_idx ON public.referral_submissions USING btree (status, submitted_at DESC, created_at DESC);


--
-- Name: applications applications_client_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: setu
--

ALTER TABLE ONLY public.applications
    ADD CONSTRAINT applications_client_id_fkey FOREIGN KEY (client_id) REFERENCES public.clients(id) ON DELETE CASCADE;


--
-- Name: applications applications_event_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: setu
--

ALTER TABLE ONLY public.applications
    ADD CONSTRAINT applications_event_id_fkey FOREIGN KEY (event_id) REFERENCES public.events(id) ON DELETE CASCADE;


--
-- Name: customer_aliases customer_aliases_customer_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: setu
--

ALTER TABLE ONLY public.customer_aliases
    ADD CONSTRAINT customer_aliases_customer_id_fkey FOREIGN KEY (customer_id) REFERENCES public.customers(id) ON DELETE CASCADE;


--
-- Name: customer_contracts customer_contracts_customer_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: setu
--

ALTER TABLE ONLY public.customer_contracts
    ADD CONSTRAINT customer_contracts_customer_id_fkey FOREIGN KEY (customer_id) REFERENCES public.customers(id) ON DELETE CASCADE;


--
-- Name: customer_emails customer_emails_customer_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: setu
--

ALTER TABLE ONLY public.customer_emails
    ADD CONSTRAINT customer_emails_customer_id_fkey FOREIGN KEY (customer_id) REFERENCES public.customers(id) ON DELETE CASCADE;


--
-- Name: customer_phones customer_phones_customer_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: setu
--

ALTER TABLE ONLY public.customer_phones
    ADD CONSTRAINT customer_phones_customer_id_fkey FOREIGN KEY (customer_id) REFERENCES public.customers(id) ON DELETE CASCADE;


--
-- Name: customer_profiles customer_profiles_customer_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: setu
--

ALTER TABLE ONLY public.customer_profiles
    ADD CONSTRAINT customer_profiles_customer_id_fkey FOREIGN KEY (customer_id) REFERENCES public.customers(id) ON DELETE CASCADE;


--
-- Name: customer_referrals customer_referrals_referred_customer_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: setu
--

ALTER TABLE ONLY public.customer_referrals
    ADD CONSTRAINT customer_referrals_referred_customer_id_fkey FOREIGN KEY (referred_customer_id) REFERENCES public.customers(id) ON DELETE CASCADE;


--
-- Name: customer_referrals customer_referrals_referrer_customer_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: setu
--

ALTER TABLE ONLY public.customer_referrals
    ADD CONSTRAINT customer_referrals_referrer_customer_id_fkey FOREIGN KEY (referrer_customer_id) REFERENCES public.customers(id) ON DELETE CASCADE;


--
-- Name: customer_referrals customer_referrals_referrer_party_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: setu
--

ALTER TABLE ONLY public.customer_referrals
    ADD CONSTRAINT customer_referrals_referrer_party_id_fkey FOREIGN KEY (referrer_party_id) REFERENCES public.referral_parties(id) ON DELETE SET NULL;


--
-- Name: customer_reward_ledger customer_reward_ledger_applied_invoice_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: setu
--

ALTER TABLE ONLY public.customer_reward_ledger
    ADD CONSTRAINT customer_reward_ledger_applied_invoice_id_fkey FOREIGN KEY (applied_invoice_id) REFERENCES public.invoices(id) ON DELETE SET NULL;


--
-- Name: customer_reward_ledger customer_reward_ledger_customer_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: setu
--

ALTER TABLE ONLY public.customer_reward_ledger
    ADD CONSTRAINT customer_reward_ledger_customer_id_fkey FOREIGN KEY (customer_id) REFERENCES public.customers(id) ON DELETE CASCADE;


--
-- Name: customer_reward_ledger customer_reward_ledger_party_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: setu
--

ALTER TABLE ONLY public.customer_reward_ledger
    ADD CONSTRAINT customer_reward_ledger_party_id_fkey FOREIGN KEY (party_id) REFERENCES public.referral_parties(id) ON DELETE SET NULL;


--
-- Name: customer_reward_ledger customer_reward_ledger_referral_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: setu
--

ALTER TABLE ONLY public.customer_reward_ledger
    ADD CONSTRAINT customer_reward_ledger_referral_id_fkey FOREIGN KEY (referral_id) REFERENCES public.customer_referrals(id) ON DELETE SET NULL;


--
-- Name: customer_service_enrollments customer_service_enrollments_customer_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: setu
--

ALTER TABLE ONLY public.customer_service_enrollments
    ADD CONSTRAINT customer_service_enrollments_customer_id_fkey FOREIGN KEY (customer_id) REFERENCES public.customers(id) ON DELETE CASCADE;


--
-- Name: customer_services customer_services_customer_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: setu
--

ALTER TABLE ONLY public.customer_services
    ADD CONSTRAINT customer_services_customer_id_fkey FOREIGN KEY (customer_id) REFERENCES public.customers(id) ON DELETE CASCADE;


--
-- Name: dashboard_aging_buckets dashboard_aging_buckets_period_key_fkey; Type: FK CONSTRAINT; Schema: public; Owner: setu
--

ALTER TABLE ONLY public.dashboard_aging_buckets
    ADD CONSTRAINT dashboard_aging_buckets_period_key_fkey FOREIGN KEY (period_key) REFERENCES public.dashboard_snapshots(period_key) ON DELETE CASCADE;


--
-- Name: dashboard_collection_series dashboard_collection_series_period_key_fkey; Type: FK CONSTRAINT; Schema: public; Owner: setu
--

ALTER TABLE ONLY public.dashboard_collection_series
    ADD CONSTRAINT dashboard_collection_series_period_key_fkey FOREIGN KEY (period_key) REFERENCES public.dashboard_snapshots(period_key) ON DELETE CASCADE;


--
-- Name: email_logs email_logs_client_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: setu
--

ALTER TABLE ONLY public.email_logs
    ADD CONSTRAINT email_logs_client_id_fkey FOREIGN KEY (client_id) REFERENCES public.clients(id) ON DELETE CASCADE;


--
-- Name: email_logs email_logs_event_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: setu
--

ALTER TABLE ONLY public.email_logs
    ADD CONSTRAINT email_logs_event_id_fkey FOREIGN KEY (event_id) REFERENCES public.events(id) ON DELETE SET NULL;


--
-- Name: email_logs email_logs_sent_by_fkey; Type: FK CONSTRAINT; Schema: public; Owner: setu
--

ALTER TABLE ONLY public.email_logs
    ADD CONSTRAINT email_logs_sent_by_fkey FOREIGN KEY (sent_by) REFERENCES public.users(id) ON DELETE SET NULL;


--
-- Name: employee_payments employee_payments_employee_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: setu
--

ALTER TABLE ONLY public.employee_payments
    ADD CONSTRAINT employee_payments_employee_id_fkey FOREIGN KEY (employee_id) REFERENCES public.employees(id) ON DELETE CASCADE;


--
-- Name: employee_payslips employee_payslips_employee_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: setu
--

ALTER TABLE ONLY public.employee_payslips
    ADD CONSTRAINT employee_payslips_employee_id_fkey FOREIGN KEY (employee_id) REFERENCES public.employees(id) ON DELETE CASCADE;


--
-- Name: events events_source_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: setu
--

ALTER TABLE ONLY public.events
    ADD CONSTRAINT events_source_id_fkey FOREIGN KEY (source_id) REFERENCES public.sources(id) ON DELETE SET NULL;


--
-- Name: exception_candidates exception_candidates_customer_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: setu
--

ALTER TABLE ONLY public.exception_candidates
    ADD CONSTRAINT exception_candidates_customer_id_fkey FOREIGN KEY (customer_id) REFERENCES public.customers(id);


--
-- Name: exception_candidates exception_candidates_exception_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: setu
--

ALTER TABLE ONLY public.exception_candidates
    ADD CONSTRAINT exception_candidates_exception_id_fkey FOREIGN KEY (exception_id) REFERENCES public.exceptions(id) ON DELETE CASCADE;


--
-- Name: exception_resolution_history exception_resolution_history_invoice_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: setu
--

ALTER TABLE ONLY public.exception_resolution_history
    ADD CONSTRAINT exception_resolution_history_invoice_id_fkey FOREIGN KEY (invoice_id) REFERENCES public.invoices(id) ON DELETE SET NULL;


--
-- Name: exception_resolution_history exception_resolution_history_resolved_customer_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: setu
--

ALTER TABLE ONLY public.exception_resolution_history
    ADD CONSTRAINT exception_resolution_history_resolved_customer_id_fkey FOREIGN KEY (resolved_customer_id) REFERENCES public.customers(id) ON DELETE SET NULL;


--
-- Name: exception_resolution_history exception_resolution_history_resolved_payment_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: setu
--

ALTER TABLE ONLY public.exception_resolution_history
    ADD CONSTRAINT exception_resolution_history_resolved_payment_id_fkey FOREIGN KEY (resolved_payment_id) REFERENCES public.payments(id) ON DELETE SET NULL;


--
-- Name: exceptions exceptions_invoice_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: setu
--

ALTER TABLE ONLY public.exceptions
    ADD CONSTRAINT exceptions_invoice_id_fkey FOREIGN KEY (invoice_id) REFERENCES public.invoices(id);


--
-- Name: feedback_submissions feedback_submissions_customer_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: setu
--

ALTER TABLE ONLY public.feedback_submissions
    ADD CONSTRAINT feedback_submissions_customer_id_fkey FOREIGN KEY (customer_id) REFERENCES public.customers(id) ON DELETE SET NULL;


--
-- Name: ingestion_items ingestion_items_event_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: setu
--

ALTER TABLE ONLY public.ingestion_items
    ADD CONSTRAINT ingestion_items_event_id_fkey FOREIGN KEY (event_id) REFERENCES public.events(id) ON DELETE SET NULL;


--
-- Name: ingestion_items ingestion_items_run_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: setu
--

ALTER TABLE ONLY public.ingestion_items
    ADD CONSTRAINT ingestion_items_run_id_fkey FOREIGN KEY (run_id) REFERENCES public.ingestion_runs(id) ON DELETE CASCADE;


--
-- Name: ingestion_items ingestion_items_source_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: setu
--

ALTER TABLE ONLY public.ingestion_items
    ADD CONSTRAINT ingestion_items_source_id_fkey FOREIGN KEY (source_id) REFERENCES public.sources(id) ON DELETE SET NULL;


--
-- Name: invoice_reward_applications invoice_reward_applications_customer_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: setu
--

ALTER TABLE ONLY public.invoice_reward_applications
    ADD CONSTRAINT invoice_reward_applications_customer_id_fkey FOREIGN KEY (customer_id) REFERENCES public.customers(id) ON DELETE CASCADE;


--
-- Name: invoice_reward_applications invoice_reward_applications_invoice_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: setu
--

ALTER TABLE ONLY public.invoice_reward_applications
    ADD CONSTRAINT invoice_reward_applications_invoice_id_fkey FOREIGN KEY (invoice_id) REFERENCES public.invoices(id) ON DELETE CASCADE;


--
-- Name: invoice_reward_applications invoice_reward_applications_reward_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: setu
--

ALTER TABLE ONLY public.invoice_reward_applications
    ADD CONSTRAINT invoice_reward_applications_reward_id_fkey FOREIGN KEY (reward_id) REFERENCES public.customer_reward_ledger(id) ON DELETE RESTRICT;


--
-- Name: invoices invoices_customer_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: setu
--

ALTER TABLE ONLY public.invoices
    ADD CONSTRAINT invoices_customer_id_fkey FOREIGN KEY (customer_id) REFERENCES public.customers(id);


--
-- Name: media_assignment_events media_assignment_events_assignment_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: setu
--

ALTER TABLE ONLY public.media_assignment_events
    ADD CONSTRAINT media_assignment_events_assignment_id_fkey FOREIGN KEY (assignment_id) REFERENCES public.media_assignments(id) ON DELETE CASCADE;


--
-- Name: media_assignments media_assignments_discover_client_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: setu
--

ALTER TABLE ONLY public.media_assignments
    ADD CONSTRAINT media_assignments_discover_client_id_fkey FOREIGN KEY (discover_client_id) REFERENCES public.clients(id) ON DELETE CASCADE;


--
-- Name: media_assignments media_assignments_media_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: setu
--

ALTER TABLE ONLY public.media_assignments
    ADD CONSTRAINT media_assignments_media_user_id_fkey FOREIGN KEY (media_user_id) REFERENCES public.media_users(id) ON DELETE SET NULL;


--
-- Name: media_sessions media_sessions_media_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: setu
--

ALTER TABLE ONLY public.media_sessions
    ADD CONSTRAINT media_sessions_media_user_id_fkey FOREIGN KEY (media_user_id) REFERENCES public.media_users(id) ON DELETE CASCADE;


--
-- Name: media_work_log media_work_log_assignment_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: setu
--

ALTER TABLE ONLY public.media_work_log
    ADD CONSTRAINT media_work_log_assignment_id_fkey FOREIGN KEY (assignment_id) REFERENCES public.media_assignments(id) ON DELETE CASCADE;


--
-- Name: media_work_log media_work_log_media_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: setu
--

ALTER TABLE ONLY public.media_work_log
    ADD CONSTRAINT media_work_log_media_user_id_fkey FOREIGN KEY (media_user_id) REFERENCES public.media_users(id);


--
-- Name: payments payments_customer_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: setu
--

ALTER TABLE ONLY public.payments
    ADD CONSTRAINT payments_customer_id_fkey FOREIGN KEY (customer_id) REFERENCES public.customers(id);


--
-- Name: payments payments_duplicate_of_payment_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: setu
--

ALTER TABLE ONLY public.payments
    ADD CONSTRAINT payments_duplicate_of_payment_id_fkey FOREIGN KEY (duplicate_of_payment_id) REFERENCES public.payments(id) ON DELETE SET NULL;


--
-- Name: payments payments_invoice_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: setu
--

ALTER TABLE ONLY public.payments
    ADD CONSTRAINT payments_invoice_id_fkey FOREIGN KEY (invoice_id) REFERENCES public.invoices(id);


--
-- Name: recommendations recommendations_client_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: setu
--

ALTER TABLE ONLY public.recommendations
    ADD CONSTRAINT recommendations_client_id_fkey FOREIGN KEY (client_id) REFERENCES public.clients(id) ON DELETE CASCADE;


--
-- Name: recommendations recommendations_event_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: setu
--

ALTER TABLE ONLY public.recommendations
    ADD CONSTRAINT recommendations_event_id_fkey FOREIGN KEY (event_id) REFERENCES public.events(id) ON DELETE CASCADE;


--
-- Name: referral_events referral_events_referral_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: setu
--

ALTER TABLE ONLY public.referral_events
    ADD CONSTRAINT referral_events_referral_id_fkey FOREIGN KEY (referral_id) REFERENCES public.customer_referrals(id) ON DELETE SET NULL;


--
-- Name: referral_intake referral_intake_created_payout_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: setu
--

ALTER TABLE ONLY public.referral_intake
    ADD CONSTRAINT referral_intake_created_payout_id_fkey FOREIGN KEY (created_payout_id) REFERENCES public.referral_payouts(id) ON DELETE SET NULL;


--
-- Name: referral_intake referral_intake_created_referral_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: setu
--

ALTER TABLE ONLY public.referral_intake
    ADD CONSTRAINT referral_intake_created_referral_id_fkey FOREIGN KEY (created_referral_id) REFERENCES public.customer_referrals(id) ON DELETE SET NULL;


--
-- Name: referral_intake referral_intake_created_reward_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: setu
--

ALTER TABLE ONLY public.referral_intake
    ADD CONSTRAINT referral_intake_created_reward_id_fkey FOREIGN KEY (created_reward_id) REFERENCES public.customer_reward_ledger(id) ON DELETE SET NULL;


--
-- Name: referral_intake referral_intake_duplicate_of_intake_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: setu
--

ALTER TABLE ONLY public.referral_intake
    ADD CONSTRAINT referral_intake_duplicate_of_intake_id_fkey FOREIGN KEY (duplicate_of_intake_id) REFERENCES public.referral_intake(id) ON DELETE SET NULL;


--
-- Name: referral_intake_events referral_intake_events_intake_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: setu
--

ALTER TABLE ONLY public.referral_intake_events
    ADD CONSTRAINT referral_intake_events_intake_id_fkey FOREIGN KEY (intake_id) REFERENCES public.referral_intake(id) ON DELETE CASCADE;


--
-- Name: referral_intake_services referral_intake_services_intake_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: setu
--

ALTER TABLE ONLY public.referral_intake_services
    ADD CONSTRAINT referral_intake_services_intake_id_fkey FOREIGN KEY (intake_id) REFERENCES public.referral_intake(id) ON DELETE CASCADE;


--
-- Name: referral_parties referral_parties_customer_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: setu
--

ALTER TABLE ONLY public.referral_parties
    ADD CONSTRAINT referral_parties_customer_id_fkey FOREIGN KEY (customer_id) REFERENCES public.customers(id) ON DELETE SET NULL;


--
-- Name: referral_payouts referral_payouts_party_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: setu
--

ALTER TABLE ONLY public.referral_payouts
    ADD CONSTRAINT referral_payouts_party_id_fkey FOREIGN KEY (party_id) REFERENCES public.referral_parties(id) ON DELETE RESTRICT;


--
-- Name: referral_payouts referral_payouts_referral_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: setu
--

ALTER TABLE ONLY public.referral_payouts
    ADD CONSTRAINT referral_payouts_referral_id_fkey FOREIGN KEY (referral_id) REFERENCES public.customer_referrals(id) ON DELETE SET NULL;


--
-- Name: referral_payouts referral_payouts_reward_ledger_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: setu
--

ALTER TABLE ONLY public.referral_payouts
    ADD CONSTRAINT referral_payouts_reward_ledger_id_fkey FOREIGN KEY (reward_ledger_id) REFERENCES public.customer_reward_ledger(id) ON DELETE SET NULL;


--
-- Name: referral_submissions referral_submissions_converted_customer_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: setu
--

ALTER TABLE ONLY public.referral_submissions
    ADD CONSTRAINT referral_submissions_converted_customer_id_fkey FOREIGN KEY (converted_customer_id) REFERENCES public.customers(id) ON DELETE SET NULL;


--
-- Name: referral_submissions referral_submissions_converted_referral_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: setu
--

ALTER TABLE ONLY public.referral_submissions
    ADD CONSTRAINT referral_submissions_converted_referral_id_fkey FOREIGN KEY (converted_referral_id) REFERENCES public.customer_referrals(id) ON DELETE SET NULL;


--
-- Name: referral_submissions referral_submissions_matched_customer_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: setu
--

ALTER TABLE ONLY public.referral_submissions
    ADD CONSTRAINT referral_submissions_matched_customer_id_fkey FOREIGN KEY (matched_customer_id) REFERENCES public.customers(id) ON DELETE SET NULL;


--
-- Name: referral_submissions referral_submissions_referrer_customer_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: setu
--

ALTER TABLE ONLY public.referral_submissions
    ADD CONSTRAINT referral_submissions_referrer_customer_id_fkey FOREIGN KEY (referrer_customer_id) REFERENCES public.customers(id) ON DELETE CASCADE;


--
-- Name: referral_submissions referral_submissions_referrer_party_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: setu
--

ALTER TABLE ONLY public.referral_submissions
    ADD CONSTRAINT referral_submissions_referrer_party_id_fkey FOREIGN KEY (referrer_party_id) REFERENCES public.referral_parties(id) ON DELETE SET NULL;


--
-- Name: review_items review_items_event_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: setu
--

ALTER TABLE ONLY public.review_items
    ADD CONSTRAINT review_items_event_id_fkey FOREIGN KEY (event_id) REFERENCES public.events(id) ON DELETE CASCADE;


--
-- Name: review_items review_items_run_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: setu
--

ALTER TABLE ONLY public.review_items
    ADD CONSTRAINT review_items_run_id_fkey FOREIGN KEY (run_id) REFERENCES public.ingestion_runs(id) ON DELETE SET NULL;


--
-- Name: review_items review_items_source_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: setu
--

ALTER TABLE ONLY public.review_items
    ADD CONSTRAINT review_items_source_id_fkey FOREIGN KEY (source_id) REFERENCES public.sources(id) ON DELETE SET NULL;


--
-- Name: sessions sessions_user_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: setu
--

ALTER TABLE ONLY public.sessions
    ADD CONSTRAINT sessions_user_id_fkey FOREIGN KEY (user_id) REFERENCES public.users(id) ON DELETE CASCADE;


--
-- Name: source_pages source_pages_source_id_fkey; Type: FK CONSTRAINT; Schema: public; Owner: setu
--

ALTER TABLE ONLY public.source_pages
    ADD CONSTRAINT source_pages_source_id_fkey FOREIGN KEY (source_id) REFERENCES public.sources(id) ON DELETE CASCADE;


--
-- PostgreSQL database dump complete
--

\unrestrict gp7uRi36ryf8EXDQpkf12HcaApMbPC99qUeKS9TNmR5ecc6TpjF95q8xnnghrzI

