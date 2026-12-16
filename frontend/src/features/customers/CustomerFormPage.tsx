import { useState, type ChangeEvent, type ComponentProps, type ReactNode } from "react"
import { useMutation, useQuery, useQueryClient } from "@tanstack/react-query"
import { ArrowLeft, Check, Mail, MapPin, Phone, Save, UserPlus, Users } from "lucide-react"
import type { LucideIcon } from "lucide-react"
import { Link, useNavigate, useParams } from "react-router-dom"
import { toast } from "sonner"
import { Button } from "@/components/ui/button"
import { Input } from "@/components/ui/input"
import { getErrorMessage } from "@/lib/errors"
import { cn } from "@/lib/utils"
import { createCustomer, fetchCustomer, updateCustomer } from "./api"
import type { Customer, CustomerPayload } from "./types"
import { customerError } from "./utils"

const EMAIL_RE = /^[^\s@]+@[^\s@]+\.[^\s@]+$/

interface FormState {
  first_name: string
  last_name: string
  email: string
  phone: string
  address: string
}
type Errors = Partial<Record<keyof FormState, string>>

function Field({
  label,
  required,
  error,
  htmlFor,
  children,
}: {
  label: string
  required?: boolean
  error?: string
  htmlFor: string
  children: ReactNode
}) {
  return (
    <div className="space-y-2">
      <label htmlFor={htmlFor} className="text-sm font-semibold text-slate-700">
        {label}
        {required && <span className="ml-1 text-blue-500">*</span>}
      </label>
      {children}
      {error && (
        <p role="alert" className="text-xs text-red-600">
          {error}
        </p>
      )}
    </div>
  )
}

function IconInput({
  icon: Icon,
  className,
  ...props
}: ComponentProps<"input"> & { icon: LucideIcon }) {
  return (
    <div className="relative">
      <Icon className="pointer-events-none absolute left-4 top-1/2 size-4 -translate-y-1/2 text-slate-400" />
      <Input {...props} className={cn("h-12 rounded-xl pl-11", className)} />
    </div>
  )
}

