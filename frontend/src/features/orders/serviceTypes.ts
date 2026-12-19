export const SERVICE_TYPES = [
  { id: 1, name: "Reparación" },
  { id: 2, name: "Instalación" },
  { id: 3, name: "Mantenimiento" },
  { id: 4, name: "Configuración" },
] as const

export type ServiceType = (typeof SERVICE_TYPES)[number]

export type WarrantyMode = "full" | "risk" | "electrical" | "other"

export interface WarrantyInfo {
  mode: WarrantyMode
  other: string
}

export const FULL_WARRANTY: WarrantyInfo = { mode: "full", other: "" }

export const WARRANTY_OPTIONS: { mode: WarrantyMode; label: string }[] = [
  { mode: "full", label: "Con garantía" },
  { mode: "risk", label: "Sin garantía: riesgo aceptado por el cliente" },
  { mode: "electrical", label: "Sin garantía: reparación eléctrica o de fuente" },
  { mode: "other", label: "Sin garantía: otro motivo" },
]

const PREFIX = "Tipo de servicio:"
const NO_WARRANTY = "Garantía: Sin garantía"

function warrantyLine(w: WarrantyInfo): string | null {
  switch (w.mode) {
    case "risk":
      return `${NO_WARRANTY} | Riesgo`
    case "electrical":
      return `${NO_WARRANTY} | Eléctrico`
    case "other": {
      const text = w.other.replace(/\s+/g, " ").trim()
      return `${NO_WARRANTY} | Otro: ${text || "motivo no especificado"}`
    }
    default:
      return null
  }
}

/**
 * Arma el texto de technical_notes:
 * línea 1 = tipo, línea 2 opcional = garantía, después las notas.
 * Acepta un booleano por compatibilidad (true = riesgo aceptado).
 */
export function buildTechnicalNotes(
  typeId: number,
  notes: string,
  warranty: WarrantyInfo | boolean = FULL_WARRANTY,
): string {
  const type = SERVICE_TYPES.find((t) => t.id === typeId) ?? SERVICE_TYPES[0]
  const w: WarrantyInfo =
    typeof warranty === "boolean" ? { mode: warranty ? "risk" : "full", other: "" } : warranty
  const line = warrantyLine(w)
  const head = line ? `${PREFIX} ${type.name}\n${line}` : `${PREFIX} ${type.name}`
  const clean = notes.trim()
  return clean ? `${head}\n\n${clean}` : head
}

/** Separa tipo de servicio y garantía de las notas técnicas reales. */
export function parseServiceType(raw: string | null | undefined): {
  type: ServiceType | null
  notes: string
  noWarranty: boolean
  warranty: WarrantyInfo
} {
  const text = raw ?? ""
  const match = text.match(/^Tipo de servicio:\s*(.+?)\s*(?:\r?\n|$)/)
  if (!match) return { type: null, notes: text.trim(), noWarranty: false, warranty: FULL_WARRANTY }

  const type = SERVICE_TYPES.find((t) => t.name.toLowerCase() === match[1].toLowerCase()) ?? null
  if (!type) return { type: null, notes: text.trim(), noWarranty: false, warranty: FULL_WARRANTY }

  let rest = text.slice(match[0].length)
  let warranty: WarrantyInfo = FULL_WARRANTY

  const w = rest.match(
    /^[ \t]*Garantía:[ \t]*Sin garantía[ \t]*(?:\|[ \t]*([^\r\n]*?))?[ \t]*(?:\r?\n|$)/i,
  )
  if (w) {
    rest = rest.slice(w[0].length)
    const tag = (w[1] ?? "").trim()
    const low = tag.toLowerCase()
    if (low.startsWith("eléctrico") || low.startsWith("electrico")) {
      warranty = { mode: "electrical", other: "" }
    } else if (low.startsWith("otro")) {
      warranty = { mode: "other", other: tag.replace(/^otro:?\s*/i, "").trim() }
    } else {
      warranty = { mode: "risk", other: "" } // incluye las marcadas con la versión anterior
    }
  }

  return { type, notes: rest.trim(), noWarranty: warranty.mode !== "full", warranty }
}