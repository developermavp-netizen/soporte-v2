import { Navigate } from "react-router-dom"
import { useAuth } from "@/features/auth/useAuth"
import DashboardPage from "./DashboardPage"

// El backend solo deja ver el dashboard a ADMIN y TECNICO
export default function HomeRoute() {
  const { user } = useAuth()
  if (user?.role?.name === "VENTAS") return <Navigate to="/orders" replace />
  return <DashboardPage />
}