import { useState } from "react"
import { useMutation, useQuery, useQueryClient } from "@tanstack/react-query"
import { Phone, Plus, Search, SquarePen, Trash2 } from "lucide-react"
import { Link, useNavigate } from "react-router-dom"
import { toast } from "sonner"
import { Input } from "@/components/ui/input"
import { useAuth } from "@/features/auth/useAuth"
import { getErrorMessage } from "@/lib/errors"
import { deleteCustomer, fetchCustomers } from "./api"
import CustomerAvatar from "./components/../CustomerAvatar"
import DeleteCustomerDialog from "./components/../DeleteCustomerDialog"
import type { Customer } from "./types"
import { formatPhone, fullName, matchesCustomer } from "./utils"

const Dash = () => <span className="text-slate-300">—</span>

export default function CustomersPage() {
  const navigate = useNavigate()
  const qc = useQueryClient()
  const { user } = useAuth()
  // Supuesto: eliminar es solo de ADMIN (como el resto de eliminaciones). Confírmalo en routes/api.php
  const canDelete = user?.role?.name === "ADMIN"

  const [query, setQuery] = useState("")
  const [toDelete, setToDelete] = useState<Customer | null>(null)

  const { data, isLoading, error } = useQuery({
    queryKey: ["customers"],
    queryFn: fetchCustomers,
  })

  const remove = useMutation({
    mutationFn: (id: number) => deleteCustomer(id),
    onSuccess: () => {
      toast.success("Cliente eliminado")
      qc.invalidateQueries({ queryKey: ["customers"] })
      setToDelete(null)
    },
    onError: (e) => {
      // Ej.: "No se puede eliminar: el cliente tiene órdenes asociadas"
      toast.error(getErrorMessage(e))
      setToDelete(null)
    },
  })

  const customers = data ?? []
  const filtered = customers.filter((c) => matchesCustomer(c, query))
  const total = customers.length

  const emptyText =
    total === 0 ? "Aún no hay clientes registrados." : "No se encontraron clientes con esa búsqueda."

  function Actions({ c }: { c: Customer }) {
    return (
      <div className="flex justify-end gap-2">
        <button
          type="button"
          onClick={() => navigate(`/customers/${c.id}/edit`)}
          aria-label={`Editar a ${fullName(c)}`}
          title="Editar"
          className="flex size-10 items-center justify-center rounded-lg border bg-white text-slate-500 hover:bg-slate-50 hover:text-brand-700 focus-visible:outline-2 focus-visible:outline-brand-700 lg:size-9"
        >
          <SquarePen className="size-4" />
        </button>
        {canDelete && (
          <button
            type="button"
            onClick={() => setToDelete(c)}
            aria-label={`Eliminar a ${fullName(c)}`}
            title="Eliminar"
            className="flex size-10 items-center justify-center rounded-lg border border-red-100 bg-red-50 text-red-500 hover:bg-red-100 focus-visible:outline-2 focus-visible:outline-red-500 lg:size-9"
          >
            <Trash2 className="size-4" />
          </button>
        )}
      </div>
    )
  }

  return (
    <div className="mx-auto max-w-[1600px] space-y-4 sm:space-y-6">
      <div className="flex flex-wrap items-center justify-between gap-4">
        <div>
          <h2 className="text-2xl font-bold text-slate-900 sm:text-3xl">Clientes</h2>
          <p className="mt-1 text-sm text-slate-500 sm:text-base">
            {query
              ? `${filtered.length} de ${total} clientes`
              : `${total} ${total === 1 ? "cliente registrado" : "clientes registrados"}`}
          </p>
        </div>
        <Link
          to="/customers/new"
          className="flex w-full items-center justify-center gap-2 rounded-xl bg-linear-to-r from-brand-700 to-brand-900 px-5 py-3 font-semibold text-white shadow-lg shadow-brand-700/30 hover:opacity-90 sm:w-auto"
        >
          <Plus className="size-4" />
          Nuevo cliente
        </Link>
      </div>

      <section className="overflow-hidden rounded-2xl border bg-white shadow-sm">
        <div className="h-1 bg-linear-to-r from-brand-900 to-sky-400" />

        <div className="p-4 sm:p-5">
          <div className="relative max-w-md">
            <Search className="pointer-events-none absolute left-4 top-1/2 size-4 -translate-y-1/2 text-slate-400" />
            <Input
              value={query}
              onChange={(e) => setQuery(e.target.value)}
              placeholder="Buscar por nombre, teléfono o email..."
              aria-label="Buscar clientes"
              className="h-11 rounded-xl pl-11"
            />
          </div>
        </div>

        {error ? (
          <p className="px-6 pb-8 text-red-600">{getErrorMessage(error)}</p>
        ) : (
          <>
            {isLoading && (
              <div className="animate-pulse space-y-3 px-4 pb-5 sm:px-6">
                {[0, 1, 2, 3, 4, 5].map((i) => (
                  <div key={i} className="h-14 rounded-lg bg-slate-100" />
                ))}
              </div>
            )}

            {!isLoading && filtered.length === 0 && (
              <p className="px-6 py-12 text-center text-slate-400">{emptyText}</p>
            )}

            {/* Tarjetas (móvil y tableta) */}
            {filtered.length > 0 && (
              <ul className="divide-y border-t lg:hidden">
                {filtered.map((c) => (
                  <li key={c.id} className="space-y-3 p-4">
                    <div className="flex items-start justify-between gap-3">
                      <div className="flex min-w-0 items-center gap-3">
                        <CustomerAvatar customer={c} className="size-11 shrink-0" />
                        <div className="min-w-0">
                          <p className="truncate font-semibold text-slate-800">{fullName(c)}</p>
                          <p className="text-xs text-slate-300">#{c.id}</p>
                        </div>
                      </div>
                      <Actions c={c} />
                    </div>
                    <dl className="space-y-1 text-sm text-slate-600">
                      <div className="flex items-center gap-2">
                        <Phone className="size-4 shrink-0 text-slate-400" />
                        {c.phone ? formatPhone(c.phone) : <Dash />}
                      </div>
                      {c.email && <p className="break-all">{c.email}</p>}
                      {c.address && <p className="text-slate-500">{c.address}</p>}
                    </dl>
                  </li>
                ))}
              </ul>
            )}

            {/* Tabla (escritorio) */}
            {filtered.length > 0 && (
              <div className="hidden overflow-x-auto lg:block">
                <table className="w-full text-left">
                  <thead className="bg-slate-50 text-xs font-semibold uppercase tracking-wider text-slate-500">
                    <tr>
                      <th className="px-6 py-4">#</th>
                      <th className="px-6 py-4">Cliente</th>
                      <th className="px-6 py-4">Teléfono</th>
                      <th className="px-6 py-4">Correo</th>
                      <th className="px-6 py-4">Dirección</th>
                      <th className="px-6 py-4 text-right">Acciones</th>
                    </tr>
                  </thead>
                  <tbody className="divide-y">
                    {filtered.map((c) => (
                      <tr key={c.id} className="hover:bg-slate-50/60">
                        <td className="px-6 py-4 text-sm font-medium text-slate-300">#{c.id}</td>
                        <td className="px-6 py-4">
                          <div className="flex items-center gap-4">
                            <CustomerAvatar customer={c} className="size-11" />
                            <span className="font-semibold text-slate-800">{fullName(c)}</span>
                          </div>
                        </td>
                        <td className="px-6 py-4 text-slate-600">
                          {c.phone ? (
                            <span className="flex items-center gap-2">
                              <Phone className="size-4 text-slate-400" />
                              {formatPhone(c.phone)}
                            </span>
                          ) : (
                            <Dash />
                          )}
                        </td>
                        <td className="px-6 py-4 text-slate-600">{c.email || <Dash />}</td>
                        <td className="px-6 py-4 text-slate-600">{c.address || <Dash />}</td>
                        <td className="px-6 py-4">
                          <Actions c={c} />
                        </td>
                      </tr>
                    ))}
                  </tbody>
                </table>
              </div>
            )}
          </>
        )}
      </section>

      <DeleteCustomerDialog
        customer={toDelete}
        pending={remove.isPending}
        onCancel={() => setToDelete(null)}
        onConfirm={() => toDelete && remove.mutate(toDelete.id)}
      />
    </div>
  )
}