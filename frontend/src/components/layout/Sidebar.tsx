import { useState } from "react"
import { NavLink, useLocation } from "react-router-dom"
import {
  ChevronDown,
  ChevronLeft,
  ChevronRight,
  ClipboardList,
  LayoutDashboard,
  LogOut,
  Settings,
  Users,
  X,
  type LucideIcon,
} from "lucide-react"
import logo from "@/assets/logo.jpeg"
import { useAuth } from "@/features/auth/useAuth"
import type { RoleName } from "@/features/auth/types"
import { useMediaQuery } from "@/lib/useMediaQuery"
import { cn } from "@/lib/utils"

interface Item {
  label: string
  icon: LucideIcon
  to?: string
  roles?: RoleName[]
  children?: { label: string; to: string }[]
}

const items: Item[] = [
  { label: "Dashboard", icon: LayoutDashboard, to: "/" },
  {
    label: "Órdenes",
    icon: ClipboardList,
    children: [
      { label: "Todas las órdenes", to: "/orders" },
      { label: "Nueva orden", to: "/orders/new" },
    ],
  },
  { label: "Clientes", icon: Users, to: "/customers" },
  {
    label: "Administración",
    icon: Settings,
    roles: ["ADMIN"],
    children: [
      { label: "Usuarios", to: "/users" },
      { label: "Dispositivos", to: "/devices" },
      { label: "Marcas", to: "/brands" },
      { label: "Roles", to: "/roles" },
      { label: "Estados", to: "/statuses" },
    ],
  },
]

const linkBase =
  "flex w-full items-center gap-3 rounded-xl px-4 py-3 text-[15px] font-medium text-white/80 transition-colors hover:bg-white/10 hover:text-white"

export default function Sidebar({
  mobileOpen,
  onClose,
}: {
  mobileOpen: boolean
  onClose: () => void
}) {
  const { user, logout } = useAuth()
  const { pathname } = useLocation()
  const isDesktop = useMediaQuery("(min-width: 1024px)")
  const [collapsedPref, setCollapsed] = useState(false)
  const [open, setOpen] = useState<string | null>(
    () =>
      items.find((i) => i.children?.some((c) => pathname.startsWith(c.to)))
        ?.label ?? null
  )

  // Contraer solo aplica en escritorio; en móvil el menú siempre va completo
  const collapsed = collapsedPref && isDesktop

  const visible = items.filter(
    (i) => !i.roles || (user?.role && i.roles.includes(user.role.name))
  )
  const initial = (user?.name ?? "?").charAt(0).toUpperCase()

  return (
    <>
      {/* Fondo oscuro (solo móvil) */}
      <div
        onClick={onClose}
        aria-hidden="true"
        className={cn(
          "fixed inset-0 z-40 bg-black/50 transition-opacity lg:hidden",
          mobileOpen ? "opacity-100" : "pointer-events-none opacity-0"
        )}
      />

      <aside
        className={cn(
          "fixed inset-y-0 left-0 z-50 flex w-72 max-w-[85vw] shrink-0 flex-col bg-linear-to-b from-[#1a2f94] to-[#0c1a5e] text-white transition-transform duration-200",
          "lg:static lg:max-w-none lg:translate-x-0 lg:transition-[width]",
          mobileOpen ? "translate-x-0" : "-translate-x-full",
          collapsed ? "lg:w-20" : "lg:w-72"
        )}
      >
        <div
          className={cn(
            "flex border-b border-white/10 p-4 lg:p-5",
            collapsed ? "flex-col items-center gap-3" : "items-center justify-between"
          )}
        >
          <img
            src={logo}
            alt="Delux Tecnología y Soluciones"
            className={cn(
              "rounded-xl object-cover shadow-lg",
              collapsed ? "size-11" : "size-20 lg:size-[120px]"
            )}
          />
          {/* Contraer: solo escritorio */}
          <button
            onClick={() => setCollapsed((c) => !c)}
            className="hidden size-10 items-center justify-center rounded-lg bg-white/10 hover:bg-white/20 lg:flex"
            aria-label={collapsed ? "Expandir menú" : "Contraer menú"}
          >
            {collapsed ? <ChevronRight className="size-5" /> : <ChevronLeft className="size-5" />}
          </button>
          {/* Cerrar: solo móvil */}
          <button
            onClick={onClose}
            className="flex size-10 items-center justify-center rounded-lg bg-white/10 hover:bg-white/20 lg:hidden"
            aria-label="Cerrar menú"
          >
            <X className="size-5" />
          </button>
        </div>

        <nav className="flex-1 space-y-1 overflow-y-auto p-3">
          {visible.map((item) => {
            const Icon = item.icon

            if (!item.children) {
              return (
                <NavLink
                  key={item.label}
                  to={item.to!}
                  end={item.to === "/"}
                  onClick={onClose}
                  className={({ isActive }) => cn(linkBase, isActive && "bg-white/10 text-white")}
                >
                  <Icon className="size-5 shrink-0" />
                  {!collapsed && <span>{item.label}</span>}
                </NavLink>
              )
            }

            const isOpen = open === item.label && !collapsed
            const active = item.children.some((c) => pathname.startsWith(c.to))

            return (
              <div key={item.label}>
                <button
                  onClick={() => setOpen(isOpen ? null : item.label)}
                  className={cn(linkBase, (isOpen || active) && "bg-white/10 text-white")}
                >
                  <Icon className="size-5 shrink-0" />
                  {!collapsed && (
                    <>
                      <span className="flex-1 text-left">{item.label}</span>
                      <ChevronDown
                        className={cn("size-4 transition-transform", isOpen && "rotate-180")}
                      />
                    </>
                  )}
                </button>
                {isOpen && (
                  <ul className="mt-1 space-y-1 pl-6">
                    {item.children.map((c) => (
                      <li key={c.to}>
                        <NavLink
                          to={c.to}
                          end
                          onClick={onClose}
                          className={({ isActive }) =>
                            cn(
                              "flex items-center gap-3 rounded-lg px-3 py-2.5 text-sm text-white/65 hover:text-white",
                              isActive && "font-medium text-white"
                            )
                          }
                        >
                          <span className="size-1.5 rounded-full bg-current" />
                          {c.label}
                        </NavLink>
                      </li>
                    ))}
                  </ul>
                )}
              </div>
            )
          })}
        </nav>

        <div className="space-y-1 border-t border-white/10 p-3">
          {collapsed ? (
            <span className="mx-auto flex size-10 items-center justify-center rounded-full bg-blue-600 text-sm font-bold">
              {initial}
            </span>
          ) : (
            <div className="flex items-center gap-3 rounded-xl bg-white/10 p-3">
              <span className="flex size-9 shrink-0 items-center justify-center rounded-full bg-blue-600 text-sm font-bold">
                {initial}
              </span>
              <div className="min-w-0">
                <p className="truncate text-sm font-semibold">{user?.name}</p>
                <p className="text-xs text-white/50">{user?.role?.name}</p>
              </div>
            </div>
          )}
          <button
            onClick={logout}
            className="flex w-full items-center gap-3 rounded-xl px-4 py-3 text-sm font-medium text-rose-400 hover:bg-white/10"
          >
            <LogOut className="size-4 shrink-0" />
            {!collapsed && "Cerrar sesión"}
          </button>
        </div>
      </aside>
    </>
  )
}