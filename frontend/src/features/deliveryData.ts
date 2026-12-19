import { parseServiceType } from "../features/orders/serviceTypes"
import { WARRANTY_DAYS, type NoWarrantyReason } from "./deliveryTerms"

export type { NoWarrantyReason }

/** Forma mínima de la orden que necesita el comprobante de entrega. */
export interface DeliverySource {
  id: number
  folio: string
  created_at: string
  issue_reported: string
  technical_notes?: string | null
  diagnosis?: string | null
  solution?: string | null
  customer?: { first_name: string; last_name: string; phone?: string | null } | null
  device?: {
    model?: string | null
    serial_number?: string | null
    accessories?: string | null
    device_type?: { name: string } | null
    brand?: { name: string } | null
  } | null
  repairs?: {
    description: string
    cost: number | string
    quantity?: number | string | null
  }[]
  payments?: {
    amount: number | string
    payment_method?: string | null
  }[]
  deliveries?: {
    received_by?: string | null
    relationship?: string | null
    identification?: string | null
    notes?: string | null
    delivered_at?: string | null
  }[]
}

export interface DeliveryTicketData {
  folio: string
  internalId: number
  receivedAt: string
  customerName: string
  customerPhone?: string | null
  device: {
    type?: string | null
    brand?: string | null
    model?: string | null
    serialNumber?: string | null
    accessories?: string | null
  }
  serviceType?: string | null
  diagnosis?: string | null
  solution?: string | null
  components: { description: string; cost: number }[]
  totalPaid: number
  paymentMethods: string
  /** Entrega sin reparar: no se cobró nada. */
  noCharge: boolean
  delivery: {
    receivedBy?: string | null
    relationship?: string | null
    identification?: string | null
    notes?: string | null
    deliveredAt?: string | null
  }
  warrantyUntil: Date | null
  /** null = con garantía. */
  noWarrantyReason: NoWarrantyReason | null
  /** Texto libre cuando el motivo es "otro". */
  noWarrantyNote: string | null
}

const num = (v: unknown) => Number(v) || 0

export const fmtDateTime = (d: string | Date) =>
  new Intl.DateTimeFormat("es-MX", {
    day: "2-digit",
    month: "2-digit",
    year: "numeric",
    hour: "2-digit",
    minute: "2-digit",
    hour12: true,
  })
    .format(d instanceof Date ? d : new Date(d))
    .replace(/\u202f/g, " ")

export const fmtDay = (d: Date) =>
  new Intl.DateTimeFormat("es-MX", { day: "2-digit", month: "2-digit", year: "numeric" }).format(d)

export function buildDeliveryData(order: DeliverySource): DeliveryTicketData {
  const d = order.device
  const delivery = order.deliveries?.[0]
  const payments = order.payments ?? []
  const totalPaid = payments.reduce((sum, p) => sum + num(p.amount), 0)
  const parsed = parseServiceType(order.technical_notes)

  // Sin cobro: total en $0 o pago registrado como "Sin cobro" (botón "Entregar sin reparar")
  const noCharge =
    !!delivery &&
    (totalPaid === 0 ||
      payments.some((p) => (p.payment_method ?? "").trim().toLowerCase() === "sin cobro"))

  const fromOrder: NoWarrantyReason | null =
    parsed.warranty.mode === "risk"
      ? "accepted_risk"
      : parsed.warranty.mode === "electrical"
        ? "electrical"
        : parsed.warranty.mode === "other"
          ? "other"
          : null

  const noWarrantyReason: NoWarrantyReason | null = noCharge ? "no_charge" : fromOrder

  let warrantyUntil: Date | null = null
  if (delivery?.delivered_at && !noWarrantyReason) {
    warrantyUntil = new Date(delivery.delivered_at)
    warrantyUntil.setDate(warrantyUntil.getDate() + WARRANTY_DAYS)
  }

  return {
    folio: order.folio,
    internalId: order.id,
    receivedAt: order.created_at,
    customerName:
      `${order.customer?.first_name ?? ""} ${order.customer?.last_name ?? ""}`.trim() || "—",
    customerPhone: order.customer?.phone,
    device: {
      type: d?.device_type?.name,
      brand: d?.brand?.name,
      model: d?.model,
      serialNumber: d?.serial_number,
      accessories: d?.accessories,
    },
    serviceType: parsed.type?.name ?? null,
    diagnosis: order.diagnosis,
    solution: order.solution,
    components: (order.repairs ?? []).map((r) => {
      const qty = num(r.quantity ?? 1)
      return {
        description: qty > 1 ? `${r.description} (x${qty})` : r.description,
        cost: num(r.cost),
      }
    }),
    totalPaid,
    paymentMethods: [...new Set(payments.map((p) => p.payment_method).filter(Boolean))].join(", "),
    noCharge,
    delivery: {
      receivedBy: delivery?.received_by,
      relationship: delivery?.relationship,
      identification: delivery?.identification,
      notes: delivery?.notes,
      deliveredAt: delivery?.delivered_at,
    },
    warrantyUntil,
    noWarrantyReason,
    noWarrantyNote: parsed.warranty.mode === "other" ? parsed.warranty.other : null,
  }
}