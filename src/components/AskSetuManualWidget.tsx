"use client";

import { HelpCircle, X } from "lucide-react";
import { FormEvent, useEffect, useRef, useState } from "react";
import {
  buildAskSetuManualAnswer,
  getAskSetuManual,
  type AskSetuPortal,
} from "@/lib/askSetuManuals";

type AskSetuMessage = {
  id: string;
  role: "assistant" | "user";
  text: string;
};

type AskSetuManualWidgetProps = {
  portal: AskSetuPortal;
  badge?: string;
  meta?: string[];
};

function createMessage(role: AskSetuMessage["role"], text: string): AskSetuMessage {
  return {
    id: crypto.randomUUID(),
    role,
    text,
  };
}

export function AskSetuManualWidget({ portal, badge = "Guide", meta = [] }: AskSetuManualWidgetProps) {
  const manual = getAskSetuManual(portal);
  const [open, setOpen] = useState(false);
  const [input, setInput] = useState("");
  const [messages, setMessages] = useState<AskSetuMessage[]>(() => [
    createMessage(
      "assistant",
      `AskSetu can guide you through ${manual.title}: ${manual.subtitle}`,
    ),
  ]);
  const listRef = useRef<HTMLDivElement | null>(null);

  useEffect(() => {
    if (!open || !listRef.current) return;
    listRef.current.scrollTo({
      top: listRef.current.scrollHeight,
      behavior: "smooth",
    });
  }, [messages.length, open]);

  function submitAskSetu(question: string) {
    const trimmed = question.trim();
    if (!trimmed) return;

    setMessages((current) => [
      ...current,
      createMessage("user", trimmed),
      createMessage("assistant", buildAskSetuManualAnswer(portal, trimmed)),
    ]);
    setInput("");
    setOpen(true);
  }

  return (
    <div className={`ask-setu-shell ${open ? "open" : ""}`}>
      {open ? (
        <section className="ask-setu-panel">
          <div className="ask-setu-head">
            <div>
              <div className="ask-setu-kicker">Manual guide</div>
              <h3>Ask Setu</h3>
              <div className="ask-setu-sub">Read-only · portal education and workflow help</div>
            </div>
            <button className="ask-setu-close" type="button" onClick={() => setOpen(false)} aria-label="Close Ask Setu">
              <X size={16} />
            </button>
          </div>

          <div className="ask-setu-meta">
            <span>{manual.title}</span>
            {meta.map((item) => (
              <span key={item}>{item}</span>
            ))}
          </div>

          <div className="ask-setu-suggestions">
            {manual.suggestions.map((suggestion) => (
              <button className="ask-setu-chip" key={suggestion} type="button" onClick={() => submitAskSetu(suggestion)}>
                {suggestion}
              </button>
            ))}
          </div>

          <div className="ask-setu-messages" ref={listRef}>
            {messages.map((message) => (
              <div className={`ask-setu-message ${message.role}`} key={message.id}>
                <div className="ask-setu-message-role">{message.role === "user" ? "You" : "Setu"}</div>
                <div className="ask-setu-message-body">{message.text}</div>
              </div>
            ))}
          </div>

          <form
            className="ask-setu-form"
            onSubmit={(event: FormEvent<HTMLFormElement>) => {
              event.preventDefault();
              submitAskSetu(input);
            }}
          >
            <input
              className="ask-setu-input"
              placeholder={manual.placeholder}
              value={input}
              onChange={(event) => setInput(event.target.value)}
            />
            <button className="ask-setu-send" type="submit" disabled={!input.trim()}>
              Ask
            </button>
          </form>
        </section>
      ) : null}

      <button className="ask-setu-toggle" type="button" onClick={() => setOpen(!open)}>
        <HelpCircle size={17} />
        <span>Ask Setu</span>
        <strong>{badge}</strong>
      </button>
    </div>
  );
}
