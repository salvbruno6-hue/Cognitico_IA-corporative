import "jsr:@supabase/functions-js/edge-runtime.d.ts";
import { createClient } from "https://esm.sh/@supabase/supabase-js@2";
import {
  hasEnterpriseTenantScope,
  isRegisteredGoogleIdentity,
  strategicActionRequiresStructuralAuthority,
  strategicCapabilityForAction,
  strategicReceiptExpiry,
  strategicResourceMatchesAction,
} from "./strategic_write.ts";

const SUPABASE_URL = Deno.env.get("SUPABASE_URL")!;
const SERVICE_ROLE_KEY = Deno.env.get("SUPABASE_SERVICE_ROLE_KEY")!;
const supabase = createClient(SUPABASE_URL, SERVICE_ROLE_KEY);
const CORS_HEADERS = {
  "Access-Control-Allow-Origin": "*",
  "Access-Control-Allow-Headers": "authorization, content-type, x-elo-request-id, apikey, x-client-info",
  "Access-Control-Allow-Methods": "POST, OPTIONS",
};

const ACTION_CAPABILITY: Record<string, string> = {
  read: "READ", consult: "READ", search: "READ", inspect: "READ",
  portal_access: "PORTAL_READ",
  modify_cognitive_identity: "ADMIN", modify_core: "CANONICAL_WRITE",
  modify_canonical_memory: "CANONICAL_WRITE", modify_security_policy: "ADMIN",
  change_permissions: "ADMIN", promote_to_core: "CANONICAL_WRITE",
  merge_protected_change: "APPROVE",
  lista_mae_insert: "LISTA_MAE_INSERT",
};

const AREA_CAPABILITIES: Record<string, string> = {
  consult: "PORTAL_READ",
  read: "PORTAL_READ",
  stock_read: "ALMX_READ",
  stock_insert: "ALMX_INSERT",
  stock_update: "ALMX_UPDATE",
  stock_adjust: "ALMX_ADJUST",
  pcp_read: "PCP_READ",
  pcp_update: "PCP_UPDATE",
};

const CRITICAL_ACTIONS = new Set([
  "modify_cognitive_identity","modify_core","modify_canonical_memory",
  "modify_security_policy","change_permissions","promote_to_core","merge_protected_change",
]);

function json(data: unknown, status = 200) {
  return new Response(JSON.stringify(data), {
    status,
    headers: {
      "Content-Type": "application/json", "Cache-Control": "no-store",
      ...CORS_HEADERS,
    },
  });
}

async function audit(identityId: string, sessionId: string | null, action: string, resource: string | null, decision: "ALLOW"|"DENY", reason: string, requestId: string) {
  const { error } = await supabase.from("elo_authorization_audit").insert({
    identity_id: identityId, session_id: sessionId, action, resource, decision, reason, request_id: requestId,
  });
  if (error) throw new Error("authorization_audit_write_failed");
}

async function authenticate(req: Request) {
  const header = req.headers.get("Authorization") ?? "";
  const token = header.startsWith("Bearer ") ? header.slice(7).trim() : "";
  if (!token) return { ok: false as const, reason: "missing_bearer" };

  const { data, error } = await supabase.auth.getUser(token);
  if (error || !data.user) return { ok: false as const, reason: "invalid_token" };

  const email = typeof data.user.email === "string" ? data.user.email.trim().toLowerCase() : "";
  if (!email) return { ok: false as const, reason: "authenticated_email_missing" };

  const { data: identity, error: identityError } = await supabase
    .from("elo_identity_registry")
    .select("identity_id,display_name,active,provider,provider_subject,enterprise_context,authorized_email,auth_user_id")
    .eq("auth_user_id", data.user.id).eq("active", true).maybeSingle();

  if (identityError) return { ok: false as const, reason: "identity_lookup_failed" };
  if (!identity) return { ok: false as const, reason: "operator_binding_missing" };
  if (identity.provider === "google" && String(identity.authorized_email ?? "").trim().toLowerCase() !== email) {
    return { ok: false as const, reason: "authorized_email_mismatch" };
  }

  const { data: roleRows, error: roleError } = await supabase
    .from("elo_identity_roles").select("role_id,elo_roles(code,active)").eq("identity_id", identity.identity_id);
  if (roleError) return { ok: false as const, reason: "role_lookup_failed" };

  const activeRoleRows = (roleRows ?? []).filter((r:any)=>r.elo_roles?.active===true);
  const roles = activeRoleRows.map((r:any)=>String(r.elo_roles.code));

  return {
    ok: true as const, user:data.user, email, identity, roles,
    roleIds:activeRoleRows.map((r:any)=>r.role_id).filter(Boolean),
  };
}

