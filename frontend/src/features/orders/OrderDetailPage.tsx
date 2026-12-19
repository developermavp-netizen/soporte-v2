import { useState } from "react"
import { useQuery } from "@tanstack/react-query"
import { Link, useParams } from "react-router-dom"
import {
  ArrowLeft,
  CheckCircle2,
  ChevronRight,
  Clock,
  FileText,
  History,
  Lock,
  MessageSquare,
  PackageCheck,
  Pencil,
  Phone,
  Printer,
  RefreshCw,
  Smartphone,
  Stethoscope,
  TrendingUp,
  User,
  Wallet,
  Wrench,
} from "lucide-react"
import { Tabs, TabsContent, TabsList, TabsTrigger } from "@/components/ui/tabs"
import { useAuth } from "@/features/auth/useAuth"
import { tint } from "@/lib/color"
import { getErrorMessage } from "@/lib/errors"
import { dateTime, money } from "@/lib/format"
import { cn } from "@/lib/utils"
import { fetchOrder } from "./api"
import DeliveryButtons from "./components/DeliveryButtons"
import EditOrderDialog, { type EditableOrder } from "./components/EditOrderDialog"
import NoteForm from "./components/NoteForm"
import NoteImages from "./components/NoteImages"
import RepairsSection, { type RepairItem } from "./components/RepairsSection"
import SectionCard from "./components/SectionCard"
import StatusPanel from "./components/StatusPanel"
import TextSection from "./components/TextSection"
import { parseServiceType } from "./serviceTypes"
import { customerName, financials, imagesOf, toNumber } from "./utils"
import { PrintTicketButton, type ReceptionTicketData } from "../ReceptionTicket"
import { PrintThermalTicketButton, type ThermalTicketData } from "../ThermalTicket"
import type { DeliverySource } from "../deliveryData"
import ServiceSummary from "./components/ServiceSummary"
import { warrantyNotice } from "../deliveryTerms"
/** Si es false, VENTAS no ve costo de reparación ni ganancia (solo lo pagado). */
const SALES_SEES_PROFIT = true

/** Las imágenes de una nota pueden llegar como arreglo o como texto JSON. */
function noteImages(raw: unknown): string[] {
  let list: unknown = raw
  if (typeof raw === "string") {
    try {
      list = JSON.parse(raw)
    } catch {
      return []
    }
  }
  if (!Array.isArray(list)) return []
  return list
    .map((i) => (typeof i === "string" ? i : (i as { url?: string } | null)?.url))
    .filter((u): u is string => !!u)
}

function Stat({
  label,
  value,
  className,
  highlight,
}: {
  label: string
  value: string
  className?: string
  highlight?: boolean
}) {
  return (
    <div
      className={cn(
        "rounded-xl border border-white/15 bg-white/10 px-3 py-2.5 text-center",
        highlight && "bg-white/20 ring-1 ring-white/30"
      )}
    >
      <p className="text-[10px] font-semibold uppercase tracking-wider text-white/70">{label}</p>
      <p className={cn("mt-0.5 text-base font-bold sm:text-lg", className)}>{value}</p>
    </div>
  )
}

function Field({ label, value }: { label: string; value?: string | null }) {
  return (
    <div className="min-w-0">
      <dt className="text-[11px] font-semibold uppercase tracking-wider text-slate-500">{label}</dt>
      <dd className="mt-0.5 break-words text-sm text-slate-700">{value || "—"}</dd>
    </div>
  )
}

function Row({ label, value, className }: { label: string; value: string; className?: string }) {
  return (
    <div className="flex items-center justify-between text-sm">
      <dt className="text-slate-500">{label}</dt>
      <dd className={cn("font-semibold", className)}>{value}</dd>
    </div>
  )
}

function TabCount({ n }: { n: number }) {
  if (n === 0) return null
  return (
    <span className="ml-1.5 rounded-full bg-slate-200 px-1.5 py-0.5 text-[10px] font-semibold text-slate-600">
      {n}
    </span>
  )
}

function EmptyHint({ children }: { children: React.ReactNode }) {
  return (
    <p className="rounded-2xl border border-dashed bg-white/60 py-10 text-center text-sm italic text-slate-500">
      {children}
    </p>
  )
}

function DetailSkeleton() {
  return (
    <div className="mx-auto max-w-6xl animate-pulse space-y-6">
      <div className="h-5 w-48 rounded bg-slate-200" />
      <div className="h-32 rounded-3xl bg-slate-200" />
      <div className="grid gap-6 lg:grid-cols-[1fr_20rem]">
        <div className="space-y-6">
          <div className="h-40 rounded-2xl bg-slate-200" />
          <div className="h-64 rounded-2xl bg-slate-200" />
        </div>
        <div className="space-y-6">
          <div className="h-48 rounded-2xl bg-slate-200" />
        </div>
      </div>
    </div>
  )
}

export default function OrderDetailPage() {
  const { id = "" } = useParams()
  const { user } = useAuth()
  const [editOpen, setEditOpen] = useState(false)
  const role = user?.role?.name
  const canEdit = role === "ADMIN" || role === "TECNICO"

  const {
    data: order,
    isLoading,
    error,
  } = useQuery({
    queryKey: ["order", id],
    queryFn: () => fetchOrder(id),
  })

  if (isLoading) return <DetailSkeleton />

  if (error || !order) {
    return (
      <div className="mx-auto max-w-xl space-y-4 py-16 text-center">
        <p className="text-red-600">{error ? getErrorMessage(error) : "Orden no encontrada"}</p>
        <Link to="/orders" className="text-brand-700 hover:underline">
          Volver a órdenes
        </Link>
      </div>
    )
  }

  const fin = financials(order)
  const name = customerName(order)
  const device = order.device

  // Orden cerrada: no se edita ni se agregan notas o componentes (según producción)
  const statusKey = `${order.status?.code ?? ""} ${order.status?.name ?? ""}`.toUpperCase()
  const finished = statusKey.includes("TERMINAD") || statusKey.includes("ENTREGAD")
  const closed = finished || statusKey.includes("CANCELAD")
  const canEditOrder = canEdit && !closed
  const showProfit = role !== "VENTAS" || SALES_SEES_PROFIT

  // El backend no filtra las notas internas: aquí se ocultan a VENTAS
  const notes = (order.notes ?? []).filter((n) => role !== "VENTAS" || !Number(n.is_internal))
  const history = [...(order.status_history ?? [])].sort((a, b) => b.id - a.id)
  const payments = order.payments ?? []
  const deliveries = order.deliveries ?? []
  const repairs = (order.repairs ?? []) as unknown as RepairItem[]

  // El tipo de servicio vive como primera línea de technical_notes
  const parsedService = parseServiceType(order.technical_notes)
  const serviceType = parsedService.type
  const noWarranty = parsedService.noWarranty
  const noWarrantyText = warrantyNotice(parsedService.warranty)

  // Datos para el ticket de recepción (carta)
  const ticketData: ReceptionTicketData = {
    orderNumber: order.folio,
    internalId: order.id,
    createdAt: order.created_at,
    client: {
      name,
      phone: order.customer?.phone,
      email: order.customer?.email,
    },
    device: {
      type: device?.device_type?.name,
      brand: device?.brand?.name,
      model: device?.model,
      serialNumber: device?.serial_number,
      accessories: device?.accessories,
    },
    physicalCondition: device?.physical_condition,
    serviceType: serviceType?.name ?? null,
    serviceDescription: order.issue_reported,
        noWarrantyText,
  }

  // Datos para el ticket térmico (comprobante para el cliente)
  const thermalData: ThermalTicketData = {
    folio: order.folio,
    internalId: order.id,
    createdAt: order.created_at,
    customerName: name,
    customerPhone: order.customer?.phone,
    device: {
      type: device?.device_type?.name,
      brand: device?.brand?.name,
      model: device?.model,
      serialNumber: device?.serial_number,
      accessories: device?.accessories,
    },
    physicalCondition: device?.physical_condition,
    attendedBy: order.created_by,
    // El ticket térmico no tiene campo de tipo: se antepone a la falla.
    issue: serviceType ? `${serviceType.name}: ${order.issue_reported}` : order.issue_reported,
           noWarrantyText,
  }

  const actionBtn =
    "flex items-center gap-1.5 rounded-lg border bg-white px-3 py-1.5 text-xs font-medium text-slate-700 hover:bg-slate-50"

  return (
    <div className="mx-auto max-w-6xl space-y-5">
      {/* Barra superior */}
      <div className="flex flex-wrap items-center justify-between gap-3">
        <nav className="flex items-center gap-2 text-sm text-slate-500">
          <Link to="/orders" className="flex items-center gap-1.5 hover:text-brand-700">
            <ArrowLeft className="size-4" />
            Órdenes
          </Link>
          <ChevronRight className="size-3.5 text-slate-300" />
          <span className="font-medium text-slate-700">{order.folio}</span>
        </nav>

        <div className="flex flex-wrap items-center gap-2">
          {canEditOrder && (
            <button type="button" onClick={() => setEditOpen(true)} className={actionBtn}>
              <Pencil className="size-3.5" />
              Editar
            </button>
          )}
          <PrintTicketButton
            data={ticketData}
            className={actionBtn}
            label={
              <>
                <FileText className="size-3.5" />
                Recepción
              </>
            }
          />
          <PrintThermalTicketButton
            data={thermalData}
            className={actionBtn}
            label={
              <>
                <Printer className="size-3.5" />
                Ticket
              </>
            }
          />
          {finished && <DeliveryButtons order={order as unknown as DeliverySource} />}
        </div>
      </div>

      {/* Cabecera compacta */}
      <section className="rounded-3xl bg-linear-to-r from-[#14257f] to-[#2451c4] p-5 text-white sm:p-6">
        <div className="flex flex-wrap items-start justify-between gap-3">
          <div className="min-w-0">
            <p className="text-[11px] font-semibold uppercase tracking-widest text-sky-200/80">
              Orden de servicio · #{order.id}
            </p>
            <h2 className="mt-0.5 truncate text-3xl font-bold sm:text-4xl">{order.folio}</h2>
                        {noWarranty && (
              <span className="mt-2 inline-flex items-center gap-1.5 rounded-full bg-amber-400/20 px-2.5 py-0.5 text-[11px] font-bold uppercase tracking-wide text-amber-200 ring-1 ring-amber-300/40">
                Sin garantía
              </span>
            )}
            <p className="mt-1 flex items-center gap-1.5 text-xs text-sky-100/70">
              <Clock className="size-3.5" />
              {dateTime(order.created_at)}
            </p>
          </div>
          {order.status && (
            <span
              className="inline-flex items-center gap-2 rounded-full border bg-white px-3.5 py-1.5 text-xs font-bold shadow-sm"
              style={tint(order.status.color).soft}
            >
              <span className="size-2 rounded-full bg-current" />
              {order.status.name}
            </span>
          )}
        </div>

        <div className={cn("mt-5 grid gap-2 sm:gap-3", showProfit ? "grid-cols-3" : "grid-cols-1")}>
          <Stat label="Pagado" value={money(fin.paid)} className="text-emerald-300" />
          {showProfit && (
            <>
              <Stat label="Costo" value={money(fin.repairs)} className="text-rose-300" />
              <Stat label="Ganancia" value={money(fin.profit)} className="text-white" highlight />
            </>
          )}
        </div>
      </section>
      {closed && (
        <div className="flex items-center gap-3 rounded-2xl border border-slate-200 bg-slate-100 px-4 py-3 text-sm text-slate-600">
          <Lock className="size-4 shrink-0 text-slate-500" />
          <p>
            <span className="font-semibold text-slate-800">
              Orden {order.status?.name?.toLowerCase() ?? "cerrada"}
            </span>{" "}
            · Solo consulta: ya no se puede modificar.
          </p>
        </div>
      )}
      <div className="grid items-start gap-6 lg:grid-cols-[1fr_20rem]">
        {/* Columna lateral: solo el estado. En móvil va primero */}
        <aside className="order-first space-y-6 lg:order-last">
<StatusPanel order={order} canEdit={canEditOrder} />
        </aside>

        {/* Columna principal */}
        <div className="min-w-0 space-y-6">
          {/* Cliente + dispositivo en una sola tarjeta */}
          <section className="overflow-hidden rounded-2xl border bg-white shadow-sm">
            <div className="grid divide-y sm:grid-cols-2 sm:divide-x sm:divide-y-0">
              <div className="p-5">
                <p className="mb-3 flex items-center gap-2 text-xs font-semibold uppercase tracking-wider text-slate-500">
                  <User className="size-4 text-brand-700" />
                  Cliente
                </p>
                <div className="flex items-start gap-3">
                  <span className="flex size-10 shrink-0 items-center justify-center rounded-full bg-brand-700 text-sm font-bold text-white">
                    {name.charAt(0).toUpperCase()}
                  </span>
                  <div className="min-w-0 text-sm">
                    <p className="font-semibold text-slate-900">{name}</p>
                    {order.customer?.phone && (
                      <p className="mt-0.5 flex items-center gap-1.5 text-slate-600">
                        <Phone className="size-3.5" />
                        {order.customer.phone}
                      </p>
                    )}
                    {order.customer?.alternative_phone && (
                      <p className="mt-0.5 flex items-center gap-1.5 text-slate-500">
                        <Phone className="size-3.5" />
                        {order.customer.alternative_phone}
                      </p>
                    )}
                  </div>
                </div>
              </div>

              <div className="p-5">
                <p className="mb-3 flex items-center gap-2 text-xs font-semibold uppercase tracking-wider text-slate-500">
                  <Smartphone className="size-4 text-brand-700" />
                  Dispositivo
                </p>
                <div className="flex flex-wrap items-center gap-2">
                  {device?.device_type && (
                    <span className="rounded-md border bg-blue-50 px-2 py-0.5 text-xs font-medium text-blue-700">
                      {device.device_type.name}
                    </span>
                  )}
                  {device?.brand && (
                    <span className="text-xs text-slate-500">{device.brand.name}</span>
                  )}
                </div>
                <p className="mt-1.5 text-lg font-semibold text-slate-900">{device?.model ?? "—"}</p>
              </div>
            </div>

            <dl className="grid grid-cols-2 gap-4 border-t bg-slate-50/60 p-5 sm:grid-cols-4">
              <Field label="No. serie" value={device?.serial_number} />
              <Field label="Contraseña" value={device?.password} />
              <Field label="Accesorios" value={device?.accessories} />
              <Field label="Estado físico" value={device?.physical_condition} />
            </dl>
          </section>

          {/* Pestañas */}
          <Tabs defaultValue="service" className="gap-4">
            <TabsList className="h-auto w-full justify-start overflow-x-auto">
              <TabsTrigger value="service" className="gap-1.5">
                <Wrench className="size-4" />
                Servicio
              </TabsTrigger>
              <TabsTrigger value="payments" className="gap-1.5">
                <Wallet className="size-4" />
                Pagos y entrega
                <TabCount n={payments.length + deliveries.length} />
              </TabsTrigger>
             <TabsTrigger value="history" className="gap-1.5">
                <History className="size-4" />
                Notas e historial
                <TabCount n={notes.length + history.length} />
              </TabsTrigger>
            </TabsList>

                      <TabsContent value="service" className="space-y-6">
              {closed ? (
                <ServiceSummary
                  folio={order.folio}
                  blocks={[
                    {
                      key: "issue",
                      title: "Falla reportada",
                      text: order.issue_reported,
                      badge: serviceType?.name,
                      emptyText: "Sin descripción",
                    },
                    {
                      key: "diagnosis",
                      title: "Diagnóstico",
                      text: order.diagnosis,
                      images: imagesOf(order.diagnosis_images),
                      emptyText: "No se registró diagnóstico",
                    },
                    {
                      key: "follow_up",
                      title: "Seguimiento",
                      text: order.follow_up,
                      images: imagesOf(order.follow_up_images),
                      emptyText: "No se registró seguimiento",
                    },
                    {
                      key: "solution",
                      title: "Solución",
                      text: order.solution,
                      images: imagesOf(order.solution_images),
                      emptyText: "No se registró solución",
                    },
                  ]}
                />
              ) : (
                <>
                  <SectionCard icon={Wrench} title="Falla reportada">
                    {serviceType && (
                      <span className="mb-3 inline-block rounded-full border border-brand-700/30 bg-blue-50 px-3 py-0.5 text-[11px] font-bold uppercase tracking-wide text-brand-700">
                        {serviceType.name}
                      </span>
                    )}
                    <p className="whitespace-pre-wrap text-sm text-slate-800">{order.issue_reported}</p>
                  </SectionCard>

                  <TextSection
                    orderId={order.id}
                    field="diagnosis"
                    icon={Stethoscope}
                    title="Diagnóstico"
                    addTitle="Agregar diagnóstico"
                    placeholder="Ej: Falla en la fuente de poder..."
                    value={order.diagnosis}
                    images={imagesOf(order.diagnosis_images)}
                    canEdit={canEditOrder}
                  />

                  <TextSection
                    orderId={order.id}
                    field="follow_up"
                    icon={RefreshCw}
                    title="Seguimiento"
                    addTitle="Agregar seguimiento"
                    placeholder="Ej: Se ordenó pieza, llegará en 2 días..."
                    value={order.follow_up}
                    images={imagesOf(order.follow_up_images)}
                    canEdit={canEditOrder}
                  />

                  <TextSection
                    orderId={order.id}
                    field="solution"
                    icon={CheckCircle2}
                    title="Solución"
                    addTitle="Agregar solución"
                    placeholder="Ej: Se reemplazó la fuente y se probó el equipo..."
                    value={order.solution}
                    images={imagesOf(order.solution_images)}
                    canEdit={canEditOrder}
                  />
                </>
              )}

              {(repairs.length > 0 || canEditOrder) && (
                <RepairsSection
                  orderId={order.id}
                  repairs={repairs}
                  total={fin.repairs}
                  canManage={canEditOrder}
                />
              )}
            </TabsContent>

            <TabsContent value="payments" className="space-y-6">
              {payments.length === 0 && deliveries.length === 0 && (
                <EmptyHint>Todavía no hay pagos ni entregas. Se registran al terminar la orden.</EmptyHint>
              )}

              {payments.length > 0 && (
                <SectionCard icon={Wallet} title={`Pagos (${payments.length})`}>
                  <ul className="divide-y">
                    {payments.map((p) => (
                      <li
                        key={p.id}
                        className="flex items-center justify-between gap-4 py-3 text-sm first:pt-0 last:pb-0"
                      >
                        <div>
                          <p className="font-medium text-slate-800">{p.payment_method ?? "Pago"}</p>
                          <p className="text-xs text-slate-500">
                            {dateTime(p.created_at)}
                            {p.received_by ? ` · ${p.received_by}` : ""}
                          </p>
                        </div>
                        <span className="font-semibold text-emerald-600">
                          {money(toNumber(p.amount))}
                        </span>
                      </li>
                    ))}
                  </ul>
                </SectionCard>
              )}

              {deliveries.length > 0 && (
                <SectionCard icon={PackageCheck} title="Entrega">
                  <ul className="divide-y">
                    {deliveries.map((d) => (
                      <li key={d.id} className="py-3 text-sm first:pt-0 last:pb-0">
                        <p className="font-medium text-slate-800">Recibió: {d.received_by ?? "—"}</p>
                        <p className="text-xs text-slate-500">
                          {d.delivered_at ? dateTime(d.delivered_at) : ""}
                          {d.notes ? ` · ${d.notes}` : ""}
                        </p>
                      </li>
                    ))}
                  </ul>
                </SectionCard>
              )}
            </TabsContent>

            <TabsContent value="history">
              <div className="grid items-start gap-6 md:grid-cols-2">
                {/* Izquierda: notas y formulario */}
                <div className="min-w-0 space-y-6">
                  <SectionCard icon={MessageSquare} title={`Notas (${notes.length})`}>
                    {notes.length === 0 ? (
                      <p className="text-sm italic text-slate-500">Sin notas</p>
                    ) : (
                      <ul className="max-h-[32rem] space-y-3 overflow-y-auto pr-1">
                        {notes.map((n) => {
                          const internal = !!Number(n.is_internal)
                          const images = noteImages((n as unknown as { images?: unknown }).images)
                          return (
                            <li
                              key={n.id}
                              className={cn(
                                "rounded-xl border p-3 text-sm",
                                internal ? "border-amber-200 bg-amber-50" : "bg-slate-50"
                              )}
                            >
                              <div className="flex items-center gap-2">
                                <span
                                  className={cn(
                                    "flex size-6 shrink-0 items-center justify-center rounded-full text-[10px] font-bold text-white",
                                    internal ? "bg-amber-500" : "bg-brand-700"
                                  )}
                                >
                                  {(n.created_by ?? "?").charAt(0).toUpperCase()}
                                </span>
                                <span className="truncate text-xs font-semibold text-slate-700">
                                  {n.created_by ?? "Sistema"}
                                </span>
                                {internal && (
                                  <span className="rounded-full bg-amber-100 px-2 py-0.5 text-[10px] font-semibold text-amber-700">
                                    Interna
                                  </span>
                                )}
                              </div>
                              <p className="mt-1 text-[11px] text-slate-500">
                                {dateTime(n.created_at)}
                              </p>
                              <p className="mt-2 whitespace-pre-wrap text-slate-700">{n.note}</p>
                              <NoteImages
                                images={images}
                                author={n.created_by ?? "Sistema"}
                                date={dateTime(n.created_at)}
                                note={n.note}
                                internal={internal}
                              />
                            </li>
                          )
                        })}
                      </ul>
                    )}
                  </SectionCard>

                  {!closed && <NoteForm orderId={order.id} canInternal={canEdit} />}
                </div>

                {/* Derecha: resumen financiero e historial de estados */}
                <div className="min-w-0 space-y-6">
                  {showProfit && (
                    <SectionCard icon={TrendingUp} title="Resumen financiero">
                      <dl className="space-y-3">
                        <Row
                          label="Total pagado"
                          value={money(fin.paid)}
                          className="text-emerald-600"
                        />
                        <Row
                          label="Costo reparación"
                          value={money(fin.repairs)}
                          className="text-red-500"
                        />
                        <div className="border-t pt-3">
                          <Row
                            label="Ganancia neta"
                            value={money(fin.profit)}
                            className="font-bold text-brand-700"
                          />
                        </div>
                      </dl>
                      <p className="mt-3 text-right text-xs text-slate-500">
                        Margen: {fin.margin}%
                      </p>
                    </SectionCard>
                  )}

                  <SectionCard icon={History} title="Historial de estados">
                    {history.length === 0 ? (
                      <p className="text-sm italic text-slate-500">Sin historial</p>
                    ) : (
                      <ul className="relative space-y-5 before:absolute before:left-4 before:top-2 before:bottom-2 before:w-px before:bg-slate-200">
                        {history.map((h) => (
                          <li key={h.id} className="relative flex items-start gap-3">
                            <span
                              className="relative z-10 mt-0.5 flex size-8 shrink-0 items-center justify-center rounded-full ring-4 ring-white"
                              style={tint(h.status?.color).soft}
                            >
                              <span className="size-2 rounded-full bg-current" />
                            </span>
                            <div className="min-w-0 flex-1">
                              <div className="flex flex-wrap items-baseline justify-between gap-x-3">
                                <p className="text-sm font-semibold text-slate-800">
                                  {h.status?.name ?? "Estado"}
                                </p>
                                <span className="whitespace-nowrap text-xs text-slate-500">
                                  {dateTime(h.created_at)}
                                </span>
                              </div>
                              <p className="text-xs text-slate-500">
                                {h.changed_by ?? "Sistema"}
                                {h.notes ? ` — ${h.notes}` : ""}
                              </p>
                            </div>
                          </li>
                        ))}
                      </ul>
                    )}
                  </SectionCard>
                </div>
              </div>
            </TabsContent>
          </Tabs>
        </div>
      </div>

      {editOpen && canEditOrder && (
        <EditOrderDialog order={order as EditableOrder} onClose={() => setEditOpen(false)} />
      )}
    </div>
  )
}