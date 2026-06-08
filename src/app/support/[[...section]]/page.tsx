import { notFound } from "next/navigation";
import { SetuSupportPortal } from "@/components/SetuSupportPortal";

export const metadata = {
  title: "setu support",
};

const supportedSections = new Set(["", "tickets", "cost", "health", "knowledge", "audit"]);

export default async function SupportPage({
  params,
}: {
  params: Promise<{ section?: string[] }>;
}) {
  const { section = [] } = await params;
  const path = section.join("/");

  if (!supportedSections.has(path)) {
    notFound();
  }

  return <SetuSupportPortal />;
}