async function resolveActiveSession(identityId: string) {
  // Restrict to currently eligible sessions before LIMIT, so expired or
  // future-issued rows cannot hide an active authenticated ELO session.
  const now=Date.now();
  const nowISO=new Date(now).toISOString();
  const { data, error } = await supabase.from("elo_identity_sessions")
    .select("session_id,issued_at,expires_at,revoked_at,last_seen_at")
    .eq("identity_id", identityId)
    .is("revoked_at", null)
    .lte("issued_at", nowISO)
    .gt("expires_at", nowISO)
    .order("issued_at",{ascending:false}).limit(10);
  if (error) return { ok:false as const, reason:"session_lookup_failed" };
  // Re-evaluate after the awaited query: expiry may occur during IO.
  const verifiedAt=Date.now();
  const session=(data ?? []).find((s:any)=>{
    const i=Date.parse(String(s.issued_at)), e=Date.parse(String(s.expires_at));
    return Number.isFinite(i)&&Number.isFinite(e)&&i<=verifiedAt&&e>verifiedAt;
  });
  return session ? {ok:true as const,session} : {ok:false as const,reason:"active_elo_session_required"};
}

async function establishSession(identityId:string) {
  const existing=await resolveActiveSession(identityId);
  if(existing.ok) {
    const refreshedAt=new Date().toISOString();
    const {error}=await supabase.from("elo_identity_sessions").update({last_seen_at:refreshedAt}).eq("session_id",existing.session.session_id);
    if(error) return {ok:false as const,reason:"session_refresh_failed"};
    return {ok:true as const,session:{...existing.session,last_seen_at:refreshedAt},reused:true};
  }
  if(existing.reason!=="active_elo_session_required") return existing;
  const now=new Date(), expires=new Date(now.getTime()+8*60*60*1000);
  const {data,error}=await supabase.from("elo_identity_sessions").insert({
    identity_id:identityId,issued_at:now.toISOString(),expires_at:expires.toISOString(),
    revoked_at:null,last_seen_at:now.toISOString()
  }).select("session_id,issued_at,expires_at,revoked_at,last_seen_at").single();
  if(error||!data) return {ok:false as const,reason:"session_create_failed"};
  return {ok:true as const,session:data,reused:false};
}

async function revokeSession(identityId:string) {
  const {data,error}=await supabase.from("elo_identity_sessions").update({revoked_at:new Date().toISOString()})
    .eq("identity_id",identityId).is("revoked_at",null).select("session_id");
  return error ? {ok:false as const,reason:"session_revoke_failed"} : {ok:true as const,revoked:data?.length??0};
}

async function hasCapability(roleIds:string[], code:string) {
  if(!roleIds.length) return {ok:true as const,granted:false};
  const {data,error}=await supabase.from("elo_role_capabilities")
    .select("capability_id,elo_capabilities(code,active)").in("role_id",roleIds);
  if(error) return {ok:false as const,reason:"capability_lookup_failed"};
  return {ok:true as const,granted:(data??[]).some((r:any)=>r.elo_capabilities?.active===true&&r.elo_capabilities?.code===code)};
}

async function getScopes(identityId:string) {
  const {data,error}=await supabase.from("elo_identity_scopes")
    .select("elo_scopes(scope_id,scope_type,scope_key,description,active)").eq("identity_id",identityId);
  if(error) return {ok:false as const,reason:"scope_lookup_failed"};
  return {ok:true as const,scopes:(data??[]).map((r:any)=>r.elo_scopes).filter((s:any)=>s?.active===true)};
}

function isObjectiveContinuation(operation:string) {
  return operation.startsWith("continue_objective:");
}

