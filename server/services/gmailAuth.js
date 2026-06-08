import fs from "node:fs/promises";
import { existsSync, readFileSync } from "node:fs";
import path from "node:path";
import { authenticate } from "@google-cloud/local-auth";
import { google } from "googleapis";

const SCOPES = ["https://www.googleapis.com/auth/gmail.readonly"];
const defaultCredentialsPath = path.join(process.cwd(), "server", "credentials", "gmail-oauth.json");
const defaultTokenPath = path.join(process.cwd(), "server", "credentials", "gmail-token.json");
const defaultAccountPath = path.join(process.cwd(), "server", "credentials", "gmail-account.json");

function normalizeAccountEmail(value) {
  const normalized = String(value ?? "").trim();
  return normalized.includes("@") ? normalized : null;
}

function readAccountMetadataFile(accountPath) {
  try {
    return JSON.parse(readFileSync(accountPath, "utf8"));
  } catch {
    return {};
  }
}

export function getGmailPaths() {
  return {
    credentialsPath: process.env.GMAIL_CREDENTIALS_PATH?.trim() || defaultCredentialsPath,
    tokenPath: process.env.GMAIL_TOKEN_PATH?.trim() || defaultTokenPath,
    accountPath: process.env.GMAIL_ACCOUNT_PATH?.trim() || defaultAccountPath,
  };
}

export function getGmailAccountMetadata() {
  const { accountPath } = getGmailPaths();
  const savedMetadata = readAccountMetadataFile(accountPath);
  const envAccountEmail = normalizeAccountEmail(
    process.env.GMAIL_SYNC_ACCOUNT_EMAIL ?? process.env.GMAIL_ACCOUNT_EMAIL ?? process.env.GMAIL_SYNC_EMAIL,
  );
  const accountEmail = normalizeAccountEmail(
    savedMetadata.accountEmail ?? savedMetadata.emailAddress ?? savedMetadata.email,
  );

  return {
    accountEmail: accountEmail ?? envAccountEmail,
    accountEmailLastVerifiedAt:
      savedMetadata.accountEmailLastVerifiedAt ?? savedMetadata.lastVerifiedAt ?? savedMetadata.verifiedAt ?? null,
    accountPath,
  };
}

export async function refreshGmailAccountMetadata(auth, gmailClient = null) {
  const gmail = gmailClient ?? google.gmail({ version: "v1", auth });
  const profile = await gmail.users.getProfile({ userId: "me" });
  const metadata = {
    accountEmail: normalizeAccountEmail(profile.data.emailAddress),
    accountEmailLastVerifiedAt: new Date().toISOString(),
  };
  const { accountPath } = getGmailPaths();

  await fs.mkdir(path.dirname(accountPath), { recursive: true });
  await fs.writeFile(accountPath, JSON.stringify(metadata, null, 2));
  await fs.chmod(accountPath, 0o600).catch(() => {});

  return metadata;
}

async function loadSavedCredentialsIfExist() {
  try {
    const { tokenPath } = getGmailPaths();
    const content = await fs.readFile(tokenPath, "utf8");
    return google.auth.fromJSON(JSON.parse(content));
  } catch {
    return null;
  }
}

function readCredentialClientId(content) {
  const parsed = typeof content === "string" ? JSON.parse(content) : content;
  const key = parsed?.installed || parsed?.web;
  return key?.client_id ?? null;
}

async function loadGmailClientKey() {
  const { credentialsPath } = getGmailPaths();
  const content = await fs.readFile(credentialsPath, "utf8");
  const parsed = JSON.parse(content);
  const key = parsed.installed || parsed.web;

  if (!key?.client_id || !key?.client_secret) {
    throw new Error("Gmail OAuth JSON must include client_id and client_secret.");
  }

  return {
    key,
    credentialsType: parsed.installed ? "installed" : "web",
  };
}

async function saveCredentials(client) {
  const { tokenPath } = getGmailPaths();
  const { key } = await loadGmailClientKey();

  if (!key?.client_id || !key?.client_secret || !client.credentials.refresh_token) {
    throw new Error("Gmail authorization completed, but refresh token could not be persisted.");
  }

  await fs.mkdir(path.dirname(tokenPath), { recursive: true });
  await fs.writeFile(
    tokenPath,
    JSON.stringify(
      {
        type: "authorized_user",
        client_id: key.client_id,
        client_secret: key.client_secret,
        refresh_token: client.credentials.refresh_token,
      },
      null,
      2,
    ),
  );
  await fs.chmod(tokenPath, 0o600).catch(() => {});
}

