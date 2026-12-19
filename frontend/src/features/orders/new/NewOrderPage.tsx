import { useEffect, useState } from "react"
import { useNavigate } from "react-router-dom"
import { useMutation, useQuery, useQueryClient } from "@tanstack/react-query"
import {
  ArrowLeft,
  ArrowRight,
  Check,
  ClipboardList,
  Monitor,
  Plus,
  Search,
  User,
} from "lucide-react"
import { toast } from "sonner"
import { Button } from "@/components/ui/button"
import { Input } from "@/components/ui/input"
import { Label } from "@/components/ui/label"
import { cn } from "@/lib/utils"
import { getErrorMessage } from "@/lib/errors"
import {
  SERVICE_TYPES,
  WARRANTY_OPTIONS,
  buildTechnicalNotes,
  type WarrantyMode,
} from "../../orders/serviceTypes"
import WarrantySelector from "../../orders/components/WarrantySelector"
import {
  createOrder,
  fetchBrands,
  fetchDeviceTypes,
  requiresPassword,
  saveDevice,
  searchCustomers,
  type Customer,
} from "./api"
import NewCustomerDialog from "./NewCustomerDialog"

const STEPS = [
  { title: "Cliente", subtitle: "Busca o registra al cliente", icon: User },
  { title: "Dispositivo", subtitle: "Registra el equipo del cliente", icon: Monitor },
  { title: "Servicio", subtitle: "Detalla el servicio a realizar", icon: ClipboardList },
]

const labelClass = "text-xs font-semibold uppercase tracking-wide text-slate-500"
const fieldClass =
  "w-full rounded-xl border border-slate-200 bg-white px-4 text-sm text-slate-900 outline-none transition placeholder:text-slate-400 focus:border-brand-600 focus:ring-2 focus:ring-brand-600/20 disabled:cursor-not-allowed disabled:bg-slate-50 disabled:text-slate-400"

const emptyDevice = {
  device_type_id: "",
  brand_id: "",
  model: "",
  serial_number: "",
  password: "",
  physical_condition: "",
  accessories: "",
  notes: "",
}

const emptyService = {
  typeId: 1,
  issue: "",
  cost: "",
  notes: "",
  warrantyMode: "full" as WarrantyMode,
  warrantyOther: "",
}
const normalize = (s: string) =>
  s.normalize("NFD").replace(/[\u0300-\u036f]/g, "").toLowerCase().trim()

const fullName = (c: Customer) => `${c.first_name} ${c.last_name}`.trim()

