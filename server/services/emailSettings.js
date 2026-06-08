import fs from "node:fs/promises";
import { existsSync, readFileSync } from "node:fs";
import path from "node:path";

const defaultSettingsPath = path.join(
  /* turbopackIgnore: true */ process.cwd(),
  "server",
  "credentials",
  "email-settings.json",
);

const CHANNELS = {
  invoiceReceipts: {
    label: "Invoice receipts",
    envPrefix: "SMTP",
  },
  otp: {
    label: "OTP delivery",
    envPrefix: "OTP_SMTP",
  },
};

function hasValue(value) {
  return Boolean(value && String(value).trim());
}

function normalizeChannelKey(channelKey) {
  if (!CHANNELS[channelKey]) {
    throw new Error("Unsupported email channel.");
  }

  return channelKey;
}

function getSettingsPath() {
  return process.env.EMAIL_SETTINGS_PATH?.trim() || defaultSettingsPath;
}

function readSettingsFile() {
  const settingsPath = getSettingsPath();
  if (!existsSync(settingsPath)) {
    return { channels: {} };
  }

  try {
    const parsed = JSON.parse(readFileSync(settingsPath, "utf8"));
    return {
      ...parsed,
      channels: parsed.channels ?? {},
    };
  } catch {
    return { channels: {} };
  }
}

async function writeSettingsFile(settings) {
  const settingsPath = getSettingsPath();
  await fs.mkdir(path.dirname(settingsPath), { recursive: true });
  await fs.writeFile(settingsPath, JSON.stringify(settings, null, 2));
  await fs.chmod(settingsPath, 0o600).catch(() => {});
}

async function persistSettings(settings) {
  if (!Object.keys(settings.channels ?? {}).length) {
    await fs.rm(getSettingsPath(), { force: true }).catch(() => {});
    return;
  }

  await writeSettingsFile(settings);
}

function readEnvChannel(channelKey) {
  const prefix = CHANNELS[channelKey].envPrefix;
  const env = process.env;

  if (channelKey === "invoiceReceipts" && hasValue(env.SMTP_URL)) {
    return {
      source: "env",
      smtpUrl: env.SMTP_URL.trim(),
      from: env.SMTP_FROM?.trim() || null,
      user: env.SMTP_USER?.trim() || null,
      host: env.SMTP_HOST?.trim() || null,
      port: env.SMTP_PORT?.trim() || null,
      secure: String(env.SMTP_SECURE || "").toLowerCase() === "true",
      passwordSet: true,
      usingConnectionUrl: true,
    };
  }

  return {
    source: "env",
    host: env[`${prefix}_HOST`]?.trim() || (channelKey === "invoiceReceipts" ? env.SMTP_HOST?.trim() : "") || null,
    port: env[`${prefix}_PORT`]?.trim() || (channelKey === "invoiceReceipts" ? env.SMTP_PORT?.trim() : "") || null,
    secure: String(
      env[`${prefix}_SECURE`] ?? (channelKey === "invoiceReceipts" ? env.SMTP_SECURE : ""),
    ).toLowerCase() === "true",
    user: env[`${prefix}_USER`]?.trim() || (channelKey === "invoiceReceipts" ? env.SMTP_USER?.trim() : "") || null,
    password: env[`${prefix}_PASS`] || (channelKey === "invoiceReceipts" ? env.SMTP_PASS : ""),
    from: env[`${prefix}_FROM`]?.trim() || (channelKey === "invoiceReceipts" ? env.SMTP_FROM?.trim() : "") || null,
    usingConnectionUrl: false,
  };
}

function mergeChannel(channelKey) {
  const settings = readSettingsFile();
  const envChannel = readEnvChannel(channelKey);
  const savedChannel = settings.channels?.[channelKey] ?? {};
  const merged = {
    ...envChannel,
    ...savedChannel,
    source: savedChannel.updatedAt ? "portal" : envChannel.source,
    secure: Boolean(savedChannel.updatedAt ? savedChannel.secure : envChannel.secure),
  };

  return {
    ...merged,
    passwordSet: hasValue(merged.password) || Boolean(merged.passwordSet),
  };
}

function sanitizeChannel(channelKey, channel) {
  const missing = [];

  if (!channel.usingConnectionUrl) {
    if (!hasValue(channel.host)) missing.push("SMTP_HOST");
    if (!hasValue(channel.port)) missing.push("SMTP_PORT");
    if (!hasValue(channel.user)) missing.push("SMTP_USER");
    if (!channel.passwordSet) missing.push("SMTP_PASS");
    if (!hasValue(channel.from)) missing.push("SMTP_FROM");
  }

  return {
    channelKey,
    label: CHANNELS[channelKey].label,
    configured: Boolean(channel.usingConnectionUrl || missing.length === 0),
    source: channel.source ?? "env",
    host: channel.host ?? null,
    port: channel.port ?? null,
    secure: Boolean(channel.secure),
    user: channel.user ?? null,
    from: channel.from ?? null,
    passwordSet: Boolean(channel.passwordSet),
    usingConnectionUrl: Boolean(channel.usingConnectionUrl),
    updatedAt: channel.updatedAt ?? null,
    updatedBy: channel.updatedBy ?? null,
    missing,
  };
}

export function getEmailChannelConfig(channelKey = "invoiceReceipts") {
  return mergeChannel(normalizeChannelKey(channelKey));
}

export function getEmailSettingsStatus() {
  const invoiceReceipts = sanitizeChannel("invoiceReceipts", mergeChannel("invoiceReceipts"));
  const otp = sanitizeChannel("otp", mergeChannel("otp"));

  return {
    configured: invoiceReceipts.configured,
    from: invoiceReceipts.from,
    host: invoiceReceipts.host,
    port: invoiceReceipts.port,
    user: invoiceReceipts.user,
    usingConnectionUrl: invoiceReceipts.usingConnectionUrl,
    missing: invoiceReceipts.missing,
    channels: {
      invoiceReceipts,
      otp,
    },
  };
}

export async function updateEmailChannelSettings(channelKey, config = {}, actingUsername = "unknown") {
  const normalizedChannelKey = normalizeChannelKey(channelKey);
  const settings = readSettingsFile();
  const existing = settings.channels?.[normalizedChannelKey] ?? {};
  const next = {
    ...existing,
    host: String(config.host ?? "").trim(),
    port: String(config.port ?? "").trim(),
    secure: Boolean(config.secure),
    user: String(config.user ?? "").trim(),
    from: String(config.from ?? "").trim(),
    updatedAt: new Date().toISOString(),
    updatedBy: actingUsername,
  };

  const password = String(config.password ?? "");
  if (hasValue(password)) {
    next.password = password.trim();
  } else if (existing.password) {
    next.password = existing.password;
  }

  if (!settings.channels) {
    settings.channels = {};
  }
  settings.channels[normalizedChannelKey] = next;
  await persistSettings(settings);

  return {
    message: `${CHANNELS[normalizedChannelKey].label} email settings saved.`,
    status: getEmailSettingsStatus(),
  };
}

export async function deleteEmailChannelSettings(channelKey) {
  const normalizedChannelKey = normalizeChannelKey(channelKey);
  const settings = readSettingsFile();

  if (settings.channels?.[normalizedChannelKey]) {
    delete settings.channels[normalizedChannelKey];
    await persistSettings(settings);
  }

  return {
    message: `${CHANNELS[normalizedChannelKey].label} saved settings cleared.`,
    status: getEmailSettingsStatus(),
  };
}
