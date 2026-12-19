import type { WarrantyInfo } from "./orders/serviceTypes"

export const WARRANTY_DAYS = 20

/** Por qué una entrega no lleva garantía. */
export type NoWarrantyReason = "accepted_risk" | "electrical" | "other" | "no_charge"

export const DELIVERY_TERMS: string[] = [
  "El cliente declara haber revisado y recibido el equipo en las condiciones acordadas y con el servicio concluido.",
  "El cliente confirma haber liquidado el monto total del servicio indicado en este documento.",
  `La garantía cubre únicamente el servicio realizado por un período de ${WARRANTY_DAYS} días naturales a partir de esta fecha.`,
  "Fallas derivadas de mal uso, golpes, humedad o causas externas no están cubiertas por la garantía.",
  "Una vez firmado este documento, Delux no se hace responsable por reclamaciones posteriores sobre el servicio realizado o el estado del equipo.",
]

const FINAL_TERM = DELIVERY_TERMS[4]

/** Textos de "sin garantía" para los comprobantes de entrega. */
export function describeNoWarranty(reason: NoWarrantyReason, note?: string | null) {
  const text = (note ?? "").trim()
  switch (reason) {
    case "accepted_risk":
      return {
        title: "SIN GARANTÍA",
        reason: "riesgo aceptado por el cliente",
        detail:
          "El cliente fue informado de los riesgos del servicio y lo aceptó bajo su responsabilidad.",
      }
    case "electrical":
      return {
        title: "SIN GARANTÍA",
        reason: "servicio eléctrico o de fuente",
        detail:
          "Por la naturaleza del servicio (componentes eléctricos o fuente de poder), no cuenta con garantía.",
      }
    case "other":
      return {
        title: "SIN GARANTÍA",
        reason: text || "motivo indicado en la orden",
        detail: `Este servicio no cuenta con garantía. Motivo: ${text || "indicado en la orden"}.`,
      }
    default:
      return {
        title: "NO APLICA GARANTÍA",
        reason: "sin reparación y sin cobro",
        detail: "El equipo se entrega sin reparar y sin cobro, por lo que no aplica garantía.",
      }
  }
}

/** Aviso que se imprime en la recepción (el cliente lo firma). Null = con garantía. */
export function warrantyNotice(w: WarrantyInfo): string | null {
  switch (w.mode) {
    case "risk":
      return "El cliente fue informado de los riesgos de este servicio y lo acepta bajo su propio conocimiento y responsabilidad. Una vez entregado el equipo, el servicio no cuenta con garantía."
    case "electrical":
      return "Por la naturaleza de este servicio (componentes eléctricos o fuente de poder), no cuenta con garantía. El cliente fue informado y lo acepta."
    case "other":
      return `Este servicio no cuenta con garantía. Motivo: ${w.other.trim() || "indicado en la orden"}. El cliente fue informado y lo acepta.`
    default:
      return null
  }
}

/** Términos de entrega según si lleva garantía o no. */
export function getDeliveryTerms(reason: NoWarrantyReason | null, note?: string | null): string[] {
  if (reason === "no_charge") {
    return [
      "El cliente declara haber recibido el equipo en las condiciones en que se encuentra, sin que el servicio haya podido concluirse.",
      "Esta entrega no generó ningún cobro al cliente.",
      "Al no haberse concluido la reparación y no existir cobro, esta entrega no cuenta con garantía.",
      FINAL_TERM,
    ]
  }
  if (reason) {
    const d = describeNoWarranty(reason, note)
    const clause =
      reason === "accepted_risk"
        ? "Este servicio se realizó bajo riesgo, informado y aceptado por el cliente. Por ello, no cuenta con garantía."
        : `${d.detail} Esto fue informado al cliente.`
    return [DELIVERY_TERMS[0], DELIVERY_TERMS[1], clause, FINAL_TERM]
  }
  return DELIVERY_TERMS
}