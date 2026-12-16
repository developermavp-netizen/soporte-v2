import { api } from "@/lib/api"
import type { DashboardData } from "./types"

export const fetchDashboard = (date: string) =>
  api.get<DashboardData>("/dashboard", { params: { date } }).then((r) => r.data)