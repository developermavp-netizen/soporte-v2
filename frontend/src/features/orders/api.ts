import { api } from "@/lib/api"
import type { Order, OrdersResponse, Status } from "./types"

// El backend no tiene buscador general: se cargan todas y se filtra en pantalla
export const fetchOrders = (limit = 1000) =>
  api.get<OrdersResponse>("/orders", { params: { limit } }).then((r) => r.data)

export const fetchOrder = (id: string | number) =>
  api.get<Order>(`/orders/${id}`).then((r) => r.data)

function toList<T>(d: unknown): T[] {
  if (Array.isArray(d)) return d as T[]
  const obj = d as { data?: unknown; statuses?: unknown } | null
  if (Array.isArray(obj?.data)) return obj.data as T[]
  if (Array.isArray(obj?.statuses)) return obj.statuses as T[]
  return []
}

export const fetchStatuses = () =>
  api.get("/statuses").then((r) => toList<Status>(r.data))

export type TextSectionKey = "diagnosis" | "follow_up" | "solution"

const paths = {
  diagnosis: "diagnosis",
  follow_up: "follow-up",
  solution: "solution",
} as const

export const saveTextSection = (id: number | string, key: TextSectionKey, value: string) =>
  api.post(`/orders/${id}/${paths[key]}`, { [key]: value }).then((r) => r.data)

export interface ChangeStatusPayload {
  status_code: string
  notes?: string
  service_cost?: number
  payment_method?: string
  received_by?: string
  delivery_notes?: string
}

export const changeStatus = (id: number | string, payload: ChangeStatusPayload) =>
  api.put(`/orders/${id}/status`, payload).then((r) => r.data)