import { useMemo, useState } from "react";
import { useQuery } from "@tanstack/react-query";
import { Pencil, Plus, Search, Trash2 } from "lucide-react";
import { Button } from "@/components/ui/button";
import { Input } from "@/components/ui/input";
import {
  Table,
  TableBody,
  TableCell,
  TableHead,
  TableHeader,
  TableRow,
} from "@/components/ui/table";
import { getErrorMessage } from "@/lib/errors";
import { getStatuses } from "./api";
import { DeleteStatusDialog } from "./components/DeleteStatusDialog";
import { StatusBadge } from "./components/StatusBadge";
import { StatusFormDialog } from "./components/StatusFormDialog";
import type { Status } from "./types";
import { isProtectedCode, normalize, safeColor } from "./utils";

const HEAD = "text-xs font-semibold uppercase tracking-wide text-slate-500";

export default function StatusesPage() {
  const [search, setSearch] = useState("");
  const [formOpen, setFormOpen] = useState(false);
  const [editing, setEditing] = useState<Status | null>(null);
  const [toDelete, setToDelete] = useState<Status | null>(null);

  // Llave propia para no pisar la caché que usa la lista de órdenes
  const query = useQuery({ queryKey: ["statuses", "manage"], queryFn: getStatuses });
  const statuses = query.data;

  const filtered = useMemo(() => {
    if (!statuses) return [];
    const q = normalize(search.trim());
    if (!q) return statuses;
    return statuses.filter((s) => normalize(`${s.name} ${s.code}`).includes(q));
  }, [statuses, search]);

  const total = statuses?.length ?? 0;

  function openCreate() {
    setEditing(null);
    setFormOpen(true);
  }

  function openEdit(status: Status) {
    setEditing(status);
    setFormOpen(true);
  }

  return (
    <div className="space-y-6">
      <div className="flex flex-wrap items-center justify-between gap-4">
        <div>
          <h1 className="text-2xl font-bold text-slate-900">Estados de orden</h1>
          <p className="text-sm text-slate-500">
            {total} {total === 1 ? "estado registrado" : "estados registrados"}
          </p>
        </div>
        <Button onClick={openCreate} className="bg-brand-700 text-white shadow-md hover:bg-brand-900">
          <Plus className="size-4" />
          Nuevo estado
        </Button>
      </div>

      <div className="overflow-hidden rounded-2xl border bg-white shadow-sm">
        <div className="h-1 bg-linear-to-r from-brand-700 to-sky-500" />

        <div className="p-5">
          <div className="relative max-w-md">
            <Search className="absolute left-3 top-1/2 size-4 -translate-y-1/2 text-slate-400" />
            <Input
              value={search}
              onChange={(e) => setSearch(e.target.value)}
              placeholder="Buscar por nombre o código..."
              className="pl-9"
            />
          </div>
        </div>

        {query.isLoading && <p className="px-6 pb-6 text-sm text-slate-500">Cargando estados...</p>}

        {query.isError && (
          <p className="px-6 pb-6 text-sm text-red-600">{getErrorMessage(query.error)}</p>
        )}

        {statuses && (
          <>
            <Table>
              <TableHeader>
                <TableRow className="bg-slate-50/70 hover:bg-slate-50/70">
                  <TableHead className={`w-20 px-6 ${HEAD}`}>#</TableHead>
                  <TableHead className={HEAD}>Estado</TableHead>
                  <TableHead className={HEAD}>Nombre</TableHead>
                  <TableHead className={HEAD}>Color</TableHead>
                  <TableHead className={HEAD}>Orden</TableHead>
                  <TableHead className={`px-6 ${HEAD}`}>Acciones</TableHead>
                </TableRow>
              </TableHeader>
              <TableBody>
                {filtered.length === 0 && (
                  <TableRow>
                    <TableCell colSpan={6} className="py-10 text-center text-sm text-slate-500">
                      No se encontraron estados.
                    </TableCell>
                  </TableRow>
                )}

                {filtered.map((status) => {
                  const protectedStatus = isProtectedCode(status.code);
                  const color = safeColor(status.color);
                  return (
                    <TableRow key={status.id}>
                      <TableCell className="px-6 text-xs font-medium text-slate-300">
                        #{status.id}
                      </TableCell>

                      <TableCell className="py-4">
                        <StatusBadge code={status.code} color={status.color} />
                      </TableCell>

                      <TableCell className="font-semibold text-slate-900">{status.name}</TableCell>

                      <TableCell>
                        <div className="flex items-center gap-3">
                          <span
                            className="size-9 shrink-0 rounded-xl border-2 border-white shadow ring-1 ring-slate-200"
                            style={{ backgroundColor: color }}
                          />
                          <span className="font-mono text-xs text-slate-400">{status.color ?? "—"}</span>
                        </div>
                      </TableCell>

                      <TableCell>
                        <span className="inline-flex min-w-8 justify-center rounded-lg bg-slate-100 px-2.5 py-1 text-xs font-semibold text-slate-600">
                          {status.sort_order ?? 0}
                        </span>
                      </TableCell>

                      <TableCell className="px-6">
                        <div className="flex gap-2">
                          <Button
                            variant="outline"
                            size="icon"
                            aria-label="Editar estado"
                            onClick={() => openEdit(status)}
                          >
                            <Pencil className="size-4" />
                          </Button>
                          <Button
                            variant="outline"
                            size="icon"
                            aria-label="Eliminar estado"
                            title={
                              protectedStatus
                                ? "Este estado lo usa el sistema y no se puede eliminar"
                                : "Eliminar estado"
                            }
                            disabled={protectedStatus}
                            onClick={() => setToDelete(status)}
                            className="border-red-100 bg-red-50 text-red-500 hover:bg-red-100 hover:text-red-600"
                          >
                            <Trash2 className="size-4" />
                          </Button>
                        </div>
                      </TableCell>
                    </TableRow>
                  );
                })}
              </TableBody>
            </Table>

            <div className="border-t px-6 py-3 text-xs text-slate-400">
              {filtered.length === total
                ? `${total} ${total === 1 ? "estado" : "estados"} en total`
                : `Mostrando ${filtered.length} de ${total} estados`}
            </div>
          </>
        )}
      </div>

      <StatusFormDialog open={formOpen} status={editing} onClose={() => setFormOpen(false)} />
      <DeleteStatusDialog status={toDelete} onClose={() => setToDelete(null)} />
    </div>
  );
}