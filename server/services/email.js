import nodemailer from "nodemailer";
import { renderInvoiceEmail, renderReceiptEmail } from "./templates.js";
import { buildReceiptPdfFilename, generateReceiptPdf } from "./receiptPdf.js";
import { getEmailChannelConfig, getEmailSettingsStatus } from "./emailSettings.js";

const cachedTransporters = new Map();

function isGmailTransport(config) {
  const host = String(config?.host || "").trim().toLowerCase();
  const user = String(config?.user || "").trim().toLowerCase();
  return host === "smtp.gmail.com" || user.endsWith("@gmail.com");
}

function getNormalizedSmtpPassword(config) {
  const raw = String(config?.password || "");
  const trimmed = raw.trim();

  if (isGmailTransport(config)) {
    return trimmed.replace(/\s+/g, "");
  }

  return trimmed;
}

function explainEmailError(error, config) {
  if (error?.code === "EAUTH" && isGmailTransport(config)) {
    const username = config?.user?.trim() || "your Gmail account";
    const authError = new Error(
      `Gmail rejected the outbound login for ${username}. Use a Google App Password, not the normal Gmail or Workspace password.`,
    );
    authError.statusCode = 400;
    return authError;
  }

  return error;
}

export function getEmailIntegrationStatus() {
  return getEmailSettingsStatus();
}

export function clearEmailTransportCache(channelKey = null) {
  if (channelKey) {
    cachedTransporters.delete(channelKey);
    return;
  }

  cachedTransporters.clear();
}

function getTransporter(channelKey = "invoiceReceipts") {
  if (cachedTransporters.has(channelKey)) {
    return cachedTransporters.get(channelKey);
  }

  const config = getEmailChannelConfig(channelKey);

  if (config.smtpUrl?.trim()) {
    const transporter = nodemailer.createTransport(config.smtpUrl.trim());
    const cached = { transporter, config };
    cachedTransporters.set(channelKey, cached);
    return cached;
  }

  if (!getEmailIntegrationStatus().channels?.[channelKey]?.configured) {
    throw new Error(
      "Email is not configured yet. Add SMTP settings to .env before sending real mail.",
    );
  }

  const transporter = nodemailer.createTransport({
    host: config.host.trim(),
    port: Number(config.port),
    secure: Boolean(config.secure),
    auth: {
      user: config.user.trim(),
      pass: getNormalizedSmtpPassword(config),
    },
  });
  const cached = { transporter, config };
  cachedTransporters.set(channelKey, cached);

  return cached;
}

async function sendMessage({ to, subject, text, html, attachments = [], channelKey = "invoiceReceipts" }) {
  const config = getEmailChannelConfig(channelKey);

  try {
    const { transporter } = getTransporter(channelKey);
    return await transporter.sendMail({
      from: config.from.trim(),
      to,
      subject,
      text,
      html,
      attachments,
    });
  } catch (error) {
    throw explainEmailError(error, config);
  }
}

export async function sendInvoiceEmail({ customer, invoice, to }) {
  const payload = renderInvoiceEmail({ customer, invoice });
  return sendMessage({
    to,
    ...payload,
  });
}

export async function sendReceiptEmail({ customer, payment, invoice, to }) {
  const payload = renderReceiptEmail({ customer, payment, invoice });
  const receiptPdf = await generateReceiptPdf({
    customer,
    payment,
    invoice,
    recipient: to,
  });
  return sendMessage({
    to,
    ...payload,
    attachments: [
      {
        filename: buildReceiptPdfFilename({ invoice, payment }),
        content: receiptPdf,
        contentType: "application/pdf",
      },
    ],
  });
}

export async function sendOtpEmail({ to, code, purpose = "Setu verification" }) {
  return sendMessage({
    channelKey: "otp",
    to,
    subject: `${purpose} code`,
    text: `Your ${purpose.toLowerCase()} code is ${code}.`,
    html: `<p>Your ${purpose.toLowerCase()} code is <strong>${code}</strong>.</p>`,
  });
}