async function resolveAuthorizationGrant(identityId:string, sessionId:string, state:string, operation:string, repository:string, resourceId:string, tenantId:string) {
  const allowed = new Set([
    "elo-execution-authorized",
    "elo-commit-authorized",
    "elo-merge-authorized",
  ]);
  if(!allowed.has(state)) return {ok:false as const,reason:"authorization_state_not_supported"};

  const continuation=isObjectiveContinuation(operation);
  const now=Date.now();
  // Scope at the database before LIMIT: otherwise newer unrelated or expired
  // grants can hide a valid exact resource/session grant (fail-closed starvation).
  const metadataScope=continuation
    ? {resource_id:resourceId,tenant_id:tenantId}
    : {resource_id:resourceId};
  const nowISO=new Date(now).toISOString();
  const {data,error}=await supabase.from("elo_authorization_grants")
    .select("grant_id,binding_id,session_id,authorization_state,operation,repository_full_name,issued_at,expires_at,revoked_at,metadata")
    .eq("identity_id",identityId)
    .eq("session_id",sessionId)
    .eq("authorization_state",state)
    .eq("operation",operation)
    .eq("repository_full_name",repository)
    .contains("metadata",metadataScope)
    .lte("issued_at",nowISO)
    .gt("expires_at",nowISO)
    .is("revoked_at",null)
    .order("issued_at",{ascending:false})
    .limit(10);

  if(error) return {ok:false as const,reason:"authorization_grant_lookup_failed"};
  // The SQL cutoff is a prefilter, not a perpetual grant of validity.
  const verifiedAt=Date.now();
  const grant=(data??[]).find((g:any)=>{
    const issued=Date.parse(String(g.issued_at));
    const expires=Date.parse(String(g.expires_at));
    const metadata=(g.metadata && typeof g.metadata==="object") ? g.metadata as Record<string,unknown> : {};
    const metadataResourceId=String(metadata.resource_id??"").trim();
    const metadataTenantId=String(metadata.tenant_id??"").trim();
    return Number.isFinite(issued)&&Number.isFinite(expires)&&issued<=verifiedAt&&expires>verifiedAt
      && metadataResourceId===resourceId
      && (!continuation || (Boolean(tenantId) && metadataTenantId===tenantId));
  });
  if(!grant) return {ok:false as const,reason:"authorization_state_not_granted"};

  const {data:binding,error:bindingError}=await supabase.from("elo_operator_github_bindings")
    .select("binding_id,identity_id,github_user_id,github_login,repository_full_name,operation_class,active")
    .eq("binding_id",grant.binding_id).eq("identity_id",identityId)
    .eq("repository_full_name",repository).eq("active",true).maybeSingle();

  if(bindingError) return {ok:false as const,reason:"operator_binding_lookup_failed"};
  if(!binding) return {ok:false as const,reason:"operator_binding_inactive"};

  // The binding lookup is also asynchronous; fail closed if the grant expired
  // between the first verification and the final authorization response.
  const finalAt=Date.now();
  if(Date.parse(String(grant.issued_at))>finalAt || Date.parse(String(grant.expires_at))<=finalAt)
    return {ok:false as const,reason:"authorization_state_not_granted"};
  return {ok:true as const,grant,binding};
}

