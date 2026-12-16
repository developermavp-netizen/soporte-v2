// El tipo Customer ya existe en órdenes: se reutiliza para no duplicarlo
export type { Customer } from "@/features/orders/types"

export interface CustomerPayload {
  first_name: string
  last_name: string
  phone: string
  email: string | null
  address: string | null
}