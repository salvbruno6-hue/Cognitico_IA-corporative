import { ELOWebAuthBoundary } from "@/auth/ELOWebAuthBoundary";

export const dynamic = "force-dynamic";

export default function HomePage() {
  // The visual preview entry is never exposed on the canonical production origin.
  return <ELOWebAuthBoundary visualPreviewAvailable={process.env.VERCEL_ENV === "preview"} />;
}