export default function NewOrderPage() {
  const navigate = useNavigate()
  const queryClient = useQueryClient()

  const [step, setStep] = useState(0)
  const [customer, setCustomer] = useState<Customer | null>(null)
  const [device, setDevice] = useState(emptyDevice)
  const [deviceId, setDeviceId] = useState<number | null>(null)
  const [service, setService] = useState(emptyService)

  // Paso 1: búsqueda de cliente
  const [search, setSearch] = useState("")
  const [debounced, setDebounced] = useState("")
  const [dialogOpen, setDialogOpen] = useState(false)

  useEffect(() => {
    const t = setTimeout(() => setDebounced(search.trim()), 300)
    return () => clearTimeout(t)
  }, [search])

  // El backend busca cada campo por separado (no "nombre apellido"):
  // se envía la primera palabra y el resto se filtra aquí.
  const firstWord = debounced.split(/\s+/)[0] ?? ""
  const customersQuery = useQuery({
    queryKey: ["customers-search", firstWord],
    queryFn: () => searchCustomers(firstWord),
    enabled: !customer && firstWord.length >= 2,
  })

  const words = normalize(debounced).split(/\s+/).filter(Boolean)
  const results = (customersQuery.data ?? [])
    .filter((c) => {
      const hay = normalize(`${c.first_name} ${c.last_name} ${c.phone}`)
      return words.every((w) => hay.includes(w))
    })
    .slice(0, 8)

  // Paso 2: tipos y marcas
  const typesQuery = useQuery({
    queryKey: ["device-types"],
    queryFn: fetchDeviceTypes,
    staleTime: 5 * 60 * 1000,
  })
  const typeId = Number(device.device_type_id) || 0
  const brandsQuery = useQuery({
    queryKey: ["brands", typeId],
    queryFn: () => fetchBrands(typeId),
    enabled: typeId > 0,
    staleTime: 5 * 60 * 1000,
  })

  const selectedType = typesQuery.data?.find((t) => t.id === typeId)
  const passwordEnabled = requiresPassword(selectedType)

  function setDeviceField(key: keyof typeof emptyDevice, value: string) {
    setDevice((d) => ({ ...d, [key]: value }))
  }

  function changeType(value: string) {
    const next = typesQuery.data?.find((t) => t.id === Number(value))
    setDevice((d) => ({
      ...d,
      device_type_id: value,
      brand_id: "",
      password: requiresPassword(next) ? d.password : "",
    }))
  }

  // Validaciones por paso
  function validateStep(s: number): string | null {
    if (s === 0 && !customer) return "Selecciona o registra un cliente"
    if (s === 1) {
      if (!device.device_type_id) return "Selecciona el tipo de dispositivo"
      if (!device.brand_id) return "Selecciona la marca"
      if (!device.model.trim()) return "Escribe el modelo del equipo"
    }
         if (service.warrantyMode === "other" && !service.warrantyOther.trim())
        return "Escribe el motivo por el que no lleva garantía"
    return null
  }

  function next() {
    const error = validateStep(step)
    if (error) return toast.error(error)
    setStep((s) => s + 1)
  }

  const submit = useMutation({
    mutationFn: async () => {
      const saved = await saveDevice(deviceId, {
        device_type_id: Number(device.device_type_id),
        brand_id: Number(device.brand_id),
        model: device.model.trim(),
        serial_number: device.serial_number.trim() || null,
        password: passwordEnabled ? device.password.trim() || null : null,
        accessories: device.accessories.trim() || null,
        physical_condition: device.physical_condition.trim() || null,
        notes: device.notes.trim() || null,
      })
      // Si la orden falla, al reintentar se actualiza este mismo equipo.
      setDeviceId(saved.id)

      return createOrder({
        customer_id: customer!.id,
        device_id: saved.id,
        issue_reported: service.issue.trim(),
                technical_notes: buildTechnicalNotes(service.typeId, service.notes, {
          mode: service.warrantyMode,
          other: service.warrantyOther,
        }),
      })
    },
    onSuccess: (orderId) => {
      toast.success("Orden creada")
      queryClient.invalidateQueries({ queryKey: ["orders"] })
      queryClient.invalidateQueries({ queryKey: ["dashboard"] })
      navigate(orderId ? `/orders/${orderId}` : "/orders")
    },
    onError: (err) => toast.error(getErrorMessage(err)),
  })

  function handleCreate() {
    const error = validateStep(0) ?? validateStep(1) ?? validateStep(2)
    if (error) return toast.error(error)
    submit.mutate()
  }

//  const serviceName = SERVICE_TYPES.find((t) => t.id === service.typeId)?.name
  const brandName = brandsQuery.data?.find((b) => b.id === Number(device.brand_id))?.name

  return (
    <div className="mx-auto max-w-5xl space-y-5">
      <button
        type="button"
        onClick={() => navigate("/orders")}
        className="flex items-center gap-3 text-slate-500 transition hover:text-slate-800"
      >
        <span className="flex size-10 items-center justify-center rounded-xl border border-slate-200 bg-white">
          <ArrowLeft className="size-4" />
        </span>
        Volver a órdenes
      </button>

      <div className="grid overflow-hidden rounded-3xl bg-white shadow-xl shadow-brand-900/10 md:grid-cols-[320px_1fr]">
        {/* Panel izquierdo */}
        <aside className="relative flex flex-col overflow-hidden bg-gradient-to-b from-brand-900 to-brand-600 p-8 text-white">
          <div className="pointer-events-none absolute -right-16 -top-16 size-56 rounded-full bg-white/10" />
          <p className="text-xs font-bold uppercase tracking-widest text-blue-300">
            Delux Tecnología
          </p>
          <h1 className="mt-2 text-2xl font-bold leading-tight">
            Nueva orden
            <br />
            de servicio
          </h1>

          <ol className="relative mt-10">
            {STEPS.map((s, i) => {
              const done = i < step
              const active = i === step
              const Icon = s.icon
              return (
                <li key={s.title} className="relative flex gap-4 pb-8 last:pb-0">
                  {i < STEPS.length - 1 && (
                    <span className="absolute left-6 top-12 h-8 w-px bg-white/20" />
                  )}
                  <span
                    className={cn(
                      "z-10 flex size-12 shrink-0 items-center justify-center rounded-2xl",
                      done && "bg-emerald-500 text-white",
                      active && "bg-white text-brand-700",
                      !done && !active && "bg-white/10 text-white/50",
                    )}
                  >
                    {done ? <Check className="size-5" /> : <Icon className="size-5" />}
                  </span>
                  <div className="pt-0.5">
                    <p
                      className={cn(
                        "font-semibold",
                        done && "text-emerald-300",
                        !done && !active && "text-white/50",
                      )}
                    >
                      {s.title}
                    </p>
                    <p className={cn("text-sm", active ? "text-blue-200" : "text-white/40")}>
                      {s.subtitle}
                    </p>
                  </div>
                </li>
              )
            })}
          </ol>

          {step > 0 && customer && (
            <div className="relative mt-auto space-y-3 border-t border-white/15 pt-5 text-sm">
              <p className="text-xs font-bold uppercase tracking-widest text-blue-300">
                Resumen
              </p>
              <div>
                <p className="text-xs uppercase text-blue-300/80">Cliente</p>
                <p className="font-semibold">{fullName(customer)}</p>
              </div>
              {step > 1 && device.model.trim() && (
                <>
                  <div>
                    <p className="text-xs uppercase text-blue-300/80">Dispositivo</p>
                    <p className="font-semibold">{device.model.trim()}</p>
                  </div>
                  <div>
                    <p className="text-xs uppercase text-blue-300/80">Tipo</p>
                    <p className="font-semibold">{selectedType?.name}</p>
                  </div>
                </>
              )}
            </div>
          )}
        </aside>

        {/* Panel derecho */}
        <section className="flex min-h-[540px] flex-col">
          <div className="flex-1 p-8">
            {step === 0 && (
              <div className="space-y-6">
                <Header icon={User} title="Cliente" subtitle="Busca o registra al cliente" />

                <div className="flex items-center justify-between gap-4">
                  <p className="text-sm text-slate-500">
                    Escribe el nombre o teléfono del cliente para buscarlo
                  </p>
                  <Button
                    type="button"
                    onClick={() => setDialogOpen(true)}
                    className="h-10 shrink-0 rounded-xl bg-brand-900 text-white hover:bg-brand-700"
                  >
                    <Plus className="size-4" /> Nuevo cliente
                  </Button>
                </div>

                {customer ? (
                  <div className="flex items-center justify-between rounded-2xl border border-emerald-200 bg-emerald-50 p-4">
                    <div className="flex items-center gap-3">
                      <span className="flex size-10 items-center justify-center rounded-xl bg-emerald-500 text-white">
                        <Check className="size-5" />
                      </span>
                      <div>
                        <p className="font-semibold text-slate-900">{fullName(customer)}</p>
                        <p className="text-sm text-slate-500">{customer.phone}</p>
                      </div>
                    </div>
                    <Button
                      type="button"
                      variant="outline"
                      className="rounded-xl"
                      onClick={() => {
                        setCustomer(null)
                        setSearch("")
                      }}
                    >
                      Cambiar
                    </Button>
                  </div>
                ) : (
                  <div className="space-y-1.5">
                    <Label className={labelClass}>
                      Buscar cliente <span className="text-red-500">*</span>
                    </Label>
                    <div className="relative">
                      <Search className="absolute left-4 top-1/2 size-4 -translate-y-1/2 text-slate-400" />
                      <Input
                        autoFocus
                        value={search}
                        onChange={(e) => setSearch(e.target.value)}
                        placeholder="Buscar por nombre o teléfono..."
                        className="h-12 rounded-xl pl-11"
                      />
                    </div>

                    {debounced.length >= 2 && (
                      <div className="overflow-hidden rounded-2xl border border-slate-200 bg-white shadow-lg">
                        {customersQuery.isFetching ? (
                          <p className="p-4 text-sm text-slate-500">Buscando...</p>
                        ) : customersQuery.isError ? (
                          <p className="p-4 text-sm text-red-600">
                            {getErrorMessage(customersQuery.error)}
                          </p>
                        ) : results.length === 0 ? (
                          <p className="p-4 text-sm text-slate-500">
                            Sin resultados. Usa "Nuevo cliente" para registrarlo.
                          </p>
                        ) : (
                          results.map((c) => (
                            <button
                              key={c.id}
                              type="button"
                              onClick={() => setCustomer(c)}
                              className="block w-full border-b border-slate-100 px-5 py-3 text-left last:border-0 hover:bg-slate-50"
                            >
                              <p className="font-semibold text-slate-900">{fullName(c)}</p>
                              <p className="text-sm text-slate-500">{c.phone}</p>
                            </button>
                          ))
                        )}
                      </div>
                    )}
                  </div>
                )}
              </div>
            )}

            {step === 1 && (
              <div className="space-y-5">
                <Header
                  icon={Monitor}
                  title="Dispositivo"
                  subtitle="Registra el equipo del cliente"
                />

                <div className="grid gap-5 sm:grid-cols-2">
                  <div className="space-y-1.5">
                    <Label className={labelClass}>
                      Tipo de dispositivo <span className="text-red-500">*</span>
                    </Label>
                    <select
                      value={device.device_type_id}
                      onChange={(e) => changeType(e.target.value)}
                      className={cn(fieldClass, "h-12")}
                    >
                      <option value="">Selecciona tipo</option>
                      {typesQuery.data?.map((t) => (
                        <option key={t.id} value={t.id}>
                          {t.name}
                        </option>
                      ))}
                    </select>
                  </div>

                  <div className="space-y-1.5">
                    <Label className={labelClass}>
                      Marca <span className="text-red-500">*</span>
                    </Label>
                    <select
                      value={device.brand_id}
                      onChange={(e) => setDeviceField("brand_id", e.target.value)}
                      disabled={!typeId || brandsQuery.isLoading}
                      className={cn(fieldClass, "h-12")}
                    >
                      <option value="">
                        {brandsQuery.isLoading ? "Cargando..." : "Selecciona marca"}
                      </option>
                      {brandsQuery.data?.map((b) => (
                        <option key={b.id} value={b.id}>
                          {b.name}
                        </option>
                      ))}
                    </select>
                  </div>
                </div>

                <div className="space-y-1.5">
                  <Label className={labelClass}>
                    Modelo <span className="text-red-500">*</span>
                  </Label>
                  <input
                    value={device.model}
                    onChange={(e) => setDeviceField("model", e.target.value)}
                    placeholder="Ej: HP LaserJet 1020, iPhone 15..."
                    className={cn(fieldClass, "h-12")}
                  />
                </div>

                <div className="grid gap-5 sm:grid-cols-2">
                  <div className="space-y-1.5">
                    <Label className={labelClass}>Número de serie</Label>
                    <input
                      value={device.serial_number}
                      onChange={(e) => setDeviceField("serial_number", e.target.value)}
                      placeholder="SN123456"
                      className={cn(fieldClass, "h-12")}
                    />
                  </div>
                  <div className="space-y-1.5">
                    <Label className={labelClass}>Contraseña del equipo</Label>
                    <input
                      value={device.password}
                      onChange={(e) => setDeviceField("password", e.target.value)}
                      disabled={!passwordEnabled}
                      placeholder={
                        !typeId
                          ? "Selecciona un tipo primero"
                          : passwordEnabled
                            ? "Contraseña o patrón"
                            : "No aplica para este tipo"
                      }
                      className={cn(fieldClass, "h-12")}
                    />
                  </div>
                </div>

                <div className="space-y-1.5">
                  <Label className={labelClass}>Estado físico</Label>
                  <input
                    value={device.physical_condition}
                    onChange={(e) => setDeviceField("physical_condition", e.target.value)}
                    placeholder="Ej: Buen estado, pantalla rayada..."
                    className={cn(fieldClass, "h-12")}
                  />
                </div>

                <div className="space-y-1.5">
                  <Label className={labelClass}>Accesorios</Label>
                  <input
                    value={device.accessories}
                    onChange={(e) => setDeviceField("accessories", e.target.value)}
                    placeholder="Ej: Cargador, funda, caja..."
                    className={cn(fieldClass, "h-12")}
                  />
                </div>

            
              </div>
            )}

            {step === 2 && (
              <div className="space-y-5">
                <Header
                  icon={ClipboardList}
                  title="Servicio"
                  subtitle="Detalla el servicio a realizar"
                />

                <div className="space-y-1.5">
                  <Label className={labelClass}>Tipo de servicio</Label>
                  <div className="grid grid-cols-2 gap-3">
                    {SERVICE_TYPES.map((t) => {
                      const selected = service.typeId === t.id
                      return (
                        <button
                          key={t.id}
                          type="button"
                          onClick={() => setService((s) => ({ ...s, typeId: t.id }))}
                          className={cn(
                            "flex h-12 items-center justify-between rounded-xl border px-4 text-sm font-medium transition",
                            selected
                              ? "border-brand-600 bg-blue-50 text-brand-700"
                              : "border-slate-200 text-slate-600 hover:bg-slate-50",
                          )}
                        >
                          {t.name}
                          {selected && <span className="size-2 rounded-full bg-brand-700" />}
                        </button>
                      )
                    })}
                  </div>
                </div>

                <div className="space-y-1.5">
                  <Label className={labelClass}>
                    Falla reportada <span className="text-red-500">*</span>
                  </Label>
                  <textarea
                    value={service.issue}
                    onChange={(e) => setService((s) => ({ ...s, issue: e.target.value }))}
                    placeholder="¿Qué falla reporta el cliente?"
                    rows={3}
                    className={cn(fieldClass, "resize-none py-3")}
                  />
                </div>


                <div className="space-y-1.5">
                  <Label className={labelClass}>Notas técnicas</Label>
                  <textarea
                    value={service.notes}
                    onChange={(e) => setService((s) => ({ ...s, notes: e.target.value }))}
                    placeholder="Prediagnostico técnico inicial..."
                    rows={3}
                    className={cn(fieldClass, "resize-none py-3")}
                  />
                </div>
                <WarrantySelector
                  mode={service.warrantyMode}
                  other={service.warrantyOther}
                  onChange={(w) =>
                    setService((s) => ({ ...s, warrantyMode: w.mode, warrantyOther: w.other }))
                  }
                />
                <div className="rounded-2xl border border-slate-200 bg-slate-50 p-5">
                  <p className="mb-3 text-xs font-bold uppercase tracking-widest text-slate-400">
                    Confirmación
                  </p>
                  <div className="grid grid-cols-2 gap-4 text-sm">
                    <Summary label="Cliente" value={customer ? fullName(customer) : "—"} />
                    <Summary label="Dispositivo" value={device.model.trim() || "—"} />
                    <Summary
                      label="Tipo"
                      value={[selectedType?.name, brandName].filter(Boolean).join(" · ") || "—"}
                    />
                    <Summary
                      label="Garantía"
                      value={
                        WARRANTY_OPTIONS.find((o) => o.mode === service.warrantyMode)?.label ?? "—"
                      }
                    />                  </div>
                </div>
              </div>
            )}
          </div>

          {/* Pie */}
          <div className="flex items-center justify-between border-t border-slate-100 px-8 py-5">
            <div className="w-32">
              {step > 0 && (
                <Button
                  type="button"
                  variant="outline"
                  className="h-11 rounded-xl"
                  disabled={submit.isPending}
                  onClick={() => setStep((s) => s - 1)}
                >
                  <ArrowLeft className="size-4" /> Anterior
                </Button>
              )}
            </div>

            <div className="flex items-center gap-1.5">
              {STEPS.map((_, i) => (
                <span
                  key={i}
                  className={cn(
                    "h-2 rounded-full transition-all",
                    i === step ? "w-8 bg-brand-700" : "w-2",
                    i < step && "bg-emerald-500",
                    i > step && "bg-slate-200",
                  )}
                />
              ))}
            </div>

            <div className="flex w-32 justify-end">
              {step < 2 ? (
                <Button
                  type="button"
                  onClick={next}
                  className="h-11 rounded-xl bg-brand-900 px-6 text-white hover:bg-brand-700"
                >
                  Siguiente <ArrowRight className="size-4" />
                </Button>
              ) : (
                <Button
                  type="button"
                  onClick={handleCreate}
                  disabled={submit.isPending}
                  className="h-11 whitespace-nowrap rounded-xl bg-brand-900 px-6 text-white hover:bg-brand-700"
                >
                  <Check className="size-4" />
                  {submit.isPending ? "Creando..." : "Crear orden"}
                </Button>
              )}
            </div>
          </div>
        </section>
      </div>

      <NewCustomerDialog
        open={dialogOpen}
        onOpenChange={setDialogOpen}
        onCreated={(c) => {
          setCustomer(c)
          queryClient.invalidateQueries({ queryKey: ["customers-search"] })
        }}
      />
    </div>
  )
}

function Header({
  icon: Icon,
  title,
  subtitle,
}: {
  icon: React.ComponentType<{ className?: string }>
  title: string
  subtitle: string
}) {
  return (
    <div>
      <div className="flex items-center gap-3">
        <span className="flex size-8 items-center justify-center rounded-lg bg-blue-50 text-brand-700">
          <Icon className="size-4" />
        </span>
        <h2 className="text-xl font-bold text-slate-900">{title}</h2>
      </div>
      <p className="ml-11 mt-1 text-slate-400">{subtitle}</p>
    </div>
  )
}

function Summary({ label, value }: { label: string; value: string }) {
  return (
    <div>
      <p className="text-xs uppercase text-slate-400">{label}</p>
      <p className="font-semibold text-slate-700">{value}</p>
    </div>
  )
}