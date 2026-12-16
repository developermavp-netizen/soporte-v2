import { useState } from "react"
import { useMutation, useQueryClient } from "@tanstack/react-query"
import { toast } from "sonner"
import { Pencil, Save, type LucideIcon } from "lucide-react"
import { Button } from "@/components/ui/button"
import { getErrorMessage } from "@/lib/errors"
import SectionCard from "./SectionCard"
import { saveTextSection, type TextSectionKey } from "../api"

interface Props {
  orderId: number
  field: TextSectionKey
  icon: LucideIcon
  title: string
  addTitle: string
  placeholder: string
  value: string | null | undefined
  images: string[]
  canEdit: boolean
}

export default function TextSection({
  orderId,
  field,
  icon,
  title,
  addTitle,
  placeholder,
  value,
  images,
  canEdit,
}: Props) {
  const qc = useQueryClient()
  const [editing, setEditing] = useState(false)
  const [text, setText] = useState(value ?? "")
  const hasValue = !!value?.trim()
  const open = editing || (!hasValue && canEdit)

  const save = useMutation({
    mutationFn: () => saveTextSection(orderId, field, text.trim()),
    onSuccess: () => {
      toast.success("Guardado")
      setEditing(false)
      qc.invalidateQueries({ queryKey: ["order"] })
    },
    onError: (e) => toast.error(getErrorMessage(e)),
  })

  function startEdit() {
    setText(value ?? "")
    setEditing(true)
  }

  return (
    <SectionCard
      icon={icon}
      title={open && !hasValue ? addTitle : title}
      action={
        hasValue && canEdit && !editing ? (
          <button
            onClick={startEdit}
            className="flex items-center gap-1 text-xs font-medium text-brand-700 hover:underline"
          >
            <Pencil className="size-3" />
            Actualizar
          </button>
        ) : undefined
      }
    >
      {open ? (
        <div className="space-y-3">
          <textarea
            value={text}
            onChange={(e) => setText(e.target.value)}
            placeholder={placeholder}
            rows={3}
            className="w-full resize-none rounded-xl border bg-slate-50 p-3 text-sm outline-none focus:border-brand-600 focus:bg-white"
          />
          <div className="flex gap-2">
            <Button
              disabled={!text.trim() || save.isPending}
              onClick={() => save.mutate()}
              className="flex-1 bg-brand-700 hover:bg-brand-600"
            >
              <Save className="size-4" />
              {save.isPending ? "Guardando..." : "Guardar"}
            </Button>
            {hasValue && (
              <Button variant="outline" onClick={() => setEditing(false)}>
                Cancelar
              </Button>
            )}
          </div>
        </div>
      ) : hasValue ? (
        <>
          <p className="whitespace-pre-wrap text-sm text-slate-700">{value}</p>
          {images.length > 0 && (
            <div className="mt-3 flex flex-wrap gap-2">
              {images.map((u) => (
                <a key={u} href={u} target="_blank" rel="noreferrer">
                  <img src={u} alt="" className="size-20 rounded-lg border object-cover" />
                </a>
              ))}
            </div>
          )}
        </>
      ) : (
        <p className="text-sm italic text-slate-400">Sin registro</p>
      )}
    </SectionCard>
  )
}