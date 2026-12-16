/** Minúsculas y sin acentos, para búsquedas locales. */
export function normalize(value: string): string {
  return value
    .normalize("NFD")
    .replace(/[\u0300-\u036f]/g, "")
    .toLowerCase();
}

const AVATAR_COLORS = [
  "bg-brand-700",
  "bg-sky-700",
  "bg-teal-600",
  "bg-indigo-600",
  "bg-cyan-700",
  "bg-violet-600",
];

export function avatarColor(id: number): string {
  return AVATAR_COLORS[id % AVATAR_COLORS.length];
}

/** Traduce los mensajes de validación de Laravel que llegan en inglés. */
export function translateBrandError(message: string): string {
  if (/name has already been taken/i.test(message)) {
    return "Esa marca ya existe para ese tipo de dispositivo.";
  }
  if (/name field is required/i.test(message)) {
    return "El nombre es obligatorio.";
  }
  if (/device type id field is required/i.test(message)) {
    return "Selecciona un tipo de dispositivo.";
  }
  return message;
}