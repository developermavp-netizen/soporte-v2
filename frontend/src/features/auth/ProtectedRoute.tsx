import { Navigate, Outlet } from "react-router-dom"
import { useAuth } from "./useAuth"
import type { RoleName } from "./types"

function AuthLoading() {
  return (
    <div
      role="status"
      aria-live="polite"
      className="flex min-h-screen flex-col items-center justify-center gap-4 bg-slate-50"
    >
      <span className="size-9 animate-spin rounded-full border-[3px] border-slate-200 border-t-brand-700 motion-reduce:animate-none" />
      <p className="text-sm text-slate-500">Cargando...</p>
    </div>
  )
}

export default function ProtectedRoute({ roles }: { roles?: RoleName[] }) {
  const { user, loading } = useAuth()

  if (loading) return <AuthLoading />
  if (!user) return <Navigate to="/login" replace />
  if (roles && !(user.role && roles.includes(user.role.name))) {
    return <Navigate to="/" replace />
  }
  return <Outlet />
}