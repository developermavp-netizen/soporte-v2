import type { CSSProperties } from "react";
import type { QueryClient } from "@tanstack/react-query";

/** Minúsculas y sin acentos, para búsquedas locales. */
export function normalize(value: string): string {
  return value
    .normalize("NFD")
    .replace(/[\u0300-\u036f]/g, "")
    .toLowerCase();
}

export const COLOR_SUGGESTIONS = [
  "#3b82f6",
  "#f59e0b",
  "#10b981",
  "#ef4444",
  "#8b5cf6",
  "#06b6d4",
  "#f97316",
  "#64748b",
];

export const DEFAULT_COLOR = "#3b82f6";
const FALLBACK_COLOR = "#64748b";

/** El sistema usa estos códigos en sus reglas (crear orden, cobrar y entregar). */
export const PROTECTED_CODES = ["ABIERTO", "TERMINADO"];

export function isProtectedCode(code: string): boolean {
  return PROTECTED_CODES.includes(code.toUpperCase());
}

const HEX = /^#[0-9a-fA-F]{6}$/;

export function isHexColor(value: string): boolean {
  return HEX.test(value);
}

/** Acepta "3b82f6" o "#3b82f6" y devuelve "#3b82f6". */
export function normalizeHex(value: string): string {
  const trimmed = value.trim();
  return trimmed.startsWith("#") ? trimmed : `#${trimmed}`;
}

export function safeColor(color: string | null | undefined): string {
  return color && isHexColor(color) ? color : FALLBACK_COLOR;
}

/** Estilo de la insignia a partir del color del estado. */
export function badgeStyle(color: string | null | undefined): CSSProperties {
  const c = safeColor(color);
  return { color: c, backgroundColor: `${c}1a`, borderColor: `${c}55` };
}

/** "EN_PROCESO" → "EN PROCESO" */
export function codeLabel(code: string): string {
  return code.replace(/_/g, " ");
}

/** Refresca todo lo que muestra nombre o color de un estado. */
export function invalidateStatusQueries(queryClient: QueryClient): void {
  for (const key of ["statuses", "orders", "order", "dashboard"]) {
    queryClient.invalidateQueries({ queryKey: [key] });
  }
}

/** Traduce los mensajes de validación de Laravel que llegan en inglés. */
export function translateStatusError(message: string): string {
  if (/code has already been taken/i.test(message)) {
    return "Ya existe un estado con ese código.";
  }
  if (/code field is required/i.test(message)) {
    return "El código es obligatorio.";
  }
  if (/name field is required/i.test(message)) {
    return "El nombre es obligatorio.";
  }
  if (/sort order/i.test(message) && /integer/i.test(message)) {
    return "El orden debe ser un número entero.";
  }
  return message;
}