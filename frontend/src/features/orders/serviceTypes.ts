export const SERVICE_TYPES = [
  { id: 1, name: "Reparación" },
  { id: 2, name: "Instalación" },
  { id: 3, name: "Mantenimiento" },
  { id: 4, name: "Configuración" },
] as const

export type ServiceType = (typeof SERVICE_TYPES)[number]

const PREFIX = "Tipo de servicio:"

/** Arma el texto que se guarda en technical_notes (primera línea = tipo). */
export function buildTechnicalNotes(typeId: number, notes: string): string {
  const type = SERVICE_TYPES.find((t) => t.id === typeId) ?? SERVICE_TYPES[0]
  const clean = notes.trim()
  return clean ? `${PREFIX} ${type.name}\n\n${clean}` : `${PREFIX} ${type.name}`
}

/** Separa el tipo de servicio de las notas técnicas reales. */
export function parseServiceType(raw: string | null | undefined): {
  type: ServiceType | null
  notes: string
} {
  const text = raw ?? ""
  const match = text.match(/^Tipo de servicio:\s*(.+?)\s*(?:\r?\n|$)/)
  if (!match) return { type: null, notes: text.trim() }

  const type =
    SERVICE_TYPES.find((t) => t.name.toLowerCase() === match[1].toLowerCase()) ?? null
  if (!type) return { type: null, notes: text.trim() }

  return { type, notes: text.slice(match[0].length).trim() }
}