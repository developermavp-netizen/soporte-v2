/** Minúsculas y sin acentos, para búsquedas locales. */
export function normalize(value: string): string {
  return value
    .normalize("NFD")
    .replace(/[\u0300-\u036f]/g, "")
    .toLowerCase();
}

/** Traduce los mensajes de validación de Laravel que llegan en inglés. */
export function translateDeviceTypeError(message: string): string {
  if (/name has already been taken/i.test(message)) {
    return "Ya existe un tipo de dispositivo con ese nombre.";
  }
  if (/name field is required/i.test(message)) {
    return "El nombre es obligatorio.";
  }
  return message;
}