import { api } from "@/lib/api"
export interface Customer {
  id: number
  first_name: string
  last_name: string
  phone: string
  alternative_phone?: string | null
  email?: string | null
  address?: string | null
  notes?: string | null
}

export interface DeviceTypeOption {
  id: number
  name: string
  requires_password?: boolean | number | string | null
}

export interface BrandOption {
  id: number
  name: string
  device_type_id: number
}

export interface SavedDevice {
  id: number
}

export interface DevicePayload {
  device_type_id: number
  brand_id: number
  model: string
  serial_number: string | null
  password: string | null
  accessories: string | null
  physical_condition: string | null
  notes: string | null
}

export interface NewCustomerPayload {
  first_name: string
  last_name: string
  phone: string
  email: string | null
  address: string | null
}

export interface NewOrderPayload {
  customer_id: number
  device_id: number
  issue_reported: string
  technical_notes: string
  estimated_cost?: number
}

export function requiresPassword(type?: DeviceTypeOption | null): boolean {
  if (!type) return false
  const v = type.requires_password
  return v === true || v === 1 || v === "1"
}

export async function searchCustomers(q: string): Promise<Customer[]> {
  const { data } = await api.get<Customer[]>("/customers", { params: { q } })
  return data
}

export async function createCustomer(payload: NewCustomerPayload): Promise<Customer> {
  const { data } = await api.post<Customer>("/customers", payload)
  return data
}

export async function fetchDeviceTypes(): Promise<DeviceTypeOption[]> {
  const { data } = await api.get<DeviceTypeOption[]>("/device-types")
  return data
}

export async function fetchBrands(deviceTypeId: number): Promise<BrandOption[]> {
  const { data } = await api.get<BrandOption[]>("/brands", {
    params: { device_type_id: deviceTypeId },
  })
  return data
}

/** Crea el equipo, o lo actualiza si ya se creó antes (evita duplicados al reintentar). */
export async function saveDevice(
  id: number | null,
  payload: DevicePayload,
): Promise<SavedDevice> {
  const res = id
    ? await api.put<SavedDevice>(`/devices/${id}`, payload)
    : await api.post<SavedDevice>("/devices", payload)
  return res.data
}

/** Devuelve el id de la orden creada, o null si la respuesta no lo trae. */
export async function createOrder(payload: NewOrderPayload): Promise<number | null> {
  const { data } = await api.post("/orders", payload)
  const id = data?.id ?? data?.order?.id ?? data?.data?.id
  return typeof id === "number" ? id : id ? Number(id) : null
}