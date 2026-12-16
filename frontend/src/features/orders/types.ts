export interface Status {
  id: number
  code: string
  name: string
  color: string | null
  sort_order: number
}

export interface Customer {
  id: number
  first_name: string
  last_name: string
  phone: string | null
  alternative_phone: string | null
  email: string | null
  address: string | null
  notes: string | null
}

export interface DeviceType {
  id: number
  name: string
}

export interface Brand {
  id: number
  name: string
}

export interface Device {
  id: number
  device_type_id: number
  brand_id: number
  model: string
  serial_number: string | null
  password: string | null
  accessories: string | null
  physical_condition: string | null
  notes: string | null
  device_type?: DeviceType
  brand?: Brand
}

export interface Payment {
  id: number
  order_id: number
  amount: string | number
  payment_method: string | null
  received_by: string | null
  notes: string | null
  created_at: string
}

export interface Delivery {
  id: number
  order_id: number
  received_by: string | null
  notes: string | null
  delivered_at: string | null
}

export interface Repair {
  id: number
  order_id: number
  cost: string | number | null
  [key: string]: unknown
}

export interface OrderNote {
  id: number
  order_id: number
  note: string
  is_internal: boolean | number
  created_by: string | null
  created_at: string
}

export interface StatusHistory {
  id: number
  order_id: number
  status_id: number
  notes: string | null
  changed_by: string | null
  created_at: string
  status?: Status
}

export interface Order {
  id: number
  folio: string
  customer_id: number
  device_id: number
  status_id: number
  issue_reported: string
  technical_notes: string | null
  estimated_cost: string | null
  estimated_days: number | null
  promised_date: string | null
  created_by: string | null
  assigned_to: string | null
  diagnosis?: string | null
  follow_up?: string | null
  solution?: string | null
  diagnosis_images?: unknown
  follow_up_images?: unknown
  solution_images?: unknown
  created_at: string
  updated_at: string
  customer?: Customer
  device?: Device
  status?: Status
  payments?: Payment[]
  deliveries?: Delivery[]
  repairs?: Repair[]
  notes?: OrderNote[]
  status_history?: StatusHistory[]
}

export interface OrdersResponse {
  data: Order[]
  pagination: {
    page: number
    limit: number
    total: number
    totalPages: number
  }
}