Deno.serve(async(req:Request)=>{
  if(req.method==="OPTIONS") return new Response(null,{status:204,headers:CORS_HEADERS});
  if(req.method!=="POST") return json({error:"method_not_allowed"},405);
  const requestId=req.headers.get("x-elo-request-id")?.trim()||crypto.randomUUID();
  const auth=await authenticate(req);
  if(!auth.ok) return json({authorized:false,reason:auth.reason,request_id:requestId},auth.reason==="missing_bearer"||auth.reason==="invalid_token"?401:403);

  let body:any={}; try{body=await req.json();}catch{return json({authorized:false,reason:"invalid_json",request_id:requestId},400);}
  const action=typeof body.action==="string"&&body.action.trim()?body.action.trim():"read";
  const repository=typeof body.repository==="string"?body.repository.trim():"";

  if(action==="establish_session") {
    const established=await establishSession(auth.identity.identity_id);
    if(!established.ok){try{await audit(auth.identity.identity_id,null,action,null,"DENY",established.reason,requestId);}catch{return json({authorized:false,reason:"authorization_audit_write_failed",request_id:requestId},503);}return json({authorized:false,reason:established.reason,request_id:requestId},403);}
    try{await audit(auth.identity.identity_id,established.session.session_id,action,null,"ALLOW","authenticated_identity_session_established",requestId);}catch{return json({authorized:false,reason:"authorization_audit_write_failed",request_id:requestId},503);}
    return json({authorized:true,action,identity_id:auth.identity.identity_id,session_id:established.session.session_id,reused:established.reused,display_name:auth.identity.display_name,email:auth.email,provider:auth.identity.provider,request_id:requestId,authorization_authority:"elo-authz"});
  }

  if(action==="revoke_session") {
    const revoked=await revokeSession(auth.identity.identity_id);
    if(!revoked.ok)return json({authorized:false,reason:revoked.reason,request_id:requestId},503);
    try{await audit(auth.identity.identity_id,null,action,null,"ALLOW","authenticated_identity_sessions_revoked",requestId);}catch{return json({authorized:false,reason:"authorization_audit_write_failed",request_id:requestId},503);}
    return json({authorized:true,action,revoked:revoked.revoked,identity_id:auth.identity.identity_id,request_id:requestId,authorization_authority:"elo-authz"});
  }

  const session=await resolveActiveSession(auth.identity.identity_id);
  if(!session.ok) {
    try{await audit(auth.identity.identity_id,null,action,repository||null,"DENY",session.reason,requestId);}catch{}
    return json({authorized:false,reason:session.reason,request_id:requestId},403);
  }

  if(action==="authorize_strategic_write") {
    const strategicAction=typeof body.strategic_action==="string"?body.strategic_action.trim():"";
    const tenantId=typeof body.tenant_id==="string"?body.tenant_id.trim():"";
    const resourceRef=typeof body.resource_ref==="string"?body.resource_ref.trim():"";
    const capability=strategicCapabilityForAction(strategicAction);
    const strategicResource=resourceRef||strategicAction||"UNBOUND";
    const strategicAuditAction=strategicAction?`${action}:${strategicAction}`:action;
    const strategicAuditResource=`tenant:${tenantId||"UNBOUND"}|resource:${strategicResource}`;

    const denyStrategic=async(reason:string,status=403)=>{
      try{await audit(auth.identity.identity_id,session.session.session_id,strategicAuditAction,strategicAuditResource,"DENY",reason,requestId);}
      catch{return json({authorized:false,reason:"authorization_audit_write_failed",request_id:requestId},503);}
      return json({authorized:false,reason,action,strategic_action:strategicAction||null,tenant_id:tenantId||null,resource_ref:resourceRef||null,request_id:requestId,authorization_authority:"elo-authz"},status);
    };

    if(!strategicAction||!tenantId||!resourceRef)
      return await denyStrategic("strategic_action_tenant_resource_required",400);
    if(!capability)
      return await denyStrategic("strategic_action_not_supported",400);
    if(!strategicResourceMatchesAction(strategicAction,resourceRef))
      return await denyStrategic("strategic_action_resource_mismatch",400);
    if(!isRegisteredGoogleIdentity(auth.identity,auth.email))
      return await denyStrategic("registered_google_identity_required",403);
    if(strategicActionRequiresStructuralAuthority(strategicAction)&&!auth.roles.includes("CANONICAL_ADMIN"))
      return await denyStrategic("canonical_authority_required",403);

    const scopes=await getScopes(auth.identity.identity_id);
    if(!scopes.ok)return await denyStrategic(scopes.reason,503);
    if(!hasEnterpriseTenantScope(scopes.scopes,tenantId))
      return await denyStrategic("enterprise_tenant_scope_not_granted",403);

    const cap=await hasCapability(auth.roleIds,capability);
    if(!cap.ok)return await denyStrategic(cap.reason,503);
    if(!cap.granted)return await denyStrategic("strategic_capability_not_granted",403);

    const evidenceRef=`elo-authz:${requestId}`;
    const grantRef=evidenceRef;
    const expiresAt=strategicReceiptExpiry();
    try{await audit(auth.identity.identity_id,session.session.session_id,strategicAuditAction,strategicAuditResource,"ALLOW","strategic_identity_tenant_scope_capability_verified",requestId);}
    catch{return json({authorized:false,reason:"authorization_audit_write_failed",request_id:requestId},503);}

    return json({
      authorized:true,
      authorization_authority:"elo-authz",
      action,
      strategic_action:strategicAction,
      capability,
      tenant_id:tenantId,
      resource_ref:resourceRef,
      identity_id:auth.identity.identity_id,
      session_id:session.session.session_id,
      evidence_ref:evidenceRef,
      grant_ref:grantRef,
      expires_at:expiresAt,
      request_id:requestId,
    });
  }

  if(action==="check_authorization_state") {
    const state=typeof body.authorization_state==="string"?body.authorization_state.trim():"";
    const operation=typeof body.operation==="string"?body.operation.trim():"";
    const resourceId=typeof body.resource_id==="string"?body.resource_id.trim():"";
    const tenantId=typeof body.tenant_id==="string"?body.tenant_id.trim():"";
    const continuation=isObjectiveContinuation(operation);
    if(!state||!operation||!repository||!resourceId||continuation&&!tenantId)
      return json({authorized:false,reason:continuation?"authorization_state_operation_repository_resource_tenant_required":"authorization_state_operation_repository_resource_required",request_id:requestId},400);
    if(continuation && (state!=="elo-execution-authorized" || operation!==`continue_objective:${resourceId}`))
      return json({authorized:false,reason:"objective_continuation_grant_mismatch",request_id:requestId},400);

    if(continuation) {
      const scopes=await getScopes(auth.identity.identity_id);
      if(!scopes.ok)return json({authorized:false,reason:scopes.reason,request_id:requestId},503);
      if(!hasEnterpriseTenantScope(scopes.scopes,tenantId))
        return json({authorized:false,reason:"enterprise_tenant_scope_not_granted",request_id:requestId},403);
    }

    const grant=await resolveAuthorizationGrant(auth.identity.identity_id,session.session.session_id,state,operation,repository,resourceId,tenantId);
    if(!grant.ok){
      try{await audit(auth.identity.identity_id,session.session.session_id,action,repository,"DENY",grant.reason,requestId);}catch{}
      return json({authorized:false,reason:grant.reason,authorization_state:state,operation,repository,tenant_id:tenantId||null,request_id:requestId},403);
    }

    try{await audit(auth.identity.identity_id,session.session.session_id,action,repository,"ALLOW","explicit_authorization_state_verified",requestId);}
    catch{return json({authorized:false,reason:"authorization_audit_write_failed",request_id:requestId},503);}

    return json({
      authorized:true,
      action,
      authorization_state:state,
      operation,
      repository,
      tenant_id:tenantId||null,
      identity_id:auth.identity.identity_id,
      session_id:session.session.session_id,
      binding_id:grant.binding.binding_id,
      github_user_id:grant.binding.github_user_id,
      github_login:grant.binding.github_login,
      operation_class:grant.binding.operation_class,
      grant_id:grant.grant.grant_id,
      expires_at:grant.grant.expires_at,
      resource_id:resourceId,
      evidence_ref:`elo-authz:${requestId}`,
      request_id:requestId,
      authorization_authority:"elo-authz"
    });
  }

  if(action==="get_merge_authorization_context") {
    if(!auth.roles.includes("CANONICAL_ADMIN"))
      return json({authorized:false,reason:"canonical_authority_required",request_id:requestId},403);
    if(!repository)
      return json({authorized:false,reason:"repository_required",request_id:requestId},400);
    const issuerScopes=await getScopes(auth.identity.identity_id);
    if(!issuerScopes.ok)
      return json({authorized:false,reason:issuerScopes.reason,request_id:requestId},503);
    if(!issuerScopes.scopes.some((s:any)=>s.scope_key===repository))
      return json({authorized:false,reason:"repository_out_of_scope",request_id:requestId},403);
    const {data:bindings,error:bindingError}=await supabase.from("elo_operator_github_bindings")
      .select("binding_id,github_login,repository_full_name,operation_class")
      .eq("identity_id",auth.identity.identity_id)
      .eq("repository_full_name",repository).eq("active",true).limit(2);
    if(bindingError)
      return json({authorized:false,reason:"operator_binding_lookup_failed",request_id:requestId},503);
    // Only expose the authenticated admin's unique, existing repository binding.
    if(!bindings||bindings.length!==1)
      return json({authorized:false,reason:"canonical_admin_binding_not_unique_or_missing",request_id:requestId},403);
    try{await audit(auth.identity.identity_id,session.session.session_id,action,repository,"ALLOW","canonical_admin_self_binding_verified",requestId);}
    catch{return json({authorized:false,reason:"authorization_audit_write_failed",request_id:requestId},503);}
    return json({authorized:true,action,authorization_authority:"elo-authz",
      identity_id:auth.identity.identity_id,session_id:session.session.session_id,
      repository:bindings[0].repository_full_name,binding_id:bindings[0].binding_id,
      github_login:bindings[0].github_login,operation_class:bindings[0].operation_class,
      request_id:requestId});
  }

  if(action==="create_operator_binding" || action==="issue_authorization_grant") {
    if(!auth.roles.includes("CANONICAL_ADMIN"))
      return json({authorized:false,reason:"canonical_authority_required",request_id:requestId},403);

    if(!repository)
      return json({authorized:false,reason:"repository_required",request_id:requestId},400);

    const issuerScopes=await getScopes(auth.identity.identity_id);
    if(!issuerScopes.ok)
      return json({authorized:false,reason:issuerScopes.reason,request_id:requestId},403);
    if(!issuerScopes.scopes.some((s:any)=>s.scope_key===repository))
      return json({authorized:false,reason:"repository_out_of_scope",request_id:requestId},403);

    if(action==="create_operator_binding") {
      const targetIdentityId=typeof body.identity_id==="string"?body.identity_id.trim():"";
      const githubUserId=Number(body.github_user_id);
      const githubLogin=typeof body.github_login==="string"?body.github_login.trim():"";
      const operationClass=typeof body.operation_class==="string"?body.operation_class.trim():"";
      if(!targetIdentityId||!Number.isSafeInteger(githubUserId)||githubUserId<=0||!githubLogin||!["OPERATIONAL","STRUCTURAL"].includes(operationClass))
        return json({authorized:false,reason:"binding_identity_github_repository_operation_class_required",request_id:requestId},400);

      const {data:target,error:targetError}=await supabase.from("elo_identity_registry")
        .select("identity_id,active").eq("identity_id",targetIdentityId).eq("active",true).maybeSingle();
      if(targetError)return json({authorized:false,reason:"target_identity_lookup_failed",request_id:requestId},503);
      if(!target)return json({authorized:false,reason:"target_identity_inactive",request_id:requestId},403);

      const {data:existing,error:existingError}=await supabase.from("elo_operator_github_bindings")
        .select("binding_id,active").or(`identity_id.eq.${targetIdentityId},and(github_user_id.eq.${githubUserId},repository_full_name.eq.${repository})`)
        .eq("repository_full_name",repository);
      if(existingError)return json({authorized:false,reason:"binding_conflict_lookup_failed",request_id:requestId},503);
      if((existing??[]).some((b:any)=>b.active===true))
        return json({authorized:false,reason:"active_operator_binding_already_exists",request_id:requestId},409);

      const {data:binding,error}=await supabase.from("elo_operator_github_bindings").insert({
        identity_id:targetIdentityId,github_user_id:githubUserId,github_login:githubLogin,
        repository_full_name:repository,operation_class:operationClass,active:true,
        verified_at:new Date().toISOString(),verified_by_identity_id:auth.identity.identity_id
      }).select("binding_id,identity_id,github_user_id,github_login,repository_full_name,operation_class,active,verified_at").single();
      if(error||!binding)return json({authorized:false,reason:"operator_binding_create_failed",request_id:requestId},503);

      try{await audit(auth.identity.identity_id,session.session.session_id,action,repository,"ALLOW","canonical_admin_created_operator_binding",requestId);}
      catch{return json({authorized:false,reason:"authorization_audit_write_failed",request_id:requestId},503);}
      return json({authorized:true,action,request_id:requestId,authorization_authority:"elo-authz",binding});
    }

    const bindingId=typeof body.binding_id==="string"?body.binding_id.trim():"";
    const state=typeof body.authorization_state==="string"?body.authorization_state.trim():"";
    const operation=typeof body.operation==="string"?body.operation.trim():"";
    const resourceId=typeof body.resource_id==="string"?body.resource_id.trim():"";
    const tenantId=typeof body.tenant_id==="string"?body.tenant_id.trim():"";
    const continuation=isObjectiveContinuation(operation);
    const expiresIn=Number(body.expires_in_seconds);
    if(!bindingId||!state||!operation||!resourceId||continuation&&!tenantId||!Number.isInteger(expiresIn)||expiresIn<60||expiresIn>86400)
      return json({authorized:false,reason:continuation?"binding_state_operation_resource_tenant_expiry_required":"binding_state_operation_expiry_required",request_id:requestId},400);

    const allowedStates=new Set(["elo-execution-authorized","elo-commit-authorized","elo-merge-authorized"]);
    if(!allowedStates.has(state))
      return json({authorized:false,reason:"authorization_state_not_supported",request_id:requestId},400);
    if(continuation && (state!=="elo-execution-authorized" || operation!==`continue_objective:${resourceId}`))
      return json({authorized:false,reason:"objective_continuation_grant_mismatch",request_id:requestId},400);

    const {data:binding,error:bindingError}=await supabase.from("elo_operator_github_bindings")
      .select("binding_id,identity_id,github_user_id,github_login,repository_full_name,operation_class,active")
      .eq("binding_id",bindingId).eq("repository_full_name",repository).eq("active",true).maybeSingle();
    if(bindingError)return json({authorized:false,reason:"operator_binding_lookup_failed",request_id:requestId},503);
    if(!binding)return json({authorized:false,reason:"operator_binding_inactive",request_id:requestId},403);

    if(continuation) {
      const targetScopes=await getScopes(binding.identity_id);
      if(!targetScopes.ok)return json({authorized:false,reason:targetScopes.reason,request_id:requestId},503);
      if(!hasEnterpriseTenantScope(targetScopes.scopes,tenantId))
        return json({authorized:false,reason:"enterprise_tenant_scope_not_granted",request_id:requestId},403);
    }

    // Grants belong to the recipient's active ELO session, even when
    // a different CANONICAL_ADMIN identity performs the issuance.
    const targetSession=await resolveActiveSession(binding.identity_id);
    if(!targetSession.ok) {
      try{await audit(auth.identity.identity_id,session.session.session_id,action,repository,"DENY","target_elo_session_unavailable",requestId);}
      catch{return json({authorized:false,reason:"authorization_audit_write_failed",request_id:requestId},503);}
      return json({authorized:false,reason:"target_elo_session_unavailable",request_id:requestId},targetSession.reason==="session_lookup_failed"?503:403);
    }

    const expiresAt=new Date(Date.now()+expiresIn*1000).toISOString();
    const grantMetadata:Record<string,unknown>={
      issuer_role:"CANONICAL_ADMIN",resource_id:resourceId,expires_in_seconds:expiresIn
    };
    if(continuation)grantMetadata.tenant_id=tenantId;

    // A single database RPC persists the grant AND its ALLOW audit atomically.
    // If the migration is absent, the RPC fails closed without creating a grant.
    const {data:grantData,error:grantError}=await supabase.rpc("elo_atomic_issue_authorization_grant",{
      p_binding_id:binding.binding_id,
      p_identity_id:binding.identity_id,
      p_session_id:targetSession.session.session_id,
      p_authorization_state:state,
      p_operation:operation,
      p_repository_full_name:repository,
      p_issued_by_identity_id:auth.identity.identity_id,
      p_issuer_session_id:session.session.session_id,
      p_request_id:requestId,
      p_expires_at:expiresAt,
      p_metadata:grantMetadata
    });
    const grant=Array.isArray(grantData)?grantData[0]:grantData;
    if(grantError||!grant
      || String(grant.identity_id)!==String(binding.identity_id)
      || String(grant.session_id)!==String(targetSession.session.session_id)
      || String(grant.issued_by_identity_id)!==String(auth.identity.identity_id)
      || String(grant.request_id)!==requestId
      || String(grant.repository_full_name)!==repository
      || String(grant.authorization_state)!==state
      || String(grant.operation)!==operation
      || String(grant.metadata?.resource_id)!==resourceId
    )return json({authorized:false,reason:"authorization_grant_create_failed",request_id:requestId},503);

    return json({authorized:true,action,request_id:requestId,authorization_authority:"elo-authz",grant,binding,resource_id:resourceId,tenant_id:tenantId||null,evidence_ref:`elo-authz:${requestId}`});
  }

  if(action==="portal_access") {
    const cap=await hasCapability(auth.roleIds,"PORTAL_READ");
    const scopes=await getScopes(auth.identity.identity_id);
    if(!cap.ok||!scopes.ok)return json({authorized:false,reason:(!cap.ok?cap.reason:scopes.reason),request_id:requestId},403);
    if(!cap.granted)return json({authorized:false,reason:"portal_read_not_granted",request_id:requestId},403);
    try{await audit(auth.identity.identity_id,session.session.session_id,action,null,"ALLOW","portal_identity_scope_capability_verified",requestId);}catch{return json({authorized:false,reason:"authorization_audit_write_failed",request_id:requestId},503);}
    const caps=await supabase.from("elo_role_capabilities").select("elo_capabilities(code,name,description,active)").in("role_id",auth.roleIds);
    return json({authorized:true,action,identity_id:auth.identity.identity_id,email:auth.email,display_name:auth.identity.display_name,roles:auth.roles,scopes:scopes.scopes,capabilities:(caps.data??[]).map((r:any)=>r.elo_capabilities).filter((c:any)=>c?.active===true),session_id:session.session.session_id,request_id:requestId,authorization_authority:"elo-authz"});
  }

  if(action==="authorize_area") {
    const areaCode=typeof body.area_code==="string"?body.area_code.trim():"";
    const operation=typeof body.operation==="string"?body.operation.trim():"";
    const capabilityCode=AREA_CAPABILITIES[operation];
    if(!areaCode||!capabilityCode)return json({authorized:false,reason:"area_and_supported_operation_required",request_id:requestId},400);
    const scopes=await getScopes(auth.identity.identity_id);
    if(!scopes.ok)return json({authorized:false,reason:scopes.reason,request_id:requestId},403);
    const allowed=scopes.scopes.some((s:any)=>s.scope_key===areaCode);
    if(!allowed){try{await audit(auth.identity.identity_id,session.session.session_id,action,areaCode,"DENY","area_scope_not_granted",requestId);}catch{}return json({authorized:false,reason:"area_scope_not_granted",area_code:areaCode,operation,request_id:requestId},403);}
    const cap=await hasCapability(auth.roleIds,capabilityCode);
    if(!cap.ok||!cap.granted){try{await audit(auth.identity.identity_id,session.session.session_id,action,areaCode,"DENY","area_capability_not_granted",requestId);}catch{}return json({authorized:false,reason:"area_capability_not_granted",area_code:areaCode,operation,capability:capabilityCode,request_id:requestId},403);}
    try{await audit(auth.identity.identity_id,session.session.session_id,action,areaCode,"ALLOW","area_scope_and_capability_verified",requestId);}catch{return json({authorized:false,reason:"authorization_audit_write_failed",request_id:requestId},503);}
    return json({authorized:true,action,area_code:areaCode,operation,capability:capabilityCode,identity_id:auth.identity.identity_id,session_id:session.session.session_id,request_id:requestId,authorization_authority:"elo-authz"});
  }

  const requestedCapability=typeof body.capability==="string"?body.capability.trim():"";
  const capability=ACTION_CAPABILITY[action];
  if(!capability||(requestedCapability&&requestedCapability!==capability))return json({authorized:false,reason:"capability_not_canonical_for_action",request_id:requestId},403);

  if(repository){
    const scopes=await getScopes(auth.identity.identity_id);
    if(!scopes.ok)return json({authorized:false,reason:scopes.reason,request_id:requestId},403);
    if(!scopes.scopes.some((s:any)=>s.scope_key===repository))return json({authorized:false,reason:"repository_out_of_scope",request_id:requestId},403);
  }
  if(CRITICAL_ACTIONS.has(action)&&!auth.roles.includes("CANONICAL_ADMIN"))return json({authorized:false,reason:"canonical_authority_required",request_id:requestId},403);

  const cap=await hasCapability(auth.roleIds,capability);
  if(!cap.ok||!cap.granted)return json({authorized:false,reason:cap.ok?"capability_not_granted":cap.reason,capability,request_id:requestId},403);
  try{await audit(auth.identity.identity_id,session.session.session_id,action,repository||null,"ALLOW","identity_session_scope_and_capability_verified",requestId);}catch{return json({authorized:false,reason:"authorization_audit_write_failed",request_id:requestId},503);}
  return json({authorized:true,role:auth.roles[0]??null,roles:auth.roles,identity_id:auth.identity.identity_id,session_id:session.session.session_id,display_name:auth.identity.display_name,email:auth.email,provider:auth.identity.provider,enterprise_context:auth.identity.enterprise_context,action,capability,repository:repository||null,request_id:requestId,authorization_authority:"elo-authz"});
});
