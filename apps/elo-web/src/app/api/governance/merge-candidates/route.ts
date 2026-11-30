import { NextResponse } from "next/server";

const REPOSITORY = "salvbruno6-hue/Cognitico_IA-corporative";
const SHA_PATTERN = /^[0-9a-f]{40}$/i;

type GitHubPull = {
  number?: number; title?: string; state?: string; draft?: boolean;
  html_url?: string; head?: { sha?: string };
  base?: { ref?: string };
};
type Candidate = { number: number; title: string; sha: string; url: string; draft: boolean };

function json(payload: unknown, status = 200) {
  return NextResponse.json(payload, { status, headers: { "Cache-Control": "no-store" } });
}

export async function POST(request: Request) {
  const authorization = request.headers.get("authorization")?.trim() ?? "";
  if (!authorization.startsWith("Bearer ") || authorization.length <= 7)
    return json({ available: false, reason: "missing_bearer" }, 401);

  const supabaseUrl = process.env.NEXT_PUBLIC_SUPABASE_URL?.trim();
  if (!supabaseUrl) return json({ available: false, reason: "supabase_url_not_configured" }, 503);

  // Authentication, CANONICAL_ADMIN, active session and self-bound repository scope
  // are checked by the existing elo-authz authority, not by GitHub or the UI.
  let contextResponse: Response;
  try {
    contextResponse = await fetch("${supabaseUrl}" + "/functions/v1/elo-authz", {
      method: "POST", cache: "no-store",
      headers: { Authorization: authorization, "Content-Type": "application/json", "x-elo-request-id": crypto.randomUUID() },
      body: JSON.stringify({ action: "get_merge_authorization_context", repository: REPOSITORY }),
    });
  } catch {
    return json({ available: false, reason: "elo_authz_unavailable" }, 503);
  }
  const context: unknown = await contextResponse.json().catch(() => null);
  if (!contextResponse.ok || !context || typeof context !== "object")
    return json({ available: false, reason: "canonical_admin_context_unavailable" }, contextResponse.status === 401 || contextResponse.status === 403 ? contextResponse.status : 503);
  const verified = context as Record<string, unknown>;
  if (verified.authorized !== true || verified.authorization_authority !== "elo-authz" ||
      verified.repository !== REPOSITORY || typeof verified.binding_id !== "string")
    return json({ available: false, reason: "canonical_admin_context_unverified" }, 403);

  // Read-only GitHub discovery. Presence in this list does NOT certify merge gates,
  // PR-ready V2, specialist review, grant issuance, or merge authorization.
  let response: Response;
  try {
    response = await fetch(
      "https://api.github.com/repos/" + REPOSITORY + "/pulls?state=open&base=main&sort=updated&direction=desc&per_page=50",
      {
        cache: "no-store",
        headers: { Accept: "application/vnd.github+json", "User-Agent": "elo-web-governance", "X-GitHub-Api-Version": "2022-11-28" },
      },
    );
  } catch {
    return json({ available: false, reason: "github_unavailable" }, 503);
  }
  if (!response.ok) return json({ available: false, reason: "github_unavailable" }, 503);
  const payload: unknown = await response.json().catch(() => null);
  if (!Array.isArray(payload)) return json({ available: false, reason: "github_response_invalid" }, 503);

  const prs: Candidate[] = [];
  for (const item of payload as GitHubPull[]) {
    if (!item || !Number.isSafeInteger(item.number) || !item.number || item.number <= 0 ||
        item.state !== "open" || item.base?.ref !== "main" ||
        typeof item.head?.sha !== "string" || !SHA_PATTERN.test(item.head.sha) ||
        typeof item.title !== "string" || typeof item.html_url !== "string" ||
        !item.html_url.startsWith("https://github.com/" + REPOSITORY + "/pull/")) continue;
    prs.push({ number: item.number, title: item.title.slice(0, 220),
      sha: item.head.sha.toLowerCase(), url: item.html_url, draft: item.draft === true });
  }
  return json({ available: true, authority: "github", repository: REPOSITORY, prs,
    eligibility: "not_asserted", note: "Discovery only. Merge gates and PR-ready remain independent." });
}
