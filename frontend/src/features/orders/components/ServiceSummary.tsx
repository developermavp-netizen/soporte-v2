import { useState } from "react"
import { ExternalLink, Lock } from "lucide-react"
import { Dialog, DialogContent, DialogDescription, DialogTitle } from "@/components/ui/dialog"
import { cn } from "@/lib/utils"

type Block = {
  key: string
  title: string
  text?: string | null
  images?: string[]
  badge?: string
  emptyText: string
}

type Props = {
  folio: string
  blocks: Block[]
}

/** Resumen de solo lectura: falla, diagnóstico, seguimiento y solución en una sola tarjeta. */
export default function ServiceSummary({ folio, blocks }: Props) {
  const [viewer, setViewer] = useState<{ title: string; url: string } | null>(null)

  return (
    <>
      <section className="rounded-2xl border bg-white p-5 shadow-sm">
        <h3 className="mb-5 flex items-center gap-2 text-xs font-semibold uppercase tracking-wider text-slate-500">
          <Lock className="size-4 text-brand-700" />
          Resumen del servicio
        </h3>

        <ol className="relative space-y-6 before:absolute before:bottom-2 before:left-[5px] before:top-2 before:w-px before:bg-slate-200">
          {blocks.map((b) => {
            const hasText = !!b.text?.trim()
            const images = b.images ?? []
            const empty = !hasText && images.length === 0
            return (
              <li key={b.key} className="relative pl-6">
                <span
                  className={cn(
                    "absolute left-0 top-1.5 size-[11px] rounded-full ring-4 ring-white",
                    empty ? "bg-slate-300" : "bg-brand-700"
                  )}
                />
                <div className="flex flex-wrap items-center gap-2">
                  <h4 className="text-sm font-semibold text-slate-800">{b.title}</h4>
                  {b.badge && (
                    <span className="rounded-full border border-brand-700/30 bg-blue-50 px-2.5 py-0.5 text-[10px] font-bold uppercase tracking-wide text-brand-700">
                      {b.badge}
                    </span>
                  )}
                </div>

                {empty ? (
                  <p className="mt-1 text-sm italic text-slate-500">{b.emptyText}</p>
                ) : (
                  <>
                    {hasText && (
                      <p className="mt-1 whitespace-pre-wrap text-sm text-slate-700">{b.text}</p>
                    )}
                    {images.length > 0 && (
                      <div className="mt-2 flex flex-wrap gap-2">
                        {images.map((url) => (
                          <button
                            key={url}
                            type="button"
                            title="Ver imagen"
                            onClick={() => setViewer({ title: b.title, url })}
                            className="rounded-lg outline-none focus-visible:ring-2 focus-visible:ring-brand-600"
                          >
                            <img
                              src={url}
                              alt={b.title}
                              className="h-16 w-16 rounded-lg border object-cover transition hover:opacity-80"
                            />
                          </button>
                        ))}
                      </div>
                    )}
                  </>
                )}
              </li>
            )
          })}
        </ol>
      </section>

      <Dialog open={!!viewer} onOpenChange={(o) => !o && setViewer(null)}>
        <DialogContent className="max-w-[calc(100%-2rem)] gap-0 overflow-hidden p-0 sm:max-w-3xl">
          <div className="bg-slate-900 p-3">
            {viewer && (
              <img
                src={viewer.url}
                alt={viewer.title}
                className="max-h-[75vh] w-full rounded-lg object-contain"
              />
            )}
          </div>
          <div className="flex items-center justify-between gap-3 p-4">
            <div className="min-w-0">
              <DialogTitle className="truncate text-sm font-semibold text-slate-800">
                {viewer?.title}
              </DialogTitle>
              <DialogDescription className="text-xs text-slate-500">Orden {folio}</DialogDescription>
            </div>
            {viewer && (
              <a
                href={viewer.url}
                target="_blank"
                rel="noreferrer"
                className="inline-flex shrink-0 items-center gap-1.5 text-xs text-slate-500 hover:text-brand-700"
              >
                <ExternalLink className="size-3.5" />
                Abrir original
              </a>
            )}
          </div>
        </DialogContent>
      </Dialog>
    </>
  )
}