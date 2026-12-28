"""Fail-closed UI contract checks: merge authority remains the canonical ELO #1177."""
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
PANEL = (ROOT / "apps/elo-web/src/components/elo-admin-grant-panel.tsx").read_text(encoding="utf-8")
AUTHZ = (ROOT / "supabase/functions/elo-authz/index.ts").read_text(encoding="utf-8")
ROUTE = (ROOT / "apps/elo-web/src/app/api/authorization/route.ts").read_text(encoding="utf-8")
CANDIDATES = (ROOT / "apps/elo-web/src/app/api/governance/merge-candidates/route.ts").read_text(encoding="utf-8")
COORDINATOR = (ROOT / ".github/workflows/elo-merge-coordinator.yml").read_text(encoding="utf-8")
DASHBOARD = (ROOT / "apps/elo-web/src/components/elo-dashboard.tsx").read_text(encoding="utf-8")
VISUAL_PREVIEW = (ROOT / "apps/elo-web/src/app/preview/governanca/page.tsx").read_text(encoding="utf-8")
WEB_HOME = (ROOT / "apps/elo-web/src/app/page.tsx").read_text(encoding="utf-8")
WEB_AUTH = (ROOT / "apps/elo-web/src/auth/ELOWebAuthBoundary.tsx").read_text(encoding="utf-8")


def test_admin_form_uses_existing_session_and_exact_pr_sha_resource():
    assert 'callELOAuthorization(accessToken, "issue_authorization_grant"' in PANEL
    assert 'authorization_state: "elo-merge-authorized"' in PANEL
    assert 'operation: "merge"' in PANEL
    assert 'resource_id: `pr:' in PANEL
    assert 'operation: `merge_pr:${pr}:${sha.toLowerCase()}`' not in PANEL
    assert 'resource_id: sha.toLowerCase()' not in PANEL
    assert 'expires_in_seconds: duration' in PANEL
    assert 'ELOAdminGrantPanel accessToken={accessToken}' in DASHBOARD
    assert 'activeNav === "Governança"' in DASHBOARD


def test_invalid_inputs_and_unconfirmed_review_cannot_request_grant():
    assert 'const SHA_PATTERN = /^[0-9a-f]{40}$/i;' in PANEL
    assert 'bindingId.trim().length > 0' in PANEL
    assert '/^[1-9][0-9]*$/.test(pr)' in PANEL
    assert 'SHA_PATTERN.test(sha)' in PANEL
    assert 'duration >= 60 && duration <= 3600 && confirmed' in PANEL
    assert 'if (previewMode || !valid || busy || loadingContext || !selected) return;' in PANEL
    assert 'Revisei os gates e confirmei aprovação independente' in PANEL


def test_form_does_not_merge_or_persist_sensitive_credentials():
    assert 'gh pr merge' not in PANEL
    assert 'localStorage' not in PANEL
    assert 'service_role' not in PANEL
    assert 'create_operator_binding' not in PANEL
    assert 'callELOAuthorization(accessToken, "issue_authorization_grant"' in PANEL


def test_admin_confirmation_cannot_be_reused_for_a_different_target():
    # Regression: P2 Codex finding on exact-head PR confirmation reuse.
    assert "const [confirmedTarget, setConfirmedTarget] = useState<string | null>(null);" in PANEL
    assert "const target = `${bindingId.trim()}|${pr}|${sha.toLowerCase()}|${duration}`;" in PANEL
    assert "const confirmed = confirmedTarget !== null && confirmedTarget === target;" in PANEL
    assert "checked={confirmed}" in PANEL
    assert "setConfirmedTarget(e.target.checked ? target : null)" in PANEL
    assert "setConfirmedTarget(null);" in PANEL
    assert "if (previewMode || !valid || busy || loadingContext || !selected) return;" in PANEL
    assert "duration >= 60 && duration <= 3600 && confirmed" in PANEL


def test_all_grant_target_changes_explicitly_clear_review_confirmation():
    for value_change in (
        "setPr(value); setSha(chosen?.sha ?? \"\"); setConfirmedTarget(null);",
        "setPr(\"\"); setSha(\"\"); setConfirmedTarget(null);",
    ):
        assert value_change in PANEL
    assert "setConfirmedTarget(null);" in PANEL
    assert "setConfirmed(" not in PANEL


def test_governance_consolidates_authorization_centre_without_fake_inbox():
    assert 'id="elo-governance-title"' in DASHBOARD
    assert 'Central de Autorizações' in DASHBOARD
    assert 'PRs abertas no GitHub — consulta informativa' in DASHBOARD
    assert 'Nenhuma contagem ou estado de solicitação é presumido.' in DASHBOARD
    assert 'O formulário abaixo não verifica automaticamente as revisões' in DASHBOARD
    assert 'O login no Workspace não autoriza merge.' in DASHBOARD
    assert 'ELOAdminGrantPanel accessToken={accessToken}' in DASHBOARD
    assert "Aprovar merge — indisponível" not in DASHBOARD


