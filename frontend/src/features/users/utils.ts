/** Minúsculas y sin acentos, para búsquedas locales. */
export function normalize(value: string): string {
  return value
    .normalize("NFD")
    .replace(/[\u0300-\u036f]/g, "")
    .toLowerCase();
}

/** "Juan Pérez" → "juan_perez" (primer y último nombre, válido para alpha_dash). */
export function suggestUsername(name: string): string {
  const words = normalize(name)
    .trim()
    .split(/\s+/)
    .filter(Boolean);
  if (words.length === 0) return "";
  const base = words.length === 1 ? words[0] : `${words[0]}_${words[words.length - 1]}`;
  return base.replace(/[^a-z0-9_-]/g, "");
}

const ROLE_LABELS: Record<string, string> = {
  ADMIN: "Admin",
  TECNICO: "Técnico",
  VENTAS: "Ventas",
};

export function roleLabel(name?: string | null): string {
  if (!name) return "Sin rol";
  return ROLE_LABELS[name] ?? name.charAt(0).toUpperCase() + name.slice(1).toLowerCase();
}

export function formatRegistered(iso: string): string {
  return new Date(iso)
    .toLocaleDateString("es-MX", { day: "2-digit", month: "short", year: "numeric" })
    .replace(/\./g, "");
}

const AVATAR_COLORS = [
  "bg-teal-600",
  "bg-indigo-600",
  "bg-sky-700",
  "bg-violet-600",
  "bg-emerald-600",
  "bg-rose-600",
];

export function avatarColor(id: number): string {
  return AVATAR_COLORS[id % AVATAR_COLORS.length];
}

export function initialOf(name: string): string {
  return name.trim().charAt(0).toUpperCase() || "?";
}

/** Traduce los mensajes de validación más comunes de Laravel (llegan en inglés). */
export function translateUserError(message: string): string {
  if (/username has already been taken/i.test(message)) {
    return "Ese nombre de usuario ya está en uso.";
  }
  if (/email has already been taken/i.test(message)) {
    return "Ese correo ya está registrado.";
  }
  if (/password/i.test(message) && /at least 8/i.test(message)) {
    return "La contraseña debe tener al menos 8 caracteres.";
  }
  return message;
}