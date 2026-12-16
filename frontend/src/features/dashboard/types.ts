export interface StatusCount {
  status: string
  status_code: string
  color: string | null
  total: number
}

export interface TopTechnician {
  created_by: string | null
  total: number
}

export interface RecentOrder {
  id: number
  folio: string
  customer: string
  status: string
  status_color: string | null
  created_at: string // "YYYY-MM-DD HH:mm"
  amount: number | string
}

export interface DashboardData {
  date: string
  daily_orders: number
  daily_income: number | string
  orders_by_status: StatusCount[]
  top_technicians: TopTechnician[]
  recent_orders: RecentOrder[]
}