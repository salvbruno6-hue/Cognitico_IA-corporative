"use client";

import { useEffect, useState } from "react";
import { callELOAuthorization } from "@/auth/eloAuthorization";

const REPOSITORY = "salvbruno6-hue/Cognitico_IA-corporative";
const SHA_PATTERN = /^[0-9a-f]{40}$/i;
type Candidate = { number: number; title: string; sha: string; url: string; draft: boolean };
type CandidateResponse = { available?: boolean; authority?: string; repository?: string; prs?: Candidate[]; reason?: string };

async function discoverPRs(accessToken: string): Promise<Candidate[]> {
  const response = await fetch("/api/governance/merge-candidates", {
    method: "POST", headers: { Authorization: `Bearer ${accessToken}` }, cache: "no-store",
  });
  const body: CandidateResponse = await response.json().catch(() => ({}));
  if (!response.ok || body.available !== true || body.authority !== "github" ||
      body.repository !== REPOSITORY || !Array.isArray(body.prs)) {
    throw new Error("Não foi possível consultar as PRs abertas no GitHub.");
  }
  return body.prs.filter(item => Number.isSafeInteger(item.number) && item.number > 0 &&
    SHA_PATTERN.test(item.sha) && typeof item.title === "string" &&
    item.url.startsWith(`https://github.com/${REPOSITORY}/pull/`));
}

type Props = { accessToken: string; previewMode?: boolean };

export function ELOAdminGrantPanel({ accessToken, previewMode = false }: Props) {
  const [bindingId, setBindingId] = useState("");
  const [githubLogin, setGithubLogin] = useState("");
  const [loadingContext, setLoadingContext] = useState(!previewMode);
  const [contextError, setContextError] = useState(previewMode ? "Prévia visual: faça login no ELO para consultar autorizações reais." : "");
  const [candidates, setCandidates] = useState<Candidate[]>([]);
  const [pr, setPr] = useState("");
  const [sha, setSha] = useState("");
  const duration = 300; // 5-minute, scoped grant; no manual expiry field.
  const [confirmedTarget, setConfirmedTarget] = useState<string | null>(null);
  const [busy, setBusy] = useState(false);
  const [result, setResult] = useState("");
  const target = `${bindingId.trim()}|${pr}|${sha.toLowerCase()}|${duration}`;
  const confirmed = confirmedTarget !== null && confirmedTarget === target;
  const selected = candidates.find(item => String(item.number) === pr && item.sha === sha);
  const valid = !previewMode && bindingId.trim().length > 0 && /^[1-9][0-9]*$/.test(pr) &&
    SHA_PATTERN.test(sha) && selected !== undefined && !selected.draft &&
    duration >= 60 && duration <= 3600 && confirmed;

  useEffect(() => {
    // A visual-only preview must never call elo-authz or GitHub with a missing session.
    if (previewMode) return;
    let active = true;
    setBindingId(""); setGithubLogin(""); setCandidates([]);
    setPr(""); setSha(""); setConfirmedTarget(null);
    setLoadingContext(true); setContextError(""); setResult("");
    void callELOAuthorization(accessToken, "get_merge_authorization_context", { repository: REPOSITORY })
      .then(async context => {
        if (!active) return;
        if (context.authorization_authority !== "elo-authz" ||
            context.repository !== REPOSITORY ||
            typeof context.binding_id !== "string" ||
            !/^[0-9a-f-]{36}$/i.test(context.binding_id)) {
          throw new Error("Vínculo administrativo não verificado pelo ELO.");
        }
        const prs = await discoverPRs(accessToken);
        if (!active) return;
        setBindingId(context.binding_id);
        setGithubLogin(typeof context.github_login === "string" ? context.github_login : "");
        setCandidates(prs);
        setConfirmedTarget(null);
      })
      .catch(error => {
        if (!active) return;
        setBindingId(""); setCandidates([]);
        setContextError(error instanceof Error ? error.message : "Central de Autorizações indisponível.");
      })
      .finally(() => { if (active) setLoadingContext(false); });
    return () => { active = false; };
  }, [accessToken, previewMode]);

  async function issueGrant() {
    if (previewMode || !valid || busy || loadingContext || !selected) return;
    setBusy(true); setResult("");
    try {
      // Re-read the real GitHub HEAD before requesting a SHA-bound grant.
      const refreshed = await discoverPRs(accessToken);
      const current = refreshed.find(item => item.number === selected.number);
      if (!current || current.draft || current.sha !== sha) {
        setCandidates(refreshed); setPr(""); setSha(""); setConfirmedTarget(null);
        throw new Error("A PR mudou ou não está mais disponível. Selecione novamente.");
      }
      const response = await callELOAuthorization(accessToken, "issue_authorization_grant", {
        repository: REPOSITORY,
        binding_id: bindingId.trim(),
        authorization_state: "elo-merge-authorized",
        operation: `merge_pr:${pr}:${sha.toLowerCase()}`,
        resource_id: sha.toLowerCase(),
        expires_in_seconds: duration,
      });
      const issuedGrant = response.grant as { grant_id?: string; expires_at?: string } | undefined;
      setResult(`Grant emitido pelo elo-authz: ${issuedGrant?.grant_id ?? "ID indisponível"}; expira em ${issuedGrant?.expires_at ?? "horário não informado"}. A emissão não executa merge.`);
      setConfirmedTarget(null);
    } catch (error) {
      setResult(`Autorização recusada: ${error instanceof Error ? error.message : "erro desconhecido"}`);
    } finally { setBusy(false); }
  }

  return (
    <section className="rounded-2xl border border-slate-200 bg-[var(--elo-panel)] p-5 shadow-sm" aria-label="Autorização administrativa canônica">
      <h2 className="font-semibold">Autorização administrativa de merge</h2>
      <p className="mt-2 text-sm text-slate-500">{previewMode ? "Prévia da interface: campos ilustram o fluxo, mas nenhuma PR, identidade ou autorização é consultada neste modo." : "Selecione uma PR real do GitHub. Apenas CANONICAL_ADMIN com sessão e vínculo ativos pode solicitar o grant. A lista não representa aprovação, PR-ready V2 ou conclusão dos gates."}</p>
      <div className="mt-4 space-y-3">
        <div className="rounded-lg border border-slate-200 bg-slate-50 p-3 text-sm" role="status">
          <div className="font-medium">Vínculo GitHub administrativo</div>
          <p className="mt-1 text-slate-600">{loadingContext ? "Verificando ELO Authorization e GitHub…" : bindingId ? `Verificado para ${githubLogin || "operador autorizado"}` : "Indisponível. Nenhum grant pode ser solicitado."}</p>
          {contextError && <p className="mt-1 text-red-700">{contextError}</p>}
        </div>
        <label className="block text-sm">Selecionar PR aberta no GitHub
          <select className="mt-1 w-full rounded-lg border border-slate-200 bg-white p-3" value={pr}
            disabled={previewMode || loadingContext || !bindingId || busy}
            onChange={event => {
              const value = event.target.value;
              const chosen = candidates.find(item => String(item.number) === value);
              setPr(value); setSha(chosen?.sha ?? ""); setConfirmedTarget(null); setResult("");
            }}>
            <option value="">{loadingContext ? "Carregando PRs…" : "Selecione uma PR"}</option>
            {candidates.map(item => <option key={`${item.number}:${item.sha}`} value={item.number}>#{item.number} · {item.title}{item.draft ? " (rascunho)" : ""}</option>)}
          </select>
        </label>
        {selected && <div className="rounded-lg border border-slate-200 p-3 text-sm">
          <p className="font-medium">PR #{selected.number}: {selected.title}</p>
          <p className="mt-1 break-all font-mono text-xs text-slate-500">HEAD: {selected.sha}</p>
          <a href={selected.url} target="_blank" rel="noopener noreferrer" className="mt-2 inline-block underline">Verificações e revisões no GitHub</a>
          {selected.draft && <p className="mt-2 text-red-700">PR em rascunho: autorização indisponível.</p>}
        </div>}
        {!loadingContext && bindingId && candidates.length === 0 &&
          <p className="text-sm text-slate-500">Nenhuma PR aberta foi devolvida nesta consulta. Isso não comprova ausência de solicitações pendentes.</p>}
      </div>
      <label className="mt-4 flex items-start gap-2 text-sm">
        <input type="checkbox" checked={confirmed} disabled={!selected || selected.draft || busy} onChange={e => setConfirmedTarget(e.target.checked ? target : null)} />
        Revisei os gates e confirmei aprovação independente para este SHA específico.
      </label>
      <button type="button" disabled={previewMode || !valid || busy || loadingContext} onClick={() => void issueGrant()}
        className="mt-4 rounded-lg bg-slate-900 px-4 py-2 text-sm font-semibold text-white disabled:opacity-40">
        {previewMode ? "Autorizar PR — indisponível na prévia" : busy ? "Validando no ELO…" : "Autorizar PR (emitir grant)"}
      </button>
      {previewMode && <p role="status" className="mt-3 text-sm text-slate-600">Somente leitura. Para operar, use o Workspace autenticado após os gates e o deploy de produção.</p>}
      {result && <p role="status" className="mt-3 break-words text-sm">{result}</p>}
      <p className="mt-3 text-xs text-slate-500">A consulta de PRs é somente leitura; a emissão passa exclusivamente pelo elo-authz. O grant expira em cinco minutos e não executa merge. A aprovação somente deve ocorrer após verificações independentes de segurança, PR-ready e CI.</p>
    </section>
  );
}
