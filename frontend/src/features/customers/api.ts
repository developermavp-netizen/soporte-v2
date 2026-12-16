import { api } from "@/lib/api"
import type { Customer, CustomerPayload } from "./types"

// El backend devuelve el arreglo completo (sin paginación), más recientes primero
export const fetchCustomers = () => api.get<Customer[]>("/customers").then((r) => r.data)

export const fetchCustomer = (id: string | number) =>
  api.get<Customer>(`/customers/${id}`).then((r) => r.data)

export const createCustomer = (payload: CustomerPayload) =>
  api.post<Customer>("/customers", payload).then((r) => r.data)

export const updateCustomer = (id: number | string, payload: CustomerPayload) =>
  api.put<Customer>(`/customers/${id}`, payload).then((r) => r.data)

export const deleteCustomer = (id: number | string) =>
  api.delete<{ message: string }>(`/customers/${id}`).then((r) => r.data)