import { useMemo, useState } from "react"
import { useQuery } from "@tanstack/react-query"
import { Link, useNavigate, useSearchParams } from "react-router-dom"
import { Calendar, ChevronRight, Cpu, Plus, Search, X } from "lucide-react"
import { Button } from "@/components/ui/button"
import { cn } from "@/lib/utils"
import { tint } from "@/lib/color"
import { getErrorMessage } from "@/lib/errors"
import { shortDate } from "@/lib/format"
import { fetchOrders, fetchStatuses } from "./api"
import { customerName, deviceName, matchesSearch } from "./utils"
import type { Status } from "./types"
import Pagination from "@/components/Pagination"

const PAGE_SIZE = 10

export default function OrdersPage() {
  const navigate = useNavigate()
  const [params, setParams] = useSearchParams()
  const status = params.get("status") ?? ""
  // ?folio= viene del dashboard; se muestra en el buscador
  const [search, setSearch] = useState(() => params.get("q") ?? params.get("folio") ?? "")
  const [page, setPage] = useState(1)

  const orders = useQuery({
    queryKey: ["orders"],
    queryFn: () => fetchOrders(),
    staleTime: 30_000,
  })
  // Solo sirve para mostrar pestañas de estados con 0 órdenes; si falla, se ignora
  const statuses = useQuery({
    queryKey: ["statuses"],
    queryFn: fetchStatuses,
    retry: false,
    staleTime: 5 * 60_000,
  })

  const all = useMemo(() => orders.data?.data ?? [], [orders.data])

  const statusList = useMemo(() => {
    const map = new Map<string, Status>()
    statuses.data?.forEach((s) => map.set(s.code, s))
    all.forEach((o) => {
      if (o.status) map.set(o.status.code, o.status)
    })
    return [...map.values()].sort((a, b) => (a.sort_order ?? 0) - (b.sort_order ?? 0))
  }, [statuses.data, all])

  const counts = useMemo(() => {
    const c: Record<string, number> = {}
    all.forEach((o) => {
      const code = o.status?.code
      if (code) c[code] = (c[code] ?? 0) + 1
    })
    return c
  }, [all])

  const filtered = useMemo(
    () => all.filter((o) => (!status || o.status?.code === status) && matchesSearch(o, search)),
    [all, status, search]
  )

  const totalPages = Math.max(1, Math.ceil(filtered.length / PAGE_SIZE))
  const current = Math.min(page, totalPages)
  const start = (current - 1) * PAGE_SIZE
  const rows = filtered.slice(start, start + PAGE_SIZE)

  const serverTotal = orders.data?.pagination.total ?? 0

  function selectStatus(code: string) {
    const p = new URLSearchParams(params)
    if (code) p.set("status", code)
    else p.delete("status")
    setParams(p, { replace: true })
    setPage(1)
  }

  function onSearch(value: string) {
    setSearch(value)
    setPage(1)
  }

  // Mensaje de carga / vacío (compartido por tabla y tarjetas)
  const emptyMessage = orders.isLoading ? (
    "Cargando órdenes..."
  ) : !orders.error && rows.length === 0 ? (
    all.length === 0 ? (
      "Todavía no hay órdenes"
    ) : (
      <>
        Sin resultados.{" "}
        <button
          className="font-medium text-brand-700 hover:underline"
          onClick={() => {
            onSearch("")
            selectStatus("")
          }}
        >
          Quitar filtros
        </button>
      </>
    )
  ) : null

  return (
    <div className="mx-auto max-w-[1600px] space-y-4 sm:space-y-6">
      {/* Banner */}
      <section className="flex flex-wrap items-center justify-between gap-4 rounded-3xl bg-linear-to-r from-[#1a3d9e] to-[#14257f] p-5 text-white sm:gap-6 sm:p-8 md:p-10">
        <div className="min-w-0">
          <p className="text-xs font-semibold uppercase tracking-widest text-sky-200/80">
            Panel de gestión
          </p>
          <h2 className="mt-1 text-2xl font-bold sm:mt-2 sm:text-4xl">Órdenes de servicio</h2>
          <p className="mt-1 text-sm text-sky-100/70 sm:text-base">
            {all.length} {all.length === 1 ? "orden" : "órdenes"} en el sistema
          </p>

          <div className="mt-4 flex flex-wrap gap-x-6 gap-y-3 sm:mt-6 sm:gap-x-8">
            {statusList.map((s) => (
              <div key={s.code}>
                <p
                  className="text-xl font-bold sm:text-2xl"
                  style={{ color: `color-mix(in srgb, ${tint(s.color).base} 55%, white)` }}
                >
                  {counts[s.code] ?? 0}
                </p>
                <p className="text-[11px] uppercase tracking-wider text-white/60 sm:text-xs">
                  {s.name}
                </p>
              </div>
            ))}
          </div>
        </div>

        <Link
          to="/orders/new"
          className="flex w-full items-center justify-center gap-2 rounded-xl bg-white px-6 py-3.5 font-semibold text-brand-700 shadow-lg hover:bg-slate-50 sm:w-auto sm:py-4"
        >
          <Plus className="size-5" />
          Nueva orden
        </Link>
      </section>

      {/* Filtros */}
      <section className="space-y-4 rounded-2xl border bg-white p-4 shadow-sm sm:space-y-5 sm:p-6">
        {/* En móvil los estados se desplazan en horizontal */}
        <div className="-mx-4 flex gap-2 overflow-x-auto px-4 pb-1 sm:mx-0 sm:flex-wrap sm:gap-3 sm:overflow-visible sm:px-0 sm:pb-0">
          <button
            onClick={() => selectStatus("")}
            className={cn(
              "flex shrink-0 items-center gap-2 rounded-xl border px-4 py-2 text-sm font-medium transition",
              !status
                ? "border-brand-700 bg-brand-700 text-white shadow"
                : "bg-white text-slate-600 hover:bg-slate-50"
            )}
          >
            Todas
            <span
              className={cn(
                "rounded-md px-2 py-0.5 text-xs",
                !status ? "bg-white/20" : "bg-slate-100"
              )}
            >
              {all.length}
            </span>
          </button>

          {statusList.map((s) => {
            const t = tint(s.color)
            const active = status === s.code
            return (
              <button
                key={s.code}
                onClick={() => selectStatus(s.code)}
                style={active ? t.soft : undefined}
                className={cn(
                  "flex shrink-0 items-center gap-2 rounded-xl border px-4 py-2 text-sm font-medium transition",
                  !active && "bg-white text-slate-600 hover:bg-slate-50"
                )}
              >
                <span className="size-2 rounded-full" style={{ backgroundColor: t.base }} />
                {s.name}
                <span className="rounded-md bg-slate-100 px-2 py-0.5 text-xs text-slate-600">
                  {counts[s.code] ?? 0}
                </span>
              </button>
            )
          })}
        </div>

        <div className="relative max-w-xl">
          <Search className="absolute left-4 top-1/2 size-4 -translate-y-1/2 text-slate-400" />
          <input
            value={search}
            onChange={(e) => onSearch(e.target.value)}
            placeholder="Buscar por cliente, modelo, falla, #ID..."
            className="h-12 w-full rounded-xl border bg-slate-50 pl-11 pr-10 text-base outline-none focus:border-brand-600 focus:bg-white sm:text-sm"
          />
          {search && (
            <button
              onClick={() => onSearch("")}
              className="absolute right-3 top-1/2 -translate-y-1/2 text-slate-400 hover:text-slate-600"
              aria-label="Limpiar búsqueda"
            >
              <X className="size-4" />
            </button>
          )}
        </div>
      </section>

      {serverTotal > all.length && (
        <div className="rounded-xl border border-amber-200 bg-amber-50 p-4 text-sm text-amber-800">
          Mostrando las {all.length} órdenes más recientes de {serverTotal}. Los filtros y la
          búsqueda solo alcanzan a esas.
        </div>
      )}

      {orders.error && (
        <div className="flex flex-wrap items-center justify-between gap-3 rounded-xl border border-red-200 bg-red-50 p-4 text-red-700">
          <span>{getErrorMessage(orders.error)}</span>
          <Button variant="outline" size="sm" onClick={() => orders.refetch()}>
            Reintentar
          </Button>
        </div>
      )}

      {/* Lista */}
      <section className="overflow-hidden rounded-2xl border bg-white shadow-sm">
        {emptyMessage && (
          <div className="px-6 py-12 text-center text-slate-400">{emptyMessage}</div>
        )}

        {/* Tarjetas (móvil y tableta) */}
        {rows.length > 0 && (
          <ul className="divide-y lg:hidden">
            {rows.map((o) => {
              const name = customerName(o)
              return (
                <li key={o.id}>
                  <Link
                    to={`/orders/${o.id}`}
                    className="block space-y-2.5 p-4 active:bg-slate-50"
                  >
                    <div className="flex items-start justify-between gap-3">
                      <div className="flex min-w-0 items-center gap-3">
                        <span className="flex size-9 shrink-0 items-center justify-center rounded-full bg-brand-700 text-sm font-bold text-white">
                          {name.charAt(0).toUpperCase()}
                        </span>
                        <div className="min-w-0">
                          <p className="truncate font-semibold text-slate-800">{name}</p>
                          <p className="text-xs font-bold text-brand-700" title={o.folio}>
                            #{o.id}
                          </p>
                        </div>
                      </div>
                      {o.status && (
                        <span
                          className="inline-flex shrink-0 items-center gap-1.5 rounded-full border px-2.5 py-1 text-xs font-semibold"
                          style={tint(o.status.color).soft}
                        >
                          <span className="size-1.5 rounded-full bg-current" />
                          {o.status.name}
                        </span>
                      )}
                    </div>

                    <p className="flex items-center gap-2 text-sm text-slate-600">
                      <Cpu className="size-4 shrink-0 text-slate-300" />
                      <span className="truncate">{deviceName(o)}</span>
                    </p>
                    <p className="line-clamp-2 text-sm text-slate-500">{o.issue_reported}</p>

                    <div className="flex items-center justify-between text-xs text-slate-400">
                      <span className="flex items-center gap-1.5">
                        <Calendar className="size-3.5" />
                        {shortDate(o.created_at)}
                      </span>
                      <ChevronRight className="size-4" />
                    </div>
                  </Link>
                </li>
              )
            })}
          </ul>
        )}

        {/* Tabla (escritorio) */}
        {rows.length > 0 && (
          <div className="hidden overflow-x-auto lg:block">
            <table className="w-full min-w-[900px] text-left">
              <thead className="text-xs font-semibold uppercase tracking-widest text-slate-400">
                <tr>
                  <th className="px-6 py-4"># Orden</th>
                  <th className="px-6 py-4">Cliente</th>
                  <th className="px-6 py-4">Dispositivo</th>
                  <th className="px-6 py-4">Falla reportada</th>
                  <th className="px-6 py-4">Estado</th>
                  <th className="px-6 py-4">Fecha</th>
                  <th className="w-16 px-6 py-4" />
                </tr>
              </thead>
              <tbody>
                {rows.map((o) => {
                  const name = customerName(o)
                  return (
                    <tr
                      key={o.id}
                      onClick={() => navigate(`/orders/${o.id}`)}
                      className="cursor-pointer border-t hover:bg-slate-50"
                    >
                      <td className="px-6 py-4 font-bold text-brand-700" title={o.folio}>
                        #{o.id}
                      </td>
                      <td className="px-6 py-4">
                        <div className="flex items-center gap-3">
                          <span className="flex size-9 shrink-0 items-center justify-center rounded-full bg-brand-700 text-sm font-bold text-white">
                            {name.charAt(0).toUpperCase()}
                          </span>
                          <span className="font-medium text-slate-800">{name}</span>
                        </div>
                      </td>
                      <td className="px-6 py-4">
                        <div className="flex items-center gap-2 text-slate-600">
                          <Cpu className="size-4 shrink-0 text-slate-300" />
                          {deviceName(o)}
                        </div>
                      </td>
                      <td className="px-6 py-4">
                        <p
                          className="max-w-[320px] truncate text-slate-600"
                          title={o.issue_reported}
                        >
                          {o.issue_reported}
                        </p>
                      </td>
                      <td className="px-6 py-4">
                        {o.status && (
                          <span
                            className="inline-flex items-center gap-2 rounded-full border px-3 py-1 text-xs font-semibold"
                            style={tint(o.status.color).soft}
                          >
                            <span className="size-1.5 rounded-full bg-current" />
                            {o.status.name}
                          </span>
                        )}
                      </td>
                      <td className="px-6 py-4">
                        <div className="flex items-center gap-2 whitespace-nowrap text-sm text-slate-400">
                          <Calendar className="size-4" />
                          {shortDate(o.created_at)}
                        </div>
                      </td>
                      <td className="px-6 py-4 text-right">
                        <span className="inline-flex size-9 items-center justify-center rounded-lg border text-slate-400">
                          <ChevronRight className="size-4" />
                        </span>
                      </td>
                    </tr>
                  )
                })}
              </tbody>
            </table>
          </div>
        )}

        {filtered.length > 0 && (
          <div className="flex flex-wrap items-center justify-between gap-3 border-t px-4 py-4 text-sm text-slate-400 sm:px-6">
            <span>
              Mostrando{" "}
              <b className="text-slate-700">
                {start + 1}–{Math.min(start + PAGE_SIZE, filtered.length)}
              </b>{" "}
              de <b className="text-slate-700">{filtered.length}</b>{" "}
              {filtered.length === 1 ? "orden" : "órdenes"}
            </span>
            {totalPages > 1 && (
              <Pagination page={current} totalPages={totalPages} onChange={setPage} />
            )}
          </div>
        )}
      </section>
    </div>
  )
}