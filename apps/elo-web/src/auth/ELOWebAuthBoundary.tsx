"use client";

import { useCallback, useEffect, useRef, useState } from "react";
import { type Session } from "@supabase/supabase-js";
import { createClient } from "@/lib/supabase/client";
import { createOAuthFlow } from "@/auth/oauthFlow";
import { EloDashboard } from "@/components/elo-dashboard";
import { callELOAuthorization } from "@/auth/eloAuthorization";

function getSupabaseClient() {
  try { return createClient(); } catch { return null; }
}

function friendlyAuthError(message: string): string {
  const normalized = message.toLowerCase();
  if (normalized.includes("provider is not enabled") || (normalized.includes("unsupported provider") && normalized.includes("not enabled"))) {
    return "O login Google do ELO não está habilitado no Supabase Auth.";
  }
  return message;
}

function GoogleIcon() {
  return <span aria-hidden="true" className="text-base font-bold">G</span>;
}

export function ELOWebAuthBoundary({ visualPreviewAvailable = false }: { visualPreviewAvailable?: boolean }) {
  const [session, setSession] = useState<Session | null>(null);
  const [authorizedToken, setAuthorizedToken] = useState<string | null>(null);
  const [loading, setLoading] = useState(true);
  const [sessionRevision, setSessionRevision] = useState(0);
  const revision = useRef(0);
  const [error, setError] = useState<string | null>(null);
  const [signingIn, setSigningIn] = useState(false);
  const [workspaceOpen, setWorkspaceOpen] = useState(false);
  const autoStartConsumed = useRef(false);
  const oauthFlow = useRef<ReturnType<typeof createOAuthFlow> | null>(null);
  const currentSession = useRef<Session | null>(null);
  const established = useRef<{ userId: string; identityId: string; sessionId: string } | null>(null);

  useEffect(() => {
    let active = true;
    const supabase = getSupabaseClient();
    if (!supabase) {
      setError("ELO Web não está configurado: variáveis públicas do Supabase não foram definidas no ambiente.");
      setLoading(false);
      return () => { active = false; };
    }

    let observedEvent = false;
    function applySession(nextSession: Session | null) {
      if (!active) return;
      const previous = currentSession.current;
      currentSession.current = nextSession;
      if (previous?.user.id !== nextSession?.user.id || !nextSession) {
        established.current = null;
        setWorkspaceOpen(false);
      }
      if (previous?.access_token !== nextSession?.access_token || previous?.user.id !== nextSession?.user.id) {
        revision.current += 1;
        setSessionRevision(revision.current);
        setAuthorizedToken(null);
        setError(null);
        setLoading(Boolean(nextSession));
      }
      setSession(nextSession);
      if (!nextSession) setLoading(false);
    }

    const { data: authState } = supabase.auth.onAuthStateChange((_event, nextSession) => {
      observedEvent = true;
      applySession(nextSession);
    });

    // A newer auth event takes precedence over an older getSession response.
    void supabase.auth.getSession().then(({ data, error: sessionError }) => {
      if (!active || observedEvent) return;
      if (sessionError) {
        setError(friendlyAuthError(sessionError.message));
        setLoading(false);
        return;
      }
      applySession(data.session);
    }).catch(error => {
      if (!active || observedEvent) return;
      setError(friendlyAuthError(error instanceof Error ? error.message : "Não foi possível consultar a sessão."));
      setLoading(false);
    });

    return () => {
      active = false;
      authState.subscription.unsubscribe();
    };
  }, []);

  const token = session?.access_token;
  const userId = session?.user.id;
  useEffect(() => {
    if (!token || !userId) return;
    let active = true;
    const isCurrent = () => active && revision.current === sessionRevision && currentSession.current?.access_token === token &&
      currentSession.current?.user.id === userId;
    setLoading(true);
    setAuthorizedToken(null);

    void (async () => {
      try {
        // Only a new authenticated identity establishes a session. Refreshes
        // must validate the existing ELO session and never recreate a revoked one.
        let binding = established.current;
        if (!binding || binding.userId !== userId) {
          const receipt = await callELOAuthorization(token, "establish_session");
          if (!isCurrent()) return;
          if (receipt.authorization_authority !== "elo-authz" ||
              typeof receipt.identity_id !== "string" || !receipt.identity_id ||
              typeof receipt.session_id !== "string" || !receipt.session_id) {
            throw new Error("Sessão ELO não comprovada.");
          }
          binding = { userId, identityId: receipt.identity_id, sessionId: receipt.session_id };
          established.current = binding;
        }
        const permission = await callELOAuthorization(token, "portal_access");
        if (!isCurrent()) return;
        if (permission.authorization_authority !== "elo-authz" ||
            permission.identity_id !== binding.identityId || permission.session_id !== binding.sessionId) {
          throw new Error("A sessão ELO ou a permissão do portal mudou. Faça login novamente.");
        }
        setError(null);
        setAuthorizedToken(token);
      } catch (authorizationError) {
        if (!isCurrent()) return;
        setAuthorizedToken(null);
        setWorkspaceOpen(false);
        setError(authorizationError instanceof Error ? friendlyAuthError(authorizationError.message) : "Não foi possível autorizar o ELO.");
      } finally {
        if (isCurrent()) setLoading(false);
      }
    })();
    return () => { active = false; };
  }, [token, userId, sessionRevision]);

  const beginGoogleOAuth = useCallback(async () => {
    if (signingIn) return;
    setError(null);
    setSigningIn(true);
    const supabase = getSupabaseClient();
    if (!supabase) {
      setError("Cliente de autenticação do ELO não está configurado.");
      setSigningIn(false);
      return;
    }
    try {
      oauthFlow.current ??= createOAuthFlow(supabase.auth);
      await oauthFlow.current.start(window.location.origin);
    } catch (authError) {
      setError(friendlyAuthError(authError instanceof Error ? authError.message : "Falha no login Google."));
    } finally { setSigningIn(false); }
  }, [signingIn]);

  useEffect(() => {
    if (loading || signingIn || autoStartConsumed.current) return;
    const url = new URL(window.location.href);
    if (url.searchParams.get("start") !== "google") return;

    autoStartConsumed.current = true;
    url.searchParams.delete("start");
    window.history.replaceState({}, "", `${url.pathname}${url.search}${url.hash}`);

    if (!session && !error) void beginGoogleOAuth();
  }, [loading, session, signingIn, error, beginGoogleOAuth]);

  async function signOut() {
    setError(null);
    const supabase = getSupabaseClient();
    if (!supabase) return;
    try {
      if (session) await callELOAuthorization(session.access_token, "revoke_session");
      setAuthorizedToken(null);
      setWorkspaceOpen(false);
      const { error: signOutError } = await supabase.auth.signOut();
      if (signOutError) throw signOutError;
      setAuthorizedToken(null);
      established.current = null;
      currentSession.current = null;
      setWorkspaceOpen(false);
      setSession(null);
      window.location.assign("/");
    } catch (signOutError) {
      setError(signOutError instanceof Error ? friendlyAuthError(signOutError.message) : "Não foi possível encerrar a sessão do ELO.");
    }
  }

  if (loading) {
    return <main className="grid min-h-screen place-items-center bg-[var(--elo-bg)] text-[var(--elo-ink)]"><div className="text-sm text-slate-500">Inicializando ELO Cognitivo…</div></main>;
  }

  const visualPreviewLink = visualPreviewAvailable ? (
    <a href="/preview/governanca"
      className="mt-4 inline-flex w-full items-center justify-center rounded-xl border border-slate-300 px-4 py-3 text-sm font-semibold text-slate-700 underline-offset-4 hover:bg-slate-50 hover:underline focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-slate-900">
      Ver nova Governança — prévia somente leitura
    </a>
  ) : null;

  if (!session || authorizedToken !== session.access_token) {
    return <main className="grid min-h-screen place-items-center bg-[var(--elo-bg)] p-6 text-[var(--elo-ink)]"><section className="w-full max-w-md rounded-[2rem] border border-slate-200 bg-white p-8 text-center shadow-sm"><div className="mx-auto grid size-14 place-items-center rounded-2xl bg-slate-950 text-xl font-bold text-white">E</div><div className="mt-5 text-[10px] font-bold uppercase tracking-[.22em] text-slate-400">ELO · Inteligência corporativa</div><h1 className="mt-2 text-2xl font-semibold tracking-tight">Acesso ao ELO</h1><p className="mt-3 text-sm leading-6 text-slate-500">Entre com sua conta Google. Depois, o ELO Authorization valida sua identidade e permissões.</p>{error && <div className="mt-4 rounded-xl border border-red-100 bg-red-50 p-3 text-left text-sm text-red-700" role="alert"><div className="font-semibold">Não foi possível continuar</div><div className="mt-1 leading-5">{error}</div></div>}<button type="button" onClick={() => session ? window.location.reload() : void beginGoogleOAuth()} disabled={signingIn} className="mt-6 flex w-full items-center justify-center gap-3 rounded-xl border border-slate-200 bg-white px-5 py-3 text-sm font-semibold text-slate-800 shadow-sm hover:bg-slate-50 disabled:cursor-wait disabled:opacity-60"><GoogleIcon />{signingIn ? "Abrindo Google…" : session ? "Tentar autorização ELO novamente" : "Continuar com Google"}</button>{visualPreviewLink}</section></main>;
  }

  if (!workspaceOpen) {
    return <main className="grid min-h-screen place-items-center bg-[var(--elo-bg)] p-6 text-[var(--elo-ink)]"><section className="w-full max-w-xl rounded-[2rem] border border-slate-200 bg-white p-8 text-center shadow-sm"><div className="mx-auto grid size-14 place-items-center rounded-2xl bg-slate-950 text-xl font-bold text-white">E</div><div className="mt-5 text-[10px] font-bold uppercase tracking-[.22em] text-slate-400">WORKSPACE OPERACIONAL</div><h1 className="mt-2 text-2xl font-semibold tracking-tight">Acesso autorizado</h1><p className="mt-3 text-sm leading-6 text-slate-500">Autenticação Google, sessão Supabase e autorização ELO concluídas.</p><button type="button" onClick={() => setWorkspaceOpen(true)} className="mt-6 w-full rounded-xl bg-slate-900 px-5 py-3 text-sm font-semibold text-white shadow-sm hover:bg-slate-800">Abrir Workspace Operacional</button>{visualPreviewLink}</section></main>;
  }

  return <EloDashboard accessToken={session.access_token} onSignOut={() => void signOut()} />;
}