export async function saveGmailCredentialsFromPortal(credentialsPayload) {
  const credentials =
    typeof credentialsPayload === "string" ? JSON.parse(credentialsPayload) : credentialsPayload;
  const key = credentials?.installed || credentials?.web;

  if (!key?.client_id || !key?.client_secret) {
    throw new Error("Upload a valid Google OAuth client JSON file with client_id and client_secret.");
  }

  const { credentialsPath, tokenPath, accountPath } = getGmailPaths();
  const previousClientId = existsSync(credentialsPath)
    ? readCredentialClientId(readFileSync(credentialsPath, "utf8"))
    : null;
  const nextClientId = key.client_id;

  await fs.mkdir(path.dirname(credentialsPath), { recursive: true });
  await fs.writeFile(credentialsPath, JSON.stringify(credentials, null, 2));
  await fs.chmod(credentialsPath, 0o600).catch(() => {});

  if (previousClientId && previousClientId !== nextClientId) {
    await fs.rm(tokenPath, { force: true }).catch(() => {});
    await fs.rm(accountPath, { force: true }).catch(() => {});
  }

  return {
    credentialsType: credentials.installed ? "installed" : "web",
    clientChanged: Boolean(previousClientId && previousClientId !== nextClientId),
    redirectUris: key.redirect_uris ?? [],
  };
}

export async function createGmailAuthorizationUrl({ state, redirectUri }) {
  const { key } = await loadGmailClientKey();
  const oauth2Client = new google.auth.OAuth2(key.client_id, key.client_secret, redirectUri);

  return oauth2Client.generateAuthUrl({
    access_type: "offline",
    prompt: "consent",
    scope: SCOPES,
    state,
  });
}

export async function exchangeGmailAuthorizationCode({ code, redirectUri }) {
  const { key } = await loadGmailClientKey();
  const oauth2Client = new google.auth.OAuth2(key.client_id, key.client_secret, redirectUri);
  const { tokens } = await oauth2Client.getToken(code);
  oauth2Client.setCredentials(tokens);
  await saveCredentials(oauth2Client);
  return refreshGmailAccountMetadata(oauth2Client);
}

export async function deleteGmailCredentialsFromPortal() {
  const { credentialsPath, tokenPath, accountPath } = getGmailPaths();
  await Promise.all([
    fs.rm(credentialsPath, { force: true }).catch(() => {}),
    fs.rm(tokenPath, { force: true }).catch(() => {}),
    fs.rm(accountPath, { force: true }).catch(() => {}),
  ]);
}

export function getGmailIntegrationStatus() {
  const { credentialsPath, tokenPath } = getGmailPaths();
  const accountMetadata = getGmailAccountMetadata();
  return {
    configured: existsSync(credentialsPath),
    authorized: existsSync(tokenPath),
    accountEmail: accountMetadata.accountEmail,
    accountEmailLastVerifiedAt: accountMetadata.accountEmailLastVerifiedAt,
    credentialsPath,
    tokenPath,
  };
}

export function isGmailInvalidGrantError(error) {
  const parts = [
    error?.message,
    error?.code,
    error?.response?.data?.error,
    error?.response?.data?.error_description,
  ]
    .filter(Boolean)
    .map((part) => String(part).toLowerCase());

  return parts.some((part) => part.includes("invalid_grant"));
}

export function createGmailReauthorizationError() {
  const { tokenPath } = getGmailPaths();
  const error = new Error(
    `Gmail authorization expired or was revoked. Reauthorize the Zelle inbox by running \`npm run gmail:authorize\`. This will replace the local token at ${tokenPath}.`,
  );
  error.statusCode = 428;
  error.code = "GMAIL_REAUTH_REQUIRED";
  return error;
}

export async function authorizeGmail({ interactive = false } = {}) {
  const existingClient = await loadSavedCredentialsIfExist();
  if (existingClient) {
    return existingClient;
  }

  if (!interactive) {
    throw new Error(
      "Gmail is not authorized yet. Put your OAuth desktop credentials file in place and run `npm run gmail:authorize`.",
    );
  }

  const { credentialsPath } = getGmailPaths();
  const client = await authenticate({
    scopes: SCOPES,
    keyfilePath: credentialsPath,
  });

  if (client.credentials) {
    await saveCredentials(client);
    await refreshGmailAccountMetadata(client);
  }

  return client;
}