def test_admin_binding_is_automatically_loaded_from_canonical_authz():
    assert 'action==="get_merge_authorization_context"' in AUTHZ
    assert 'auth.roles.includes("CANONICAL_ADMIN")' in AUTHZ
    assert '.eq("identity_id",auth.identity.identity_id)' in AUTHZ
    assert '.eq("repository_full_name",repository).eq("active",true).limit(2)' in AUTHZ
    assert 'bindings.length!==1' in AUTHZ
    assert 'canonical_admin_self_binding_verified' in AUTHZ
    assert '"get_merge_authorization_context"' in ROUTE
    assert 'callELOAuthorization(accessToken, "get_merge_authorization_context"' in PANEL
    assert 'context.authorization_authority !== "elo-authz"' in PANEL
    assert 'context.repository !== REPOSITORY' in PANEL
    assert 'setBindingId(context.binding_id);' in PANEL
    assert 'onChange={e => { setBindingId(e.target.value);' not in PANEL
    assert 'disabled={previewMode || !valid || busy || loadingContext}' in PANEL


def test_selector_uses_live_github_pr_sha_without_manual_identifiers():
    assert 'fetch("/api/governance/merge-candidates"' in PANEL
    assert 'const selected = candidates.find(item => String(item.number) === pr && item.sha === sha);' in PANEL
    assert 'selected !== undefined && !selected.draft' in PANEL
    assert 'item.sha === sha' in PANEL
    assert '<select className=' in PANEL
    assert 'setSha(chosen?.sha ?? "");' in PANEL
    assert 'inputMode="numeric"' not in PANEL
    assert 'placeholder="40 caracteres' not in PANEL
    assert 'UUID do vínculo existente' not in PANEL
    assert 'const duration = 300;' in PANEL
    assert 'Revisei os gates e confirmei aprovação independente' in PANEL


def test_selector_fails_closed_if_pr_sha_changes_before_issuance():
    assert 'const refreshed = await discoverPRs(accessToken);' in PANEL
    assert 'current.draft || current.sha !== sha' in PANEL
    assert 'setCandidates(refreshed); setPr(""); setSha(""); setConfirmedTarget(null);' in PANEL
    assert 'if (previewMode || !valid || busy || loadingContext || !selected) return;' in PANEL
    assert 'onChange={e => setConfirmedTarget(e.target.checked ? target : null)}' in PANEL
    assert 'eligibility: "not_asserted"' in CANDIDATES
    assert 'A lista não representa aprovação' in PANEL


def test_github_discovery_adapter_enforces_canonical_admin_session_and_no_write():
    assert '"get_merge_authorization_context"' in CANDIDATES
    assert 'Authorization: authorization' in CANDIDATES
    assert 'verified.authorization_authority !== "elo-authz"' in CANDIDATES
    assert 'verified.repository !== REPOSITORY' in CANDIDATES
    assert 'https://api.github.com/repos/' in CANDIDATES
    assert 'item.state !== "open" || item.base?.ref !== "main"' in CANDIDATES
    assert 'SHA_PATTERN.test(item.head.sha)' in CANDIDATES
    assert 'cache: "no-store"' in CANDIDATES
    assert 'service_role' not in CANDIDATES
    assert 'issue_authorization_grant' not in CANDIDATES
    assert 'gh pr merge' not in CANDIDATES


def test_merge_coordinator_refuses_generic_grant_for_wrong_pr_or_sha():
    assert 'HEAD_SHA: ${{ steps.pr.outputs.sha }}' in COORDINATOR
    assert '--arg resource "$required_resource"' in COORDINATOR
    assert '.operation == "merge" and .metadata.resource_id == $resource' in COORDINATOR
    assert '--arg sha "$HEAD_SHA"' in COORDINATOR
    assert '.headRefOid == $sha' in COORDINATOR
    assert '--match-head-commit "$HEAD_SHA"' in COORDINATOR


def test_merge_requires_independent_review_and_head_scoped_bot_pr_ready():
    assert '.reviewDecision == "APPROVED"' in COORDINATOR
    assert '.commit.oid == $sha' in COORDINATOR
    assert '.author.login != $author' in COORDINATOR
    assert '.author.login == "github-actions[bot]"' in COORDINATOR
    assert 'ELO execution cycle reached PR-ready state. Commit " + $sha + " "' in COORDINATOR
    assert 'ELO Maintenance Coordinator: **APPROVED_FOR_MERGE**' in COORDINATOR

def test_visual_preview_is_restricted_to_vercel_preview_environment():
    assert 'process.env.VERCEL_ENV !== "preview"' in VISUAL_PREVIEW
    assert 'notFound()' in VISUAL_PREVIEW
    assert 'export const dynamic = "force-dynamic"' in VISUAL_PREVIEW
    assert 'robots: { index: false, follow: false }' in VISUAL_PREVIEW
    assert 'visualPreviewAvailable={process.env.VERCEL_ENV === "preview"}' in WEB_HOME


