import { LogOut, Menu } from "lucide-react"
import { useLocation } from "react-router-dom"
import {
  DropdownMenu,
  DropdownMenuContent,
  DropdownMenuItem,
  DropdownMenuLabel,
  DropdownMenuSeparator,
  DropdownMenuTrigger,
} from "@/components/ui/dropdown-menu"
import { useAuth } from "@/features/auth/useAuth"
import { capitalizeWords, longDate } from "@/lib/format"

// El orden importa: gana la primera coincidencia
const titles: [string, string][] = [
  ["/orders/new", "Nueva Orden"],
  ["/orders/", "Detalle de Orden"],
  ["/orders", "Órdenes de Servicio"],
  ["/customers", "Clientes"],
  ["/users/new", "Nuevo Usuario"],
  ["/users/", "Editar Usuario"],
  ["/users", "Usuarios"],
  ["/devices", "Dispositivos"],
  ["/brands", "Marcas"],
  ["/roles", "Roles"],
  ["/statuses", "Estados"],
]

function titleFor(pathname: string) {
  if (pathname === "/") return "Panel de Control"
  return titles.find(([p]) => pathname.startsWith(p))?.[1] ?? "Panel de Control"
}

export default function Header({ onMenu }: { onMenu: () => void }) {
  const { user, logout } = useAuth()
  const { pathname } = useLocation()
  const today = capitalizeWords(longDate(new Date()))
  const initial = (user?.name ?? "?").charAt(0).toUpperCase()

  return (
    <header className="flex h-[65px] shrink-0 items-center justify-between gap-3 border-b bg-white px-4 sm:h-[75px] sm:px-6 lg:px-8">
      <div className="flex min-w-0 items-center gap-3">
        <button
          type="button"
          onClick={onMenu}
          aria-label="Abrir menú"
          className="flex size-10 shrink-0 items-center justify-center rounded-lg border bg-white text-slate-700 hover:bg-slate-50 lg:hidden"
        >
          <Menu className="size-5" />
        </button>
        <div className="min-w-0">
          <h1 className="truncate text-base font-bold text-slate-900 sm:text-lg">
            {titleFor(pathname)}
          </h1>
          <p className="hidden truncate text-xs text-slate-400 sm:block">{today}</p>
        </div>
      </div>

      <div className="flex shrink-0 items-center gap-3">
        <span className="hidden rounded-full bg-blue-100 px-3 py-1 text-xs font-semibold text-brand-700 sm:inline">
          {user?.role?.name}
        </span>
        <DropdownMenu>
          <DropdownMenuTrigger className="flex size-10 items-center justify-center rounded-full bg-brand-700 font-semibold text-white outline-none">
            {initial}
          </DropdownMenuTrigger>
          <DropdownMenuContent align="end" className="w-56">
            <DropdownMenuLabel>
              <p>{user?.name}</p>
              <p className="text-xs font-normal text-slate-500">{user?.role?.name}</p>
            </DropdownMenuLabel>
            <DropdownMenuSeparator />
            <DropdownMenuItem onClick={logout}>
              <LogOut className="size-4" />
              Cerrar sesión
            </DropdownMenuItem>
          </DropdownMenuContent>
        </DropdownMenu>
      </div>
    </header>
  )
}