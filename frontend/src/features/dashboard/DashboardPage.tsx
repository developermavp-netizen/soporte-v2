import { useState } from "react"
import { keepPreviousData, useQuery } from "@tanstack/react-query"
import { ArrowRight, Calendar, ChevronLeft, ChevronRight } from "lucide-react"
import { Link, useNavigate } from "react-router-dom"
import { tint } from "@/lib/color"
import { getErrorMessage } from "@/lib/errors"
import { fromInputDate, longDate, money, orderWhen, toInputDate } from "@/lib/format"
import { cn } from "@/lib/utils"
import { fetchDashboard } from "./api"

// Abre el detalle por id si el resumen lo trae; si no, la lista filtrada por folio.
const orderPath = (o: { id?: number | string | null; folio: string }) =>
  o.id != null && o.id !== ""
    ? `/orders/${o.id}`
    : `/orders?folio=${encodeURIComponent(o.folio)}`

const shiftDay = (d: Date, days: number) =>
  new Date(d.getFullYear(), d.getMonth(), d.getDate() + days)

const navBtn =
  "flex size-10 shrink-0 items-center justify-center text-slate-600 hover:bg-slate-50 focus-visible:outline-2 focus-visible:-outline-offset-2 focus-visible:outline-brand-700 disabled:opacity-40 disabled:hover:bg-transparent"

function Kpi({ label, value, tone }: { label: string; value: string | number; tone?: string }) {
  return (
    <div className="px-5 py-4 sm:px-6 sm:py-5">
      <p className="text-sm text-slate-500">{label}</p>
      <p className={cn("mt-1 text-2xl font-bold tabular-nums text-slate-900 sm:text-3xl", tone)}>
        {value}
      </p>
    </div>
  )
}

function DashboardSkeleton() {
  return (
    <div className="animate-pulse space-y-6" aria-hidden>
      <div className="h-24 rounded-2xl bg-slate-200" />
      <div className="h-24 rounded-2xl bg-slate-200" />
      <div className="h-80 rounded-2xl bg-slate-200" />
    </div>
  )
}

