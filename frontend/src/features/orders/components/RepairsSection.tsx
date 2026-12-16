import { useState } from "react"
import { useMutation, useQueryClient } from "@tanstack/react-query"
import { Package, Plus, Trash2, X } from "lucide-react"
import { toast } from "sonner"
import { Button } from "@/components/ui/button"
import {
  Dialog,
  DialogContent,
  DialogDescription,
  DialogHeader,
  DialogTitle,
} from "@/components/ui/dialog"
import { dateTime, money } from "@/lib/format"
import { getErrorMessage } from "@/lib/errors"
import { cn } from "@/lib/utils"
import { addRepair, deleteRepair } from "../actions"
import { toNumber } from "../utils"
import SectionCard from "./SectionCard"
import { fieldClass, labelClass } from "./formStyles"

export interface RepairItem {
  id: number
  description: string
  part_model?: string | null
  supplier?: string | null
  quantity?: number | string | null
  cost: number | string
  type?: string | null
  created_at?: string | null
}

function AddRepairDialog({ orderId, onClose }: { orderId: number; onClose: () => void }) {
  const queryClient = useQueryClient()
  const [form, setForm] = useState({
    description: "",
    part_model: "",
    supplier: "",
    quantity: "1",
    type: "ORIGINAL" as "ORIGINAL" | "GENERICO",
    cost: "",
  })

  const set = (key: keyof typeof form, value: string) => setForm((f) => ({ ...f, [key]: value }))

  const mutation = useMutation({
    mutationFn: () =>
      addRepair(orderId, {
        description: form.description.trim(),
        part_model: form.part_model.trim() || null,
        supplier: form.supplier.trim() || null,
        quantity: Number(form.quantity),
        type: form.type,
        cost: Number(form.cost),
      }),
    onSuccess: () => {
      toast.success("Componente agregado")
      queryClient.invalidateQueries({ queryKey: ["order"] })
      queryClient.invalidateQueries({ queryKey: ["orders"] })
      onClose()
    },
    onError: (err) => toast.error(getErrorMessage(err)),
  })

  function handleSubmit(e: React.FormEvent) {
    e.preventDefault()
    if (!form.description.trim()) return toast.error("Escribe la descripción")
    const qty = Number(form.quantity)
    if (!Number.isInteger(qty) || qty < 1) return toast.error("La cantidad debe ser un entero mayor a 0")
    if (form.cost.trim() === "" || !(Number(form.cost) >= 0)) return toast.error("El costo no es válido")
    mutation.mutate()
  }

  return (
    <Dialog open onOpenChange={(open) => !open && onClose()}>
      <DialogContent className="max-w-md rounded-3xl">
        <DialogHeader>
          <DialogTitle>Agregar componente / refacción</DialogTitle>
          <DialogDescription className="sr-only">Captura los datos de la pieza</DialogDescription>
        </DialogHeader>

        <form onSubmit={handleSubmit} className="space-y-4">
          <div>
            <label className={labelClass}>
              Descripción <span className="text-red-500">*</span>
            </label>
            <input
              autoFocus
              value={form.description}
              onChange={(e) => set("description", e.target.value)}
              placeholder="Ej: Batería, Teclado, Pasta térmica..."
              className={cn(fieldClass, "h-10")}
            />
          </div>

          <div className="grid grid-cols-2 gap-3">
            <div>
              <label className={labelClass}>Modelo de la pieza</label>
              <input
                value={form.part_model}
                onChange={(e) => set("part_model", e.target.value)}
                placeholder="Ej: BN-T19B"
                className={cn(fieldClass, "h-10")}
              />
            </div>
            <div>
              <label className={labelClass}>Proveedor</label>
              <input
                value={form.supplier}
                onChange={(e) => set("supplier", e.target.value)}
                placeholder="Ej: MercadoLibre"
                className={cn(fieldClass, "h-10")}
              />
            </div>
            <div>
              <label className={labelClass}>Cantidad</label>
              <input
                type="number"
                min={1}
                value={form.quantity}
                onChange={(e) => set("quantity", e.target.value)}
                className={cn(fieldClass, "h-10")}
              />
            </div>
            <div>
              <label className={labelClass}>Tipo</label>
              <select
                value={form.type}
                onChange={(e) => set("type", e.target.value)}
                className={cn(fieldClass, "h-10")}
              >
                <option value="ORIGINAL">Original</option>
                <option value="GENERICO">Genérico</option>
              </select>
            </div>
          </div>

          <div>
            <label className={labelClass}>
              Costo <span className="text-red-500">*</span>
            </label>
            <input
              value={form.cost}
              onChange={(e) => set("cost", e.target.value)}
              inputMode="decimal"
              placeholder="0.00"
              className={cn(fieldClass, "h-10")}
            />
          </div>

          <div className="flex justify-end gap-3">
            <Button type="button" variant="outline" className="rounded-xl" onClick={onClose}>
              <X className="size-4" /> Cancelar
            </Button>
            <Button
              type="submit"
              disabled={mutation.isPending}
              className="rounded-xl bg-brand-900 text-white hover:bg-brand-700"
            >
              <Plus className="size-4" />
              {mutation.isPending ? "Agregando..." : "Agregar"}
            </Button>
          </div>
        </form>
      </DialogContent>
    </Dialog>
  )
}

export default function RepairsSection({
  orderId,
  repairs,
  total,
  canManage,
}: {
  orderId: number
  repairs: RepairItem[]
  total: number
  canManage: boolean
}) {
  const queryClient = useQueryClient()
  const [adding, setAdding] = useState(false)

  const remove = useMutation({
    mutationFn: (repairId: number) => deleteRepair(orderId, repairId),
    onSuccess: () => {
      toast.success("Componente eliminado")
      queryClient.invalidateQueries({ queryKey: ["order"] })
      queryClient.invalidateQueries({ queryKey: ["orders"] })
    },
    onError: (err) => toast.error(getErrorMessage(err)),
  })

  function handleDelete(r: RepairItem) {
    if (window.confirm(`¿Eliminar "${r.description}"?`)) remove.mutate(r.id)
  }

  return (
    <SectionCard icon={Package} title="Componentes y refacciones">
      {canManage && (
        <div className="mb-3 flex justify-end">
          <Button
            type="button"
            onClick={() => setAdding(true)}
            className="h-9 rounded-xl bg-brand-900 text-white hover:bg-brand-700"
          >
            <Plus className="size-4" /> Agregar
          </Button>
        </div>
      )}

      {repairs.length === 0 ? (
        <p className="text-sm italic text-slate-400">Sin componentes registrados</p>
      ) : (
        <ul className="space-y-3">
          {repairs.map((r) => {
            const original = (r.type ?? "ORIGINAL") === "ORIGINAL"
            const qty = Number(r.quantity ?? 1)
            return (
              <li key={r.id} className="rounded-xl border bg-slate-50 p-3 text-sm">
                <div className="flex items-start justify-between gap-3">
                  <div className="min-w-0">
                    <div className="flex flex-wrap items-center gap-2">
                      <span className="font-semibold uppercase text-slate-800">{r.description}</span>
                      <span
                        className={cn(
                          "rounded-full border px-2 py-0.5 text-[10px] font-bold uppercase",
                          original
                            ? "border-emerald-200 bg-emerald-50 text-emerald-700"
                            : "border-amber-200 bg-amber-50 text-amber-700",
                        )}
                      >
                        {original ? "Original" : "Genérico"}
                      </span>
                      {qty > 1 && <span className="text-xs font-semibold text-slate-500">×{qty}</span>}
                    </div>
                    <p className="mt-1 text-xs text-slate-500">
                      {r.part_model && (
                        <>
                          Modelo: <b className="text-slate-700">{r.part_model}</b>
                          {"  "}
                        </>
                      )}
                      {r.supplier && (
                        <>
                          Proveedor: <b className="text-slate-700">{r.supplier}</b>
                        </>
                      )}
                    </p>
                    {r.created_at && <p className="text-xs text-slate-400">{dateTime(r.created_at)}</p>}
                  </div>

                  <div className="flex items-center gap-2">
                    <span className="font-bold text-brand-900">{money(toNumber(r.cost))}</span>
                    {canManage && (
                      <button
                        type="button"
                        title="Eliminar"
                        disabled={remove.isPending}
                        onClick={() => handleDelete(r)}
                        className="rounded-lg border border-red-100 bg-red-50 p-1.5 text-red-500 hover:bg-red-100 disabled:opacity-50"
                      >
                        <Trash2 className="size-3.5" />
                      </button>
                    )}
                  </div>
                </div>
              </li>
            )
          })}
        </ul>
      )}

      {repairs.length > 0 && (
        <p className="mt-3 text-right text-xs text-slate-500">
          Total componentes: <b className="text-slate-800">{money(total)}</b>
        </p>
      )}

      {adding && <AddRepairDialog orderId={orderId} onClose={() => setAdding(false)} />}
    </SectionCard>
  )
}