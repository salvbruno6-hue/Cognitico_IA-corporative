"use client";

import { useEffect, useState } from "react";
import { callELOAuthorization } from "@/auth/eloAuthorization";

const REPOSITORY = "salvbruno6-hue/Cognitico_IA-corporative";
const SHA_PATTERN = /^[0-9a-f]{40}$/i;

export function ELOAdminGrantPanel({ accessToken }: { accessToken: string }) {
  const [bindingId, setBindingId] = useState("");
  const [githubLogin, setGithubLogin] = useState("");
  const [loadingContext, setLoadingContext] = useState(true);
  const [contextError, setContextError] = useState("");
  const [pr, setPr] = useState("");
  const [sha, setSha] = useState("");
  const [duration, setDuration] = useState(300);
  const [confirmedTarget, setConfirmedTarget] = useState<string | null>(null);
  const [busy, setBusy] = useState(false);
  const [result, setResult] = useState("");
  // Confirmation belongs to the full reviewed grant target, never merely to a checkbox.
  const target = `${bindingId.trim()}|${pr}|${sha.toLowerCase()}|${duration}`;
  const confirmed = confirmedTarget !== null && confirmedTarget === target;
  const valid = bindingId.trim().length > 0 && /^[1-9][0-9]*$/.test(pr) && SHA_PATTERN.test(sha) && duration >= 60 && duration <= 3600 && confirmed;

  useEffect(() => {
    let active = true;
    setBindingId("");
    setGithubLogin("");
    setConfirmedTarget(null);
    setLoadingContext(true);
    setContextError("");
    void callELOAuthorization(accessToken, "get_merge_authorization_context", { repository: REPOSITORY })
      .then(context => {
        if (!active) return;
        if (context.authorization_authority !== "elo-authz" ||
            context.repository !== REPOSITORY ||
            typeof context.binding_id !== "string" ||
            !/^[0-9a-f-]{36}$/i.test(context.binding_id)) {
          throw new Error("Vínculo administrativo não verificado pelo ELO.");
        }
        setBindingId(context.binding_id);
        setGithubLogin(typeof context.github_login === "string" ? context.github_login : "");
        setConfirmedTarget(null);
      })
      .catch(error => {
        if (!active) return;
        setBindingId("");
        setContextError(error instanceof Error ? error.message : "Autorização administrativa indisponível.");
      })
      .finally(() => { if (active) setLoadingContext(false); });
    return () => { active = false; };
  }, [accessToken]);

  async function issueGrant() {
    if (!valid || busy || loadingContext) return;
    setBusy(true);
    setResult("");
    try {
      const response = await callELOAuthorization(accessToken, "issue_authorization_grant", {
        repository: REPOSITORY,
        binding_id: bindingId.trim(),
        authorization_state: "elo-merge-authorized",
        operation: "merge",
        resource_id: `pr:${pr}@${sha.toLowerCase()}`,
        expires_in_seconds: duration,
      });
      const issuedGrant = response.grant as { grant_id?: string; expires_at?: string } | undefined;
      setResult(`Grant emitido pelo elo-authz: ${issuedGrant?.grant_id ?? "ID indisponível"}; expira em ${issuedGrant?.expires_at ?? "horário não informado"}. A emissão não executa merge.`);
      setConfirmedTarget(null);
    } catch (error) {
      setResult(`Autorização recusada: ${error instanceof Error ? error.message : "erro desconhecido"}`);
    } finally {
      setBusy(false);
    }
  }

  return (
    <section className="rounded-2xl border border-slate-200 bg-[var(--elo-panel)] p-5 shadow-sm" aria-label="Autorização administrativa canônica">
      <h2 className="font-semibold">Autorização administrativa de merge</h2>
      <p className="mt-2 text-sm text-slate-500">Emissão pela autoridade existente elo-authz. Somente CANONICAL_ADMIN com sessão ativa e escopo válido pode autorizar. Confirme a revisão independente e os gates no GitHub antes de emitir.</p>
      <div className="mt-4 grid gap-3 md:grid-cols-2">
        <div className="rounded-lg border border-slate-200 bg-slate-50 p-3 text-sm" role="status">
          <div className="font-medium">Vínculo GitHub administrativo</div>
          <p className="mt-1 text-slate-600">{loadingContext ? "Verificando com ELO Authorization…" : bindingId ? `Verificado para ${githubLogin || "operador autorizado"}` : "Indisponível. Nenhum grant pode ser solicitado."}</p>
          {contextError && <p className="mt-1 text-red-700">{contextError}</p>}
        </div>
        <label className="text-sm">Número da PR<input className="mt-1 w-full rounded-lg border p-2" inputMode="numeric" value={pr} onChange={e => { setPr(e.target.value); setConfirmedTarget(null); }} placeholder="1233" /></label>
        <label className="text-sm">SHA exato da PR<input className="mt-1 w-full rounded-lg border p-2 font-mono text-xs" value={sha} onChange={e => { setSha(e.target.value.trim()); setConfirmedTarget(null); }} placeholder="40 caracteres hexadecimais" /></label>
        <label className="text-sm">Validade (segundos, 60–3600)<input className="mt-1 w-full rounded-lg border p-2" type="number" min={60} max={3600} value={duration} onChange={e => { setDuration(Number(e.target.value)); setConfirmedTarget(null); }} /></label>
      </div>
      <label className="mt-4 flex items-start gap-2 text-sm"><input type="checkbox" checked={confirmed} onChange={e => setConfirmedTarget(e.target.checked ? target : null)} />Revisei os gates e confirmei aprovação independente para este SHA específico.</label>
      <button type="button" disabled={!valid || busy || loadingContext} onClick={() => void issueGrant()} className="mt-4 rounded-lg bg-slate-900 px-4 py-2 text-sm font-semibold text-white disabled:opacity-40">{busy ? "Validando no ELO…" : "Solicitar grant canônico"}</button>
      {result && <p role="status" className="mt-3 break-words text-sm">{result}</p>}
      <p className="mt-3 text-xs text-slate-500">O vínculo é obtido pelo elo-authz após verificar sua sessão e o papel CANONICAL_ADMIN. Este formulário não cria bindings, não armazena tokens e não realiza merge. A API valida identidade, papel, sessão, repositório e vínculo no servidor.</p>
    </section>
  );
}
