import { api } from "@/lib/api"

export const MAX_NOTE_IMAGES = 1

export interface CustomerUpdate {
  first_name: string
  last_name: string
  phone: string
  email: string | null
  address: string | null
}

export interface DeviceUpdate {
  device_type_id: number
  brand_id: number
  model: string
  serial_number: string | null
  password: string | null
  accessories: string | null
  physical_condition: string | null
  notes: string | null
}

export interface OrderUpdate {
  issue_reported?: string
  technical_notes?: string | null
  assigned_to?: string | null
}

export interface RepairPayload {
  description: string
  part_model: string | null
  supplier: string | null
  quantity: number
  type: "ORIGINAL" | "GENERICO"
  cost: number
}

export async function updateCustomer(id: number, payload: CustomerUpdate): Promise<void> {
  await api.put(`/customers/${id}`, payload)
}

export async function updateDevice(id: number, payload: DeviceUpdate): Promise<void> {
  await api.put(`/devices/${id}`, payload)
}

export async function updateOrder(id: number, payload: OrderUpdate): Promise<void> {
  await api.put(`/orders/${id}`, payload)
}

export async function addRepair(orderId: number, payload: RepairPayload): Promise<void> {
  await api.post(`/orders/${orderId}/repairs`, payload)
}

export async function deleteRepair(orderId: number, repairId: number): Promise<void> {
  await api.delete(`/orders/${orderId}/repairs/${repairId}`)
}

export async function addNote(
  orderId: number,
  data: { note: string; isInternal: boolean; image: File | null },
): Promise<void> {
  const form = new FormData()
  form.append("note", data.note)
  form.append("is_internal", data.isInternal ? "true" : "false")
  // El backend solo procesa bien un archivo individual bajo la clave "images".
  if (data.image) form.append("images", data.image)

  await api.post(`/orders/${orderId}/notes`, form, {
    headers: { "Content-Type": "multipart/form-data" },
  })
}