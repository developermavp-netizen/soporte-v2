/** Minúsculas y sin acentos, para búsquedas locales. */
export function normalize(value: string): string {
  return value
    .normalize("NFD")
    .replace(/[\u0300-\u036f]/g, "")
    .toLowerCase();
}

/** Roles que el sistema usa por nombre; el backend no deja eliminarlos. */
export const DEFAULT_ROLES = ["ADMIN", "TECNICO", "VENTAS"];

export function isDefaultRole(name: string): boolean {
  return DEFAULT_ROLES.includes(name.toUpperCase());
}

interface RoleStyle {
  badge: string;
  dot: string;
  avatar: string;
}

const ROLE_STYLES: Record<string, RoleStyle> = {
  ADMIN: {
    badge: "border-blue-200 bg-blue-50 text-blue-700",
    dot: "bg-blue-500",
    avatar: "bg-sky-700",
  },
  TECNICO: {
    badge: "border-emerald-200 bg-emerald-50 text-emerald-700",
    dot: "bg-emerald-500",
    avatar: "bg-indigo-600",
  },
  VENTAS: {
    badge: "border-amber-200 bg-amber-50 text-amber-700",
    dot: "bg-amber-500",
    avatar: "bg-cyan-700",
  },
};

const FALLBACK_STYLE: RoleStyle = {
  badge: "border-slate-200 bg-slate-50 text-slate-600",
  dot: "bg-slate-400",
  avatar: "bg-slate-600",
};

export function roleStyle(name: string): RoleStyle {
  return ROLE_STYLES[name.toUpperCase()] ?? FALLBACK_STYLE;
}

/** Traduce los mensajes de validación de Laravel que llegan en inglés. */
export function translateRoleError(message: string): string {
  if (/name has already been taken/i.test(message)) {
    return "Ya existe un rol con ese nombre.";
  }
  if (/name field is required/i.test(message)) {
    return "El nombre del rol es obligatorio.";
  }
  return message;
}