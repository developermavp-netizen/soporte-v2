import { getErrorMessage } from "@/lib/errors"
import type { Customer } from "./types"

type NameParts = Pick<Customer, "first_name" | "last_name">

export const fullName = (c: NameParts) =>
  [c.first_name, c.last_name].filter(Boolean).join(" ")

export const initials = (c: NameParts) =>
  `${c.first_name?.charAt(0) ?? ""}${c.last_name?.charAt(0) ?? ""}`.toUpperCase() || "?"

// "2331165224" -> "233 116 5224"; si no tiene 10 dígitos se deja tal cual
export function formatPhone(phone?: string | null) {
  if (!phone) return ""
  const d = phone.replace(/\D/g, "")
  return d.length === 10 ? `${d.slice(0, 3)} ${d.slice(3, 6)} ${d.slice(6)}` : phone
}

// Sin acentos ni mayúsculas, para que "munoz" encuentre "Muñoz"
const norm = (s: string) =>
  s.normalize("NFD").replace(/\p{Diacritic}/gu, "").toLowerCase()

export function matchesCustomer(c: Customer, query: string) {
  const tokens = norm(query).split(/\s+/).filter(Boolean)
  if (tokens.length === 0) return true
  const haystack = norm(
    [`#${c.id}`, fullName(c), c.phone, c.alternative_phone, c.email, c.address]
      .filter(Boolean)
      .join(" ")
  )
  return tokens.every((t) => haystack.includes(t))
}

const AVATAR_COLORS = [
  "bg-blue-800",
  "bg-blue-600",
  "bg-teal-600",
  "bg-indigo-600",
  "bg-sky-700",
  "bg-cyan-700",
]
export const avatarColor = (id: number) => AVATAR_COLORS[id % AVATAR_COLORS.length]

// Los errores de validación llegan en inglés y con código 500: se traducen los comunes
export function customerError(e: unknown) {
  const msg = getErrorMessage(e)
  if (/email has already been taken/i.test(msg)) return "Ya existe un cliente con ese correo"
  if (/email field must be a valid|valid email/i.test(msg)) return "El correo no es válido"
  if (/duplicate|ya existe/i.test(msg)) return "El cliente ya existe (correo duplicado)"
  return msg
}