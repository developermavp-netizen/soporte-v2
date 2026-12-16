import axios from "axios"

export function getErrorMessage(err: unknown): string {
  if (axios.isAxiosError(err)) {
    if (!err.response) return "No se pudo conectar con el servidor"
    return err.response.data?.error ?? err.response.data?.message ?? "Ocurrió un error inesperado"
  }
  return "Ocurrió un error inesperado"
}