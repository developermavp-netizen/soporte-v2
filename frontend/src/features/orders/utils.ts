import type { Order } from "./types"

export const customerName = (o: Order) =>
  [o.customer?.first_name, o.customer?.last_name].filter(Boolean).join(" ") ||
  "Sin cliente"

export const deviceName = (o: Order) =>
  [o.device?.brand?.name, o.device?.model].filter(Boolean).join(" ") ||
  "Sin equipo"

// Sin acentos ni mayúsculas, para que "camara" encuentre "Cámara"
const norm = (s: string) =>
  s.normalize("NFD").replace(/\p{Diacritic}/gu, "").toLowerCase()

export function matchesSearch(o: Order, query: string) {
  const tokens = norm(query).split(/\s+/).filter(Boolean)
  if (tokens.length === 0) return true

  const haystack = norm(
    [
      `#${o.id}`,
      o.folio,
      customerName(o),
      o.customer?.phone,
      deviceName(o),
      o.device?.device_type?.name,
      o.issue_reported,
    ]
      .filter(Boolean)
      .join(" ")
  )
  return tokens.every((t) => haystack.includes(t))
}

export const toNumber = (v: unknown) => {
  const n = Number(v)
  return Number.isFinite(n) ? n : 0
}

// Misma cuenta que hace el backend en el resumen del ticket
export function financials(o: Order) {
  const paid = (o.payments ?? []).reduce((s, p) => s + toNumber(p.amount), 0)
  const repairs = (o.repairs ?? []).reduce((s, r) => s + toNumber(r.cost), 0)
  const profit = paid - repairs
  return {
    paid,
    repairs,
    profit,
    margin: paid > 0 ? Math.round((profit / paid) * 100) : 0,
  }
}

// El backend puede devolver las imágenes como arreglo o como texto JSON
export function imagesOf(value: unknown): string[] {
  let list = value
  if (typeof list === "string") {
    try {
      list = JSON.parse(list)
    } catch {
      return []
    }
  }
  if (!Array.isArray(list)) return []
  return list
    .map((i) => (typeof i === "string" ? i : (i as { url?: string } | null)?.url))
    .filter((u): u is string => !!u)
}