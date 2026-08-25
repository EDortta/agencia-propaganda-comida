import { renderFormatPresets } from "@/lib/render/svg-renderer";

export default function Home() {
  const formats = renderFormatPresets();

  return (
    <main className="mx-auto flex min-h-screen w-full max-w-6xl flex-col gap-8 px-4 py-6 sm:px-6">
      <section className="card-shadow overflow-hidden rounded-[2rem] border border-black/5 bg-surface">
        <div className="grid gap-6 p-6 sm:p-8 lg:grid-cols-[1.2fr_0.8fr]">
          <div className="space-y-5">
            <p className="inline-flex rounded-full bg-accent/10 px-3 py-1 text-xs font-semibold uppercase tracking-[0.24em] text-accent-strong">
              Bootstrap tecnico do MVP
            </p>
            <h1 className="max-w-2xl text-4xl font-semibold tracking-tight sm:text-5xl">
              Merlin Marmitas Studio nasce com render estruturado, custo sob controle e isolamento total.
            </h1>
            <p className="max-w-2xl text-base leading-7 text-ink-soft sm:text-lg">
              Esta base ja separa UI, dominio, persistencia, render, assets e IA.
              O objetivo da fase nao e terminar o produto, e sim preparar um caminho seguro para as issues seguintes.
            </p>
            <div className="grid gap-3 sm:grid-cols-3">
              <article className="rounded-3xl bg-surface-strong p-4">
                <p className="text-sm font-semibold">Storage privado</p>
                <p className="mt-2 text-sm leading-6 text-ink-soft">
                  Arquivos fora do banco relacional e preparados para migrar de volume local para storage compativel com S3.
                </p>
              </article>
              <article className="rounded-3xl bg-surface-strong p-4">
                <p className="text-sm font-semibold">Render deterministico</p>
                <p className="mt-2 text-sm leading-6 text-ink-soft">
                  Formatos de saida definidos por preset, evitando regeneracao por IA quando muda preco, tema ou proporcao.
                </p>
              </article>
              <article className="rounded-3xl bg-surface-strong p-4">
                <p className="text-sm font-semibold">Porta de IA</p>
                <p className="mt-2 text-sm leading-6 text-ink-soft">
                  Integracao isolada por interface. Nenhum provider entra no dominio sem adaptador explicito.
                </p>
              </article>
            </div>
          </div>
          <aside className="rounded-[1.75rem] bg-[#26140e] p-5 text-[#fff6e8]">
            <p className="text-sm uppercase tracking-[0.2em] text-[#f0bf9a]">Proximos formatos</p>
            <ul className="mt-4 space-y-3">
              {formats.map((format) => (
                <li
                  key={format.key}
                  className="flex items-center justify-between rounded-2xl border border-white/10 bg-white/5 px-4 py-3"
                >
                  <span className="font-medium">{format.label}</span>
                  <span className="text-sm text-[#f0d5bb]">
                    {format.width}x{format.height}
                  </span>
                </li>
              ))}
            </ul>
          </aside>
        </div>
      </section>
    </main>
  );
}