export default function DashboardPage() {
  const navigate = useNavigate()
  const [date, setDate] = useState(() => new Date())
  const [filter, setFilter] = useState<string | null>(null)
  const dateStr = toInputDate(date)
  const isToday = dateStr === toInputDate(new Date())

  const { data, isLoading, error } = useQuery({
    queryKey: ["dashboard", dateStr],
    queryFn: () => fetchDashboard(dateStr),
    placeholderData: keepPreviousData,
  })

  const statuses = data?.orders_by_status ?? []
  const totalOrders = statuses.reduce((n, s) => n + Number(s.total), 0)

  const recent = data?.recent_orders ?? []
  const recentStatuses = [...new Set(recent.map((o) => o.status))]
  const visible = filter ? recent.filter((o) => o.status === filter) : recent

  return (
    <div className="mx-auto max-w-[1600px] space-y-4 sm:space-y-6">
      <div className="flex flex-wrap items-end justify-between gap-4">
        <div>
          <h2 className="text-2xl font-bold text-slate-900 sm:text-3xl">Dashboard</h2>
          <p className="mt-1 text-sm capitalize text-slate-500 sm:text-base">
            {isToday ? "Hoy, " : ""}
            {longDate(date)}
          </p>
        </div>

        <div className="flex w-full items-center overflow-hidden rounded-xl border bg-white shadow-sm sm:inline-flex sm:w-auto">
          <button
            type="button"
            onClick={() => setDate((d) => shiftDay(d, -1))}
            aria-label="Día anterior"
            className={navBtn}
          >
            <ChevronLeft className="size-4" />
          </button>
          <label className="flex min-w-0 flex-1 items-center gap-2 border-x px-3 sm:flex-none">
            <Calendar className="size-4 shrink-0 text-slate-400" />
            <input
              type="date"
              value={dateStr}
              onChange={(e) => e.target.value && setDate(fromInputDate(e.target.value))}
              className="w-full min-w-0 bg-transparent text-sm text-slate-700 outline-none"
            />
          </label>
          <button
            type="button"
            onClick={() => setDate((d) => shiftDay(d, 1))}
            disabled={isToday}
            aria-label="Día siguiente"
            className={navBtn}
          >
            <ChevronRight className="size-4" />
          </button>
          <button
            type="button"
            onClick={() => setDate(new Date())}
            disabled={isToday}
            className="h-10 shrink-0 border-l px-4 text-sm font-medium text-brand-700 hover:bg-slate-50 disabled:text-slate-300 disabled:hover:bg-transparent"
          >
            Hoy
          </button>
        </div>
      </div>

      {error && (
        <div className="rounded-xl border border-red-200 bg-red-50 p-4 text-red-700">
          {getErrorMessage(error)}
        </div>
      )}
      {isLoading && <DashboardSkeleton />}

      {data && (
        <>
          {/* Una sola tira: dos cifras del día y una global */}
          <section className="grid divide-y overflow-hidden rounded-2xl border bg-white shadow-sm sm:grid-cols-3 sm:divide-x sm:divide-y-0">
            <Kpi label="Órdenes del día" value={data.daily_orders} />
            <Kpi
              label="Ingresos del día"
              value={money(Number(data.daily_income))}
              tone="text-emerald-600"
            />
            <Kpi label="Órdenes en el taller" value={totalOrders} />
          </section>

          {/* Flujo de estados (se desplaza en horizontal si no caben) */}
          <section aria-label="Órdenes por estado">
            <div className="grid auto-cols-fr grid-flow-col overflow-x-auto rounded-2xl border bg-white shadow-sm">
              {statuses.map((s) => {
                const n = Number(s.total)
                const share = totalOrders ? Math.round((n / totalOrders) * 100) : 0
                return (
                  <Link
                    key={s.status_code}
                    to={`/orders?status=${encodeURIComponent(s.status_code)}`}
                    className="group relative min-w-32 border-r px-4 pb-5 pt-4 last:border-r-0 hover:bg-slate-50 focus-visible:outline-2 focus-visible:-outline-offset-2 focus-visible:outline-brand-700 sm:min-w-36 sm:px-5"
                  >
                    <p className="text-sm text-slate-500">{s.status}</p>
                    <p className="mt-1 text-2xl font-bold tabular-nums text-slate-900 sm:text-3xl">
                      {n}
                    </p>
                    <p className="mt-0.5 text-xs text-slate-400">{share}% del total</p>
                    <span
                      className="absolute inset-x-0 bottom-0 h-1"
                      style={{ backgroundColor: tint(s.color).base }}
                    />
                  </Link>
                )
              })}
            </div>
          </section>

          {/* Órdenes recientes con filtro por estado */}
          <section className="overflow-hidden rounded-2xl border bg-white shadow-sm">
            <div className="flex flex-wrap items-center justify-between gap-3 px-4 py-4 sm:px-6">
              <div>
                <h3 className="font-semibold text-slate-900">Órdenes recientes</h3>
                <p className="text-sm text-slate-400">Las 10 más recientes</p>
              </div>
              <Link
                to="/orders"
                className="flex items-center gap-1.5 text-sm font-medium text-brand-700 hover:underline"
              >
                Ver todas <ArrowRight className="size-4" />
              </Link>
            </div>

            {recentStatuses.length > 1 && (
              <div className="flex gap-2 overflow-x-auto border-t px-4 py-3 sm:flex-wrap sm:px-6">
                {[null, ...recentStatuses].map((st) => (
                  <button
                    key={st ?? "all"}
                    type="button"
                    onClick={() => setFilter(st)}
                    aria-pressed={filter === st}
                    className={cn(
                      "shrink-0 rounded-full border px-3 py-1 text-sm transition",
                      filter === st
                        ? "border-brand-700 bg-brand-700 text-white"
                        : "bg-white text-slate-600 hover:bg-slate-50"
                    )}
                  >
                    {st ?? "Todas"}
                  </button>
                ))}
              </div>
            )}

            {visible.length === 0 && (
              <p className="border-t px-6 py-10 text-center text-slate-400">
                {recent.length === 0
                  ? "Aún no hay órdenes. Crea la primera desde Órdenes."
                  : "Ninguna de las recientes tiene este estado."}
              </p>
            )}

            {/* Tarjetas (móvil) */}
            {visible.length > 0 && (
              <ul className="divide-y border-t sm:hidden">
                {visible.map((o) => (
                  <li key={o.folio}>
                    <Link to={orderPath(o)} className="block space-y-1.5 p-4 active:bg-slate-50">
                      <div className="flex items-center justify-between gap-3">
                        <span className="truncate font-mono text-sm font-semibold text-brand-700">
                          {o.folio}
                        </span>
                        <span className="shrink-0 font-semibold tabular-nums text-slate-900">
                          {money(Number(o.amount))}
                        </span>
                      </div>
                      <p className="truncate text-sm font-medium text-slate-800">{o.customer}</p>
                      <div className="flex items-center justify-between gap-3 text-xs text-slate-500">
                        <span className="inline-flex items-center gap-2">
                          <span
                            className="size-2.5 rounded-full"
                            style={{ backgroundColor: tint(o.status_color).base }}
                          />
                          {o.status}
                        </span>
                        <span className="text-slate-400">{orderWhen(o.created_at)}</span>
                      </div>
                    </Link>
                  </li>
                ))}
              </ul>
            )}

            {/* Tabla (sm en adelante) */}
            {visible.length > 0 && (
              <div className="hidden overflow-x-auto border-t sm:block">
                <table className="w-full text-left">
                  <thead className="text-xs font-semibold uppercase tracking-wider text-slate-400">
                    <tr>
                      <th className="px-6 py-3">Folio</th>
                      <th className="px-6 py-3">Cliente</th>
                      <th className="px-6 py-3">Estado</th>
                      <th className="hidden px-6 py-3 md:table-cell">Creada</th>
                      <th className="px-6 py-3 text-right">Monto</th>
                    </tr>
                  </thead>
                  <tbody className="divide-y border-t">
                    {visible.map((o) => (
                      <tr
                        key={o.folio}
                        onClick={() => navigate(orderPath(o))}
                        className="cursor-pointer transition hover:bg-slate-50"
                      >
                        <td className="px-6 py-3.5">
                          <Link
                            to={orderPath(o)}
                            onClick={(e) => e.stopPropagation()}
                            className="font-mono text-sm font-semibold text-brand-700 hover:underline"
                          >
                            {o.folio}
                          </Link>
                        </td>
                        <td className="px-6 py-3.5 font-medium text-slate-800">{o.customer}</td>
                        <td className="px-6 py-3.5">
                          <span className="inline-flex items-center gap-2 text-sm text-slate-700">
                            <span
                              className="size-2.5 rounded-full"
                              style={{ backgroundColor: tint(o.status_color).base }}
                            />
                            {o.status}
                          </span>
                        </td>
                        <td className="hidden px-6 py-3.5 text-sm text-slate-400 md:table-cell">
                          {orderWhen(o.created_at)}
                        </td>
                        <td className="px-6 py-3.5 text-right font-semibold tabular-nums text-slate-900">
                          {money(Number(o.amount))}
                        </td>
                      </tr>
                    ))}
                  </tbody>
                </table>
              </div>
            )}
          </section>
        </>
      )}
    </div>
  )
}