import { useState } from "react"
import { useMutation } from "@tanstack/react-query"
import { toast } from "sonner"
import { Button } from "@/components/ui/button"
import {
  Dialog,
  DialogContent,
  DialogDescription,
  DialogHeader,
  DialogTitle,
} from "@/components/ui/dialog"
import { Input } from "@/components/ui/input"
import { Label } from "@/components/ui/label"
import { getErrorMessage } from "@/lib/errors"
import { createCustomer, type Customer } from "./api"

interface Props {
  open: boolean
  onOpenChange: (open: boolean) => void
  onCreated: (customer: Customer) => void
}

const empty = { first_name: "", last_name: "", phone: "", email: "", address: "" }

const labelClass = "text-xs font-semibold uppercase tracking-wide text-slate-500"

export default function NewCustomerDialog({ open, onOpenChange, onCreated }: Props) {
  const [form, setForm] = useState(empty)

  const set = (key: keyof typeof empty, value: string) =>
    setForm((f) => ({ ...f, [key]: value }))

  const mutation = useMutation({
    mutationFn: () =>
      createCustomer({
        first_name: form.first_name.trim(),
        last_name: form.last_name.trim(),
        phone: form.phone.trim(),
        email: form.email.trim() || null,
        address: form.address.trim() || null,
      }),
    onSuccess: (customer) => {
      toast.success("Cliente registrado")
      setForm(empty)
      onCreated(customer)
      onOpenChange(false)
    },
    onError: (err) => toast.error(getErrorMessage(err)),
  })

  function handleSubmit(e: React.FormEvent) {
    e.preventDefault()
    if (!form.first_name.trim() || !form.last_name.trim() || !form.phone.trim()) {
      toast.error("Nombre, apellido y teléfono son obligatorios")
      return
    }
    if (form.email.trim() && !/^\S+@\S+\.\S+$/.test(form.email.trim())) {
      toast.error("El correo electrónico no es válido")
      return
    }
    mutation.mutate()
  }

  return (
    <Dialog open={open} onOpenChange={onOpenChange}>
      <DialogContent className="max-w-lg rounded-3xl">
        <DialogHeader>
          <DialogTitle>Registrar nuevo cliente</DialogTitle>
          <DialogDescription className="sr-only">
            Captura los datos del cliente
          </DialogDescription>
        </DialogHeader>

        <form onSubmit={handleSubmit} className="space-y-4">
          <div className="grid grid-cols-2 gap-4">
            <div className="space-y-1.5">
              <Label className={labelClass}>
                Nombre <span className="text-red-500">*</span>
              </Label>
              <Input
                autoFocus
                placeholder="Juan"
                value={form.first_name}
                onChange={(e) => set("first_name", e.target.value)}
                className="h-11 rounded-xl"
              />
            </div>
            <div className="space-y-1.5">
              <Label className={labelClass}>
                Apellido <span className="text-red-500">*</span>
              </Label>
              <Input
                placeholder="Pérez"
                value={form.last_name}
                onChange={(e) => set("last_name", e.target.value)}
                className="h-11 rounded-xl"
              />
            </div>
          </div>

          <div className="space-y-1.5">
            <Label className={labelClass}>
              Teléfono <span className="text-red-500">*</span>
            </Label>
            <Input
              placeholder="55 1234 5678"
              inputMode="tel"
              value={form.phone}
              onChange={(e) => set("phone", e.target.value)}
              className="h-11 rounded-xl"
            />
          </div>

          <div className="space-y-1.5">
            <Label className={labelClass}>Correo electrónico</Label>
            <Input
              type="email"
              placeholder="cliente@email.com"
              value={form.email}
              onChange={(e) => set("email", e.target.value)}
              className="h-11 rounded-xl"
            />
          </div>

          <div className="space-y-1.5">
            <Label className={labelClass}>Dirección</Label>
            <Input
              placeholder="Calle, colonia..."
              value={form.address}
              onChange={(e) => set("address", e.target.value)}
              className="h-11 rounded-xl"
            />
          </div>

          <div className="flex justify-end gap-3 pt-2">
            <Button
              type="button"
              variant="outline"
              className="h-11 rounded-xl"
              onClick={() => onOpenChange(false)}
            >
              Cancelar
            </Button>
            <Button
              type="submit"
              disabled={mutation.isPending}
              className="h-11 rounded-xl bg-brand-900 px-6 text-white hover:bg-brand-700"
            >
              {mutation.isPending ? "Registrando..." : "Registrar cliente"}
            </Button>
          </div>
        </form>
      </DialogContent>
    </Dialog>
  )
}