import { notFound } from "next/navigation";
import { ELOAdminGrantPanel } from "@/components/elo-admin-grant-panel";

export const dynamic = "force-dynamic";
export const metadata = {
  title: "Governança — prévia de interface | ELO",
  robots: { index: false, follow: false },
};

export default function GovernancePreviewPage() {
  // The preview is deliberately absent from the canonical production deployment.
  if (process.env.VERCEL_ENV !== "preview") notFound();

  return (
    <main className="min-h-screen bg-[var(--elo-bg)] px-4 py-8 text-[var(--elo-ink)] sm:px-6 lg:py-12">
      <div className="mx-auto max-w-4xl space-y-6">
        <header className="flex flex-wrap items-center justify-between gap-4">
          <div>
            <p className="text-sm font-semibold text-slate-600">ELO Web · ambiente de testes</p>
            <h1 className="mt-2 text-3xl font-semibold tracking-tight">Central de Autorizações</h1>
            <p className="mt-3 max-w-2xl text-base leading-7 text-slate-600">
              Confira a interface proposta para Governança sem depender do retorno do login Google.
              Esta página não autentica usuários, consulta PRs ou emite autorizações.
            </p>
          </div>
          <a href="/" className="rounded-xl border border-slate-300 bg-white px-4 py-3 text-sm font-semibold text-slate-800 hover:bg-slate-50 focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-slate-900">
            Voltar ao login
          </a>
        </header>
        <section role="note" aria-label="Limitações da prévia" className="rounded-2xl border border-amber-300 bg-amber-50 px-5 py-4 text-sm leading-6 text-amber-950">
          <strong>Prévia visual, somente leitura.</strong> O botão de autorização está desativado.
          Nenhuma aprovação ou merge pode ocorrer aqui. A operação autenticada depende dos gates
          do ELO, da integração à main e da função elo-authz aprovada em produção.
        </section>
        <ELOAdminGrantPanel accessToken="" previewMode />
        <p className="text-sm text-slate-600">
          Código em revisão na{" "}
          <a className="font-semibold underline underline-offset-4" href="https://github.com/salvbruno6-hue/Cognitico_IA-corporative/pull/1234" target="_blank" rel="noopener noreferrer">
            PR #1234 no GitHub
          </a>. Este endereço não substitui o Workspace operacional.
        </p>
      </div>
    </main>
  );
}