def test_visual_preview_is_explicitly_read_only_and_never_calls_authz():
    assert '<ELOAdminGrantPanel accessToken="" previewMode />' in VISUAL_PREVIEW
    assert 'if (previewMode) return;' in PANEL
    assert 'const valid = !previewMode && bindingId.trim().length > 0' in PANEL
    assert 'if (previewMode || !valid || busy || loadingContext || !selected) return;' in PANEL
    assert 'disabled={previewMode || !valid || busy || loadingContext}' in PANEL
    assert 'disabled={previewMode || loadingContext || !bindingId || busy}' in PANEL
    assert 'Somente leitura' in VISUAL_PREVIEW or 'somente leitura' in VISUAL_PREVIEW
    assert 'issue_authorization_grant' not in VISUAL_PREVIEW
    assert 'callELOAuthorization' not in VISUAL_PREVIEW


def test_visual_preview_link_does_not_bypass_operational_authentication():
    assert 'visualPreviewAvailable = false' in WEB_AUTH
    assert 'href="/preview/governanca"' in WEB_AUTH
    assert '{visualPreviewLink}' in WEB_AUTH
    assert 'await callELOAuthorization(token, "establish_session");' in WEB_AUTH
    assert 'await callELOAuthorization(token, "portal_access");' in WEB_AUTH
    assert 'return <EloDashboard accessToken={session.access_token}' in WEB_AUTH


def test_merge_grant_discovery_filters_exact_target_before_limit():
    # Reject unrelated grants before a row limit is applied.
    assert '--data-urlencode "operation=eq.merge"' in COORDINATOR
    assert '--data-urlencode "metadata->>resource_id=eq.${required_resource}"' in COORDINATOR
    assert '--data-urlencode "metadata->>issuer_role=eq.CANONICAL_ADMIN"' in COORDINATOR
    assert '--data-urlencode "expires_at=gt.${now_iso}"' in COORDINATOR
    assert '--data-urlencode "issued_at=lte.${now_iso}"' in COORDINATOR
    assert '--data-urlencode "revoked_at=is.null"' in COORDINATOR
    assert '--data-urlencode "order=issued_at.desc"' in COORDINATOR
    assert '--data-urlencode "limit=100"' in COORDINATOR
    assert COORDINATOR.index('--data-urlencode "metadata->>resource_id=eq.${required_resource}"') < COORDINATOR.index('--data-urlencode "limit=100"')
    assert 'limit=20' not in COORDINATOR


def test_independent_review_is_required_on_exact_authorized_commit():
    assert 'jq -e --arg author "$pr_author" --arg sha "${{ steps.pr.outputs.sha }}"' in COORDINATOR
    assert '.author.login != $author' in COORDINATOR
    assert '.commit.oid == $sha' in COORDINATOR

def test_merge_binding_lookup_preserves_encoded_repository_after_grant_query():
    # Codex P1 regression: dropping repo_encoded broke the binding query with set -u.
    assert 'binding_id=eq.${binding_id}' in COORDINATOR
    assert '--get "${binding_url}"' in COORDINATOR
    assert '--data-urlencode "repository_full_name=eq.${REPOSITORY}"' in COORDINATOR
    assert '--data-urlencode "active=eq.true"' in COORDINATOR
    assert 'repo_encoded' not in COORDINATOR


def test_workspace_requires_current_token_and_canonical_portal_permission():
    assert 'authorizedToken !== session.access_token' in WEB_AUTH
    assert 'permission.authorization_authority !== "elo-authz"' in WEB_AUTH
    assert 'permission.identity_id !== binding.identityId || permission.session_id !== binding.sessionId' in WEB_AUTH
    assert WEB_AUTH.index('const permission = await callELOAuthorization(token, "portal_access");') < WEB_AUTH.index('setAuthorizedToken(token);')
    assert 'revision.current === sessionRevision' in WEB_AUTH
    assert 'currentSession.current?.access_token === token' in WEB_AUTH
    assert 'if (!isCurrent()) return;' in WEB_AUTH


def test_refresh_validates_existing_session_and_does_not_establish_again():
    assert 'if (!binding || binding.userId !== userId)' in WEB_AUTH
    assert WEB_AUTH.index('if (!binding || binding.userId !== userId)') < WEB_AUTH.index('await callELOAuthorization(token, "establish_session");') < WEB_AUTH.index('const permission = await callELOAuthorization(token, "portal_access");')
    assert 'previous?.user.id !== nextSession?.user.id || !nextSession' in WEB_AUTH
    assert 'established.current = null;' in WEB_AUTH
    assert 'if (!active || observedEvent) return;' in WEB_AUTH
    assert 'revision.current += 1;' in WEB_AUTH
    assert 'setAuthorizedToken(null);' in WEB_AUTH
