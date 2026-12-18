export type ELOAuthorizationAction =
  | "establish_session" | "revoke_session" | "read" | "consult" | "search" | "inspect"
  | "portal_access" | "authorize_area" | "lista_mae_insert" | "check_authorization_state"
  | "get_merge_authorization_context" | "create_operator_binding" | "issue_authorization_grant";

export type ELOAuthorizationState =
  | "elo-execution-authorized"
  | "elo-commit-authorized"
  | "elo-merge-authorized";

export type ELOAuthorizationResult = {
  authorized:boolean; reason?:string; action?:string; identity_id?:string; session_id?:string;
  reused?:boolean; revoked?:number; authorization_state?:ELOAuthorizationState;
  grant_id?:string; binding_id?:string; expires_at?:string; repository?:string; github_login?:string; operation_class?:string;
  authorization_authority?:string; [key:string]:unknown;
};

export async function callELOAuthorization(accessToken:string,action:ELOAuthorizationAction="establish_session", extra:Record<string,unknown>={}):Promise<ELOAuthorizationResult>{
  const response=await fetch("/api/authorization",{
    method:"POST",headers:{Authorization:`Bearer ${accessToken}`,"Content-Type":"application/json"},
    body:JSON.stringify({action,...extra}),cache:"no-store",
  });
  const payload:unknown=await response.json().catch(()=>null);
  if(!payload||typeof payload!=="object")throw new Error("Resposta inválida da autorização ELO.");
  const result=payload as ELOAuthorizationResult;
  if(!response.ok||result.authorized!==true)throw new Error(result.reason||"Não foi possível autorizar o ELO.");
  return result;
}