function CustomerForm({ initial }: { initial?: Customer }) {
  const navigate = useNavigate()
  const qc = useQueryClient()
  const editing = !!initial

  // Producción marca correo y dirección como obligatorios al crear.
  // Al editar son opcionales: hay clientes viejos sin esos datos y el backend los acepta vacíos.
  const strict = !editing

  const [form, setForm] = useState<FormState>({
    first_name: initial?.first_name ?? "",
    last_name: initial?.last_name ?? "",
    email: initial?.email ?? "",
    phone: initial?.phone ?? "",
    address: initial?.address ?? "",
  })
  const [errors, setErrors] = useState<Errors>({})

  const set = (key: keyof FormState) => (e: ChangeEvent<HTMLInputElement>) => {
    setForm((f) => ({ ...f, [key]: e.target.value }))
    if (errors[key]) setErrors((er) => ({ ...er, [key]: undefined }))
  }

  const save = useMutation({
    mutationFn: (payload: CustomerPayload) =>
      initial ? updateCustomer(initial.id, payload) : createCustomer(payload),
    onSuccess: () => {
      toast.success(editing ? "Cliente actualizado" : "Cliente creado")
      qc.invalidateQueries({ queryKey: ["customers"] })
      if (initial) qc.invalidateQueries({ queryKey: ["customer", String(initial.id)] })
      navigate("/customers")
    },
    onError: (e) => toast.error(customerError(e)),
  })

  function validate(): Errors {
    const er: Errors = {}
    const req = "Este campo es obligatorio"
    if (!form.first_name.trim()) er.first_name = req
    if (!form.last_name.trim()) er.last_name = req
    if (!form.phone.trim()) er.phone = req
    if (strict && !form.email.trim()) er.email = req
    if (strict && !form.address.trim()) er.address = req
    if (form.email.trim() && !EMAIL_RE.test(form.email.trim())) er.email = "Escribe un correo válido"
    return er
  }

  function onSubmit(e: React.FormEvent) {
    e.preventDefault()
    const er = validate()
    setErrors(er)
    if (Object.keys(er).length > 0) return

    save.mutate({
      first_name: form.first_name.trim(),
      last_name: form.last_name.trim(),
      phone: form.phone.trim(),
      email: form.email.trim() || null,
      address: form.address.trim() || null,
    })
  }

  const HeaderIcon = editing ? Users : UserPlus
  const SubmitIcon = editing ? Save : Check

  return (
    <div className="overflow-hidden rounded-2xl border bg-white shadow-sm">
      <div className="h-1 bg-linear-to-r from-brand-900 to-sky-400" />

      <div className="flex items-center gap-4 border-b bg-slate-50/60 px-8 py-5">
        <span className="flex size-12 items-center justify-center rounded-xl bg-linear-to-br from-brand-600 to-brand-900 text-white">
          <HeaderIcon className="size-5" />
        </span>
        <div>
          <h3 className="font-semibold text-slate-900">
            {editing ? "Editar información" : "Información del cliente"}
          </h3>
          <p className="text-sm text-slate-400">
            Los campos con <span className="font-bold text-blue-500">*</span> son obligatorios
          </p>
        </div>
      </div>

      <form onSubmit={onSubmit} noValidate className="space-y-6 p-8">
        <div className="grid gap-6 sm:grid-cols-2">
          <Field label="Nombre" required error={errors.first_name} htmlFor="first_name">
            <Input
              id="first_name"
              value={form.first_name}
              onChange={set("first_name")}
              placeholder="Juan"
              autoComplete="off"
              aria-invalid={!!errors.first_name}
              className="h-12 rounded-xl"
            />
          </Field>
          <Field label="Apellido" required error={errors.last_name} htmlFor="last_name">
            <Input
              id="last_name"
              value={form.last_name}
              onChange={set("last_name")}
              placeholder="Pérez"
              autoComplete="off"
              aria-invalid={!!errors.last_name}
              className="h-12 rounded-xl"
            />
          </Field>
        </div>

        <Field label="Correo electrónico" required={strict} error={errors.email} htmlFor="email">
          <IconInput
            id="email"
            type="email"
            icon={Mail}
            value={form.email}
            onChange={set("email")}
            placeholder="cliente@email.com"
            autoComplete="off"
            aria-invalid={!!errors.email}
          />
        </Field>

        <Field label="Teléfono" required error={errors.phone} htmlFor="phone">
          <IconInput
            id="phone"
            type="tel"
            icon={Phone}
            value={form.phone}
            onChange={set("phone")}
            placeholder="5512345678"
            autoComplete="off"
            aria-invalid={!!errors.phone}
          />
        </Field>

        <Field label="Dirección" required={strict} error={errors.address} htmlFor="address">
          <IconInput
            id="address"
            icon={MapPin}
            value={form.address}
            onChange={set("address")}
            placeholder="Calle, número, colonia, ciudad"
            autoComplete="off"
            aria-invalid={!!errors.address}
          />
        </Field>

        <div className="flex items-center justify-between border-t pt-6">
          <Button asChild variant="outline" className="h-12 rounded-xl px-5">
            <Link to="/customers">
              <ArrowLeft className="size-4" />
              Cancelar
            </Link>
          </Button>
          <Button
            type="submit"
            disabled={save.isPending}
            className="h-12 rounded-xl bg-linear-to-r from-brand-700 to-brand-900 px-6 font-semibold text-white shadow-lg shadow-brand-700/30 hover:opacity-90"
          >
            <SubmitIcon className="size-4" />
            {save.isPending ? "Guardando..." : editing ? "Guardar cambios" : "Crear cliente"}
          </Button>
        </div>
      </form>
    </div>
  )
}

export default function CustomerFormPage() {
  const { id } = useParams()
  const editing = !!id

  const { data, isLoading, error } = useQuery({
    queryKey: ["customer", id],
    queryFn: () => fetchCustomer(id!),
    enabled: editing,
  })

  return (
    <div className="mx-auto max-w-3xl space-y-6">
      <div className="flex items-center gap-4">
        <Button
          asChild
          variant="outline"
          size="icon"
          className="size-11 rounded-xl shadow-sm"
          aria-label="Volver a clientes"
        >
          <Link to="/customers">
            <ArrowLeft className="size-4" />
          </Link>
        </Button>
        <div>
          <h2 className="text-2xl font-bold text-slate-900">
            {editing ? "Editar cliente" : "Nuevo cliente"}
          </h2>
          <p className="text-slate-500">
            {editing
              ? "Modifica los datos del cliente"
              : "Completa la información para registrar al cliente"}
          </p>
        </div>
      </div>

      {editing && isLoading && <div className="h-96 animate-pulse rounded-2xl bg-slate-200" />}

      {editing && error && (
        <div className="rounded-xl border border-red-200 bg-red-50 p-4 text-red-700">
          {getErrorMessage(error)}
        </div>
      )}

      {!editing && <CustomerForm />}
      {editing && data && <CustomerForm key={data.id} initial={data} />}
    </div>
  )
}