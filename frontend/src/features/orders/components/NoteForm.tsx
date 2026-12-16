import { useEffect, useMemo, useRef, useState } from "react"
import { useMutation, useQueryClient } from "@tanstack/react-query"
import { ImagePlus, Lock, MessageSquare, X } from "lucide-react"
import { toast } from "sonner"
import { getErrorMessage } from "@/lib/errors"
import { cn } from "@/lib/utils"
import { MAX_NOTE_IMAGES, addNote } from "../actions"
import SectionCard from "./SectionCard"

const MAX_BYTES = 5 * 1024 * 1024
const ALLOWED = ["image/jpeg", "image/png"]

function formatSize(bytes: number) {
  if (bytes < 1024 * 1024) return `${Math.max(1, Math.round(bytes / 1024))} KB`
  return `${(bytes / (1024 * 1024)).toFixed(1)} MB`
}

export default function NoteForm({
  orderId,
  canInternal,
}: {
  orderId: number
  canInternal: boolean
}) {
  const queryClient = useQueryClient()
  const fileRef = useRef<HTMLInputElement>(null)
  const [note, setNote] = useState("")
  const [internal, setInternal] = useState(false)
  const [image, setImage] = useState<File | null>(null)
  const [dragging, setDragging] = useState(false)

  // Vista previa de la imagen (se libera la URL al quitarla o desmontar)
  const previewUrl = useMemo(() => (image ? URL.createObjectURL(image) : null), [image])
  useEffect(() => {
    return () => {
      if (previewUrl) URL.revokeObjectURL(previewUrl)
    }
  }, [previewUrl])

  const mutation = useMutation({
    mutationFn: () => addNote(orderId, { note: note.trim(), isInternal: internal, image }),
    onSuccess: () => {
      toast.success("Nota guardada")
      setNote("")
      setInternal(false)
      setImage(null)
      queryClient.invalidateQueries({ queryKey: ["order"] })
    },
    onError: (err) => toast.error(getErrorMessage(err)),
  })

  // Validación única para las tres vías: selector, pegar y arrastrar
  function acceptFile(file: File) {
    if (!ALLOWED.includes(file.type)) return toast.error("Solo se permiten imágenes JPG o PNG")
    if (file.size > MAX_BYTES) return toast.error("La imagen no debe pesar más de 5 MB")
    setImage(file)
  }

  function pickFile(e: React.ChangeEvent<HTMLInputElement>) {
    const file = e.target.files?.[0]
    e.target.value = ""
    if (file) acceptFile(file)
  }

  // Ctrl + V: si el portapapeles trae una imagen, la toma; si trae texto, pega normal
  function handlePaste(e: React.ClipboardEvent) {
    const file = Array.from(e.clipboardData.files).find((f) => f.type.startsWith("image/"))
    if (!file) return
    e.preventDefault()
    acceptFile(file)
  }

  function handleDragOver(e: React.DragEvent) {
    if (!e.dataTransfer.types.includes("Files")) return
    e.preventDefault()
    setDragging(true)
  }

  function handleDragLeave(e: React.DragEvent) {
    if (!e.currentTarget.contains(e.relatedTarget as Node)) setDragging(false)
  }

  function handleDrop(e: React.DragEvent) {
    e.preventDefault()
    setDragging(false)
    const file = Array.from(e.dataTransfer.files).find((f) => f.type.startsWith("image/"))
    if (!file) return toast.error("Solo se permiten imágenes JPG o PNG")
    acceptFile(file)
  }

  function handleSubmit() {
    if (!note.trim()) return toast.error("Escribe una nota")
    mutation.mutate()
  }

  return (
    <SectionCard icon={MessageSquare} title="Nueva nota">
      <div
        className={cn(
          "space-y-3 rounded-xl transition",
          dragging && "bg-brand-600/5 ring-2 ring-brand-600/40 ring-offset-4",
        )}
        onPaste={handlePaste}
        onDragOver={handleDragOver}
        onDragLeave={handleDragLeave}
        onDrop={handleDrop}
      >
        <textarea
          value={note}
          onChange={(e) => setNote(e.target.value)}
          placeholder="Escribe una nota o pega una imagen (Ctrl + V)..."
          rows={3}
          className="w-full resize-none rounded-xl border border-slate-200 bg-white p-3 text-sm outline-none placeholder:text-slate-400 focus:border-brand-600 focus:ring-2 focus:ring-brand-600/20"
        />

        {canInternal && (
          <div className="flex items-center justify-between rounded-xl border bg-slate-50 px-3 py-2">
            <span className="flex items-center gap-2 text-sm font-medium text-slate-600">
              <Lock className="size-3.5 text-slate-400" />
              Solo técnico
            </span>
            <button
              type="button"
              role="switch"
              aria-checked={internal}
              onClick={() => setInternal((v) => !v)}
              className={cn(
                "relative h-5 w-9 rounded-full transition",
                internal ? "bg-amber-500" : "bg-slate-300",
              )}
            >
              <span
                className={cn(
                  "absolute top-0.5 size-4 rounded-full bg-white shadow transition-all",
                  internal ? "left-[18px]" : "left-0.5",
                )}
              />
            </button>
          </div>
        )}

        <input ref={fileRef} type="file" accept="image/jpeg,image/png" hidden onChange={pickFile} />

        {image && previewUrl ? (
          <div className="flex items-center gap-3 rounded-xl border bg-slate-50 p-2">
            <img
              src={previewUrl}
              alt="Vista previa"
              className="size-16 shrink-0 rounded-lg border object-cover"
            />
            <div className="min-w-0 flex-1 text-sm">
              <p className="truncate font-medium text-slate-600">{image.name}</p>
              <p className="text-xs text-slate-400">{formatSize(image.size)}</p>
            </div>
            <button
              type="button"
              title="Quitar imagen"
              onClick={() => setImage(null)}
              className="rounded-md p-1 text-slate-400 hover:bg-slate-200 hover:text-red-500"
            >
              <X className="size-4" />
            </button>
          </div>
        ) : (
          <button
            type="button"
            onClick={() => fileRef.current?.click()}
            className="flex w-full flex-col items-center justify-center gap-0.5 rounded-xl border border-dashed border-slate-300 py-2.5 text-sm text-slate-500 hover:bg-slate-50"
          >
            <span className="flex items-center gap-2">
              <ImagePlus className="size-4" />
              {MAX_NOTE_IMAGES === 1 ? "Adjuntar imagen" : "Adjuntar imágenes"}
            </span>
            <span className="text-xs text-slate-400">o pega / arrastra una imagen aquí</span>
          </button>
        )}

        <button
          type="button"
          onClick={handleSubmit}
          disabled={mutation.isPending}
          className="w-full rounded-xl bg-brand-900 py-2.5 text-sm font-semibold text-white hover:bg-brand-700 disabled:opacity-60"
        >
          {mutation.isPending ? "Guardando..." : "Guardar nota"}
        </button>
      </div>
    </SectionCard>
  )
}