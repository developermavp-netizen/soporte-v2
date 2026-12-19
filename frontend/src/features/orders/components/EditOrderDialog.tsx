import { useState } from "react"
import { useMutation, useQueryClient } from "@tanstack/react-query"
import { Cpu, Save, User, Wrench, X } from "lucide-react"
import { toast } from "sonner"
import { Button } from "@/components/ui/button"
import {
  Dialog,
  DialogContent,
  DialogDescription,
  DialogHeader,
  DialogTitle,
} from "@/components/ui/dialog"
import { getErrorMessage } from "@/lib/errors"
import { cn } from "@/lib/utils"
import { updateCustomer, updateDevice, updateOrder } from "../actions"
import { SERVICE_TYPES, buildTechnicalNotes, parseServiceType } from "../../orders/serviceTypes"
import { fieldClass, labelClass } from "./formStyles"
import WarrantySelector from "./WarrantySelector"
export interface EditableOrder {
  id: number
  folio: string
  issue_reported: string
  technical_notes?: string | null
  assigned_to?: string | null
  customer?: {
    id: number
    first_name: string
    last_name: string
    phone?: string | null
    email?: string | null
    address?: string | null
  } | null
  device?: {
    id: number
    device_type_id?: number
    brand_id?: number
    model?: string | null
    serial_number?: string | null
    password?: string | null
    accessories?: string | null
    physical_condition?: string | null
    notes?: string | null
    device_type?: { id: number } | null
    brand?: { id: number } | null
  } | null
}

function buildInitial(order: EditableOrder) {
  const c = order.customer
  const d = order.device
  const parsed = parseServiceType(order.technical_notes)
  return {
    first_name: c?.first_name ?? "",
    last_name: c?.last_name ?? "",
    phone: c?.phone ?? "",
    email: c?.email ?? "",
    address: c?.address ?? "",
    model: d?.model ?? "",
    serial_number: d?.serial_number ?? "",
    password: d?.password ?? "",
    accessories: d?.accessories ?? "",
    physical_condition: d?.physical_condition ?? "",
    device_notes: d?.notes ?? "",
    issue_reported: order.issue_reported ?? "",
    typeId: parsed.type?.id ?? 0,
    warrantyMode: parsed.warranty.mode,
    warrantyOther: parsed.warranty.other,
    technical_notes: parsed.notes,
    assigned_to: order.assigned_to ?? "",
  }
}

type FormState = ReturnType<typeof buildInitial>

function SectionTitle({ icon: Icon, children }: { icon: typeof User; children: string }) {
  return (
    <div className="flex items-center gap-2 border-b pb-2 text-xs font-bold uppercase tracking-widest text-slate-500">
      <Icon className="size-4 text-brand-700" />
      {children}
    </div>
  )
}

function TextField({
  label,
  required,
  value,
  onChange,
  placeholder,
}: {
  label: string
  required?: boolean
  value: string
  onChange: (v: string) => void
  placeholder?: string
}) {
  return (
    <div>
      <label className={labelClass}>
        {label} {required && <span className="text-red-500">*</span>}
      </label>
      <input
        value={value}
        onChange={(e) => onChange(e.target.value)}
        placeholder={placeholder}
        className={cn(fieldClass, "h-10")}
      />
    </div>
  )
}

function AreaField({
  label,
  required,
  value,
  onChange,
}: {
  label: string
  required?: boolean
  value: string
  onChange: (v: string) => void
}) {
  return (
    <div>
      <label className={labelClass}>
        {label} {required && <span className="text-red-500">*</span>}
      </label>
      <textarea
        value={value}
        onChange={(e) => onChange(e.target.value)}
        rows={3}
        className={cn(fieldClass, "resize-none py-2")}
      />
    </div>
  )
}

export default function EditOrderDialog({
  order,
  onClose,
}: {
  order: EditableOrder
  onClose: () => void
}) {
  const queryClient = useQueryClient()
  const [initial] = useState(() => buildInitial(order))
  const [form, setForm] = useState<FormState>(initial)

  function set<K extends keyof FormState>(key: K, value: FormState[K]) {
    setForm((f) => ({ ...f, [key]: value }))
  }

  const changed = (keys: (keyof FormState)[]) => keys.some((k) => form[k] !== initial[k])

  const mutation = useMutation({
    mutationFn: async () => {
      if (order.customer && changed(["first_name", "last_name", "phone", "email", "address"])) {
        await updateCustomer(order.customer.id, {
          first_name: form.first_name.trim(),
          last_name: form.last_name.trim(),
          phone: form.phone.trim(),
          email: form.email.trim() || null,
          address: form.address.trim() || null,
        })
      }

      const d = order.device
      if (
        d &&
        changed(["model", "serial_number", "password", "accessories", "physical_condition", "device_notes"])
      ) {
        const typeId = d.device_type_id ?? d.device_type?.id
        const brandId = d.brand_id ?? d.brand?.id
        if (!typeId || !brandId) {
          throw new Error("No se pudo identificar el tipo o la marca del equipo")
        }
        await updateDevice(d.id, {
          device_type_id: typeId,
          brand_id: brandId,
          model: form.model.trim(),
          serial_number: form.serial_number.trim() || null,
          password: form.password.trim() || null,
          accessories: form.accessories.trim() || null,
          physical_condition: form.physical_condition.trim() || null,
          notes: form.device_notes.trim() || null,
        })
      }

         if (changed(["issue_reported", "typeId", "warrantyMode", "warrantyOther", "technical_notes", "assigned_to"])) {
        const notes = form.typeId
          ? buildTechnicalNotes(form.typeId, form.technical_notes, {
              mode: form.warrantyMode,
              other: form.warrantyOther,
            })
          : form.technical_notes.trim()
        await updateOrder(order.id, {
          issue_reported: form.issue_reported.trim(),
          technical_notes: notes || null,
          assigned_to: form.assigned_to.trim() || null,
        })
      }
    },
    onSuccess: () => {
      toast.success("Orden actualizada")
      onClose()
    },
    onError: (err) => toast.error(getErrorMessage(err)),
    onSettled: () => {
      // Si una sección se guardó y otra falló, igual se refresca la pantalla.
      queryClient.invalidateQueries({ queryKey: ["order"] })
      queryClient.invalidateQueries({ queryKey: ["orders"] })
      queryClient.invalidateQueries({ queryKey: ["dashboard"] })
    },
  })

  function handleSubmit(e: React.FormEvent) {
    e.preventDefault()
    if (!form.first_name.trim() || !form.last_name.trim() || !form.phone.trim()) {
      return toast.error("Nombre, apellido y teléfono son obligatorios")
    }
    if (form.email.trim() && !/^\S+@\S+\.\S+$/.test(form.email.trim())) {
      return toast.error("El correo electrónico no es válido")
    }
    if (!form.model.trim()) return toast.error("El modelo es obligatorio")
    if (!form.issue_reported.trim()) return toast.error("La descripción de la falla es obligatoria")

    const anyChange = (Object.keys(form) as (keyof FormState)[]).some((k) => form[k] !== initial[k])
    if (!anyChange) return onClose()
    if (form.warrantyMode === "other" && !form.warrantyOther.trim())
      return toast.error("Escribe el motivo por el que no lleva garantía")
    mutation.mutate()
  }

  return (
    <Dialog open onOpenChange={(open) => !open && onClose()}>
      <DialogContent className="max-h-[90vh] max-w-lg overflow-y-auto rounded-3xl">
        <DialogHeader>
          <DialogTitle>Editar orden #{order.id}</DialogTitle>
          <DialogDescription className="sr-only">
            Edita los datos del cliente, el equipo y la falla
          </DialogDescription>
        </DialogHeader>

        <form onSubmit={handleSubmit} className="space-y-6">
          <section className="space-y-3">
            <SectionTitle icon={User}>Cliente</SectionTitle>
            <div className="grid grid-cols-2 gap-3">
              <TextField label="Nombre" required value={form.first_name} onChange={(v) => set("first_name", v)} />
              <TextField label="Apellido" required value={form.last_name} onChange={(v) => set("last_name", v)} />
              <TextField label="Teléfono" required value={form.phone} onChange={(v) => set("phone", v)} />
              <TextField label="Correo" value={form.email} onChange={(v) => set("email", v)} />
            </div>
            <TextField label="Dirección" value={form.address} onChange={(v) => set("address", v)} />
            <p className="text-xs text-slate-400">
              Los cambios del cliente se reflejan en todas sus órdenes.
            </p>
          </section>

          <section className="space-y-3">
            <SectionTitle icon={Cpu}>Dispositivo</SectionTitle>
            <TextField label="Modelo" required value={form.model} onChange={(v) => set("model", v)} />
            <div className="grid grid-cols-2 gap-3">
              <TextField label="No. Serie" value={form.serial_number} onChange={(v) => set("serial_number", v)} />
              <TextField label="Contraseña" value={form.password} onChange={(v) => set("password", v)} />
              <TextField label="Accesorios" value={form.accessories} onChange={(v) => set("accessories", v)} />
              <TextField
                label="Estado físico"
                value={form.physical_condition}
                onChange={(v) => set("physical_condition", v)}
              />
            </div>
            <AreaField
              label="Notas del dispositivo"
              value={form.device_notes}
              onChange={(v) => set("device_notes", v)}
            />
          </section>

          <section className="space-y-3">
            <SectionTitle icon={Wrench}>Falla reportada</SectionTitle>
            <div>
              <label className={labelClass}>Tipo de servicio</label>
              <select
                value={form.typeId}
                onChange={(e) => {
                  const id = Number(e.target.value)
                               setForm((f) => ({
                    ...f,
                    typeId: id,
                    warrantyMode: id === 0 ? "full" : f.warrantyMode,
                  }))
                }}
                className={cn(fieldClass, "h-10")}
              >
                <option value={0}>Sin tipo</option>
                {SERVICE_TYPES.map((t) => (
                  <option key={t.id} value={t.id}>
                    {t.name}
                  </option>
                ))}
              </select>
            </div>

                        <WarrantySelector
              mode={form.warrantyMode}
              other={form.warrantyOther}
              disabled={form.typeId === 0}
              onChange={(w) => setForm((f) => ({ ...f, warrantyMode: w.mode, warrantyOther: w.other }))}
            />

            <AreaField
              label="Descripción"
              required
              value={form.issue_reported}
              onChange={(v) => set("issue_reported", v)}
            />
            <AreaField
              label="Notas técnicas"
              value={form.technical_notes}
              onChange={(v) => set("technical_notes", v)}
            />
            <TextField
              label="Técnico asignado"
              placeholder="Nombre del técnico"
              value={form.assigned_to}
              onChange={(v) => set("assigned_to", v)}
            />
          </section>

          <div className="flex justify-end gap-3">
            <Button type="button" variant="outline" className="rounded-xl" onClick={onClose}>
              <X className="size-4" /> Cancelar
            </Button>
            <Button
              type="submit"
              disabled={mutation.isPending}
              className="rounded-xl bg-brand-900 text-white hover:bg-brand-700"
            >
              <Save className="size-4" />
              {mutation.isPending ? "Guardando..." : "Guardar todo"}
            </Button>
          </div>
        </form>
      </DialogContent>
    </Dialog>
  )
}