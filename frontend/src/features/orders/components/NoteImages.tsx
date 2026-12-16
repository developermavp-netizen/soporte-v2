import { useState } from "react"
import { ExternalLink, Lock } from "lucide-react"
import { Dialog, DialogContent, DialogDescription, DialogTitle } from "@/components/ui/dialog"
import { cn } from "@/lib/utils"

type Props = {
  images: string[]
  author: string
  date: string
  note: string
  internal?: boolean
}

/** Miniaturas de una nota. Al hacer clic abren un modal con la foto y el comentario. */
export default function NoteImages({ images, author, date, note, internal }: Props) {
  const [open, setOpen] = useState(false)
  const [index, setIndex] = useState(0)

  if (images.length === 0) return null
  const current = images[index] ?? images[0]

  function view(i: number) {
    setIndex(i)
    setOpen(true)
  }

  return (
    <>
      <div className="mt-2 flex flex-wrap gap-2">
        {images.map((url, i) => (
          <button
            key={url}
            type="button"
            onClick={() => view(i)}
            title="Ver imagen"
            className="rounded-lg outline-none focus-visible:ring-2 focus-visible:ring-brand-600"
          >
            <img
              src={url}
              alt="Imagen de la nota"
              className="h-16 w-16 rounded-lg border object-cover transition hover:opacity-80"
            />
          </button>
        ))}
      </div>

      <Dialog open={open} onOpenChange={setOpen}>
        <DialogContent className="max-w-[calc(100%-2rem)] gap-0 overflow-hidden p-0 sm:max-w-4xl">
          <div className="grid md:grid-cols-[1fr_20rem]">
            {/* Foto */}
            <div className="flex flex-col items-center justify-center gap-3 bg-slate-900 p-3">
              <img
                src={current}
                alt="Imagen de la nota"
                className="max-h-[60vh] w-full rounded-lg object-contain md:max-h-[75vh]"
              />
              {images.length > 1 && (
                <div className="flex gap-2">
                  {images.map((url, i) => (
                    <button
                      key={url}
                      type="button"
                      onClick={() => setIndex(i)}
                      className={cn(
                        "overflow-hidden rounded-md border-2 opacity-60 transition hover:opacity-100",
                        i === index ? "border-white opacity-100" : "border-transparent"
                      )}
                    >
                      <img src={url} alt="" className="size-10 object-cover" />
                    </button>
                  ))}
                </div>
              )}
            </div>

            {/* Comentario */}
            <div className="flex max-h-[40vh] flex-col gap-3 overflow-y-auto p-5 md:max-h-[75vh]">
              <div className="flex items-center gap-2 pr-8">
                <span
                  className={cn(
                    "flex size-8 shrink-0 items-center justify-center rounded-full text-xs font-bold text-white",
                    internal ? "bg-amber-500" : "bg-brand-700"
                  )}
                >
                  {author.charAt(0).toUpperCase()}
                </span>
                <div className="min-w-0">
                  <DialogTitle className="truncate text-sm font-semibold text-slate-800">
                    {author}
                  </DialogTitle>
                  <DialogDescription className="text-xs text-slate-400">{date}</DialogDescription>
                </div>
              </div>

              {internal && (
                <span className="inline-flex w-fit items-center gap-1 rounded-full bg-amber-100 px-2 py-0.5 text-[10px] font-semibold text-amber-700">
                  <Lock className="size-3" />
                  Nota interna
                </span>
              )}

              <p className="whitespace-pre-wrap text-sm text-slate-700">{note}</p>

              <a
                href={current}
                target="_blank"
                rel="noreferrer"
                className="mt-auto inline-flex items-center gap-1.5 pt-2 text-xs text-slate-400 hover:text-brand-700"
              >
                <ExternalLink className="size-3.5" />
                Abrir original
              </a>
            </div>
          </div>
        </DialogContent>
      </Dialog>
    </>
  )
}