import { useMemo, useState } from "react";
import { useQuery } from "@tanstack/react-query";
import { ChevronLeft, ChevronRight, Lock, Pencil, Plus, Search, Smartphone, Trash2 } from "lucide-react";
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
import { cn } from "@/lib/utils";
import { getDeviceTypes } from "./api";
import { DeleteDeviceTypeDialog } from "./components/DeleteDeviceTypeDialog";
import { DeviceTypeFormDialog } from "./components/DeviceTypeFormDialog";
import type { DeviceType } from "./types";
import { normalize } from "./utils";

const PAGE_SIZE = 10;
const HEAD = "text-xs font-semibold uppercase tracking-wide text-slate-500";

export default function DeviceTypesPage() {
  const [search, setSearch] = useState("");
  const [page, setPage] = useState(1);
  const [formOpen, setFormOpen] = useState(false);
  const [editing, setEditing] = useState<DeviceType | null>(null);
  const [toDelete, setToDelete] = useState<DeviceType | null>(null);

  const query = useQuery({ queryKey: ["device-types"], queryFn: getDeviceTypes });
  const items = query.data;

  const filtered = useMemo(() => {
    if (!items) return [];
    const q = normalize(search.trim());
    if (!q) return items;
    return items.filter((item) => normalize(item.name).includes(q));
  }, [items, search]);

  const total = items?.length ?? 0;
  const totalPages = Math.max(1, Math.ceil(filtered.length / PAGE_SIZE));
  const current = Math.min(page, totalPages);
  const start = (current - 1) * PAGE_SIZE;
  const rows = filtered.slice(start, start + PAGE_SIZE);

  function openCreate() {
    setEditing(null);
    setFormOpen(true);
  }

  function openEdit(item: DeviceType) {
    setEditing(item);
    setFormOpen(true);
  }

  return (
    <div className="space-y-6">
      <div className="flex flex-wrap items-center justify-between gap-4">
        <div>
          <h1 className="text-2xl font-bold text-slate-900">Tipos de dispositivo</h1>
          <p className="text-sm text-slate-500">
            {total} {total === 1 ? "tipo registrado" : "tipos registrados"}
          </p>
        </div>
        <Button onClick={openCreate} className="bg-brand-700 text-white shadow-md hover:bg-brand-900">
          <Plus className="size-4" />
          Nuevo tipo
        </Button>
      </div>

      <div className="overflow-hidden rounded-2xl border bg-white shadow-sm">
        <div className="h-1 bg-linear-to-r from-brand-700 to-sky-500" />

        <div className="p-5">
          <div className="relative max-w-md">
            <Search className="absolute left-3 top-1/2 size-4 -translate-y-1/2 text-slate-400" />
            <Input
              value={search}
              onChange={(e) => {
                setSearch(e.target.value);
                setPage(1);
              }}
              placeholder="Buscar tipo de dispositivo..."
              className="pl-9"
            />
          </div>
        </div>

        {query.isLoading && <p className="px-6 pb-6 text-sm text-slate-500">Cargando tipos...</p>}

        {query.isError && (
          <p className="px-6 pb-6 text-sm text-red-600">{getErrorMessage(query.error)}</p>
        )}

        {items && (
          <>
            <Table>
              <TableHeader>
                <TableRow className="bg-slate-50/70 hover:bg-slate-50/70">
                  <TableHead className={`w-20 px-6 ${HEAD}`}>#</TableHead>
                  <TableHead className={HEAD}>Tipo de dispositivo</TableHead>
                  <TableHead className={HEAD}>Contraseña</TableHead>
                  <TableHead className={`px-6 ${HEAD}`}>Acciones</TableHead>
                </TableRow>
              </TableHeader>
              <TableBody>
                {rows.length === 0 && (
                  <TableRow>
                    <TableCell colSpan={4} className="py-10 text-center text-sm text-slate-500">
                      No se encontraron tipos de dispositivo.
                    </TableCell>
                  </TableRow>
                )}

                {rows.map((item) => (
                  <TableRow key={item.id}>
                    <TableCell className="px-6 text-xs font-medium text-slate-300">#{item.id}</TableCell>

                    <TableCell className="py-4">
                      <div className="flex items-center gap-3">
                        <div className="flex size-10 shrink-0 items-center justify-center rounded-xl bg-brand-700 text-white">
                          <Smartphone className="size-5" />
                        </div>
                        <span className="font-semibold text-slate-900">{item.name}</span>
                      </div>
                    </TableCell>

                    <TableCell>
                      <span
                        className={cn(
                          "inline-flex items-center gap-1.5 rounded-full border px-3 py-1 text-xs font-medium",
                          item.requires_password
                            ? "border-blue-200 bg-blue-50 text-blue-700"
                            : "border-slate-200 bg-slate-50 text-slate-500",
                        )}
                      >
                        <Lock className="size-3" />
                        {item.requires_password ? "Requiere contraseña" : "Sin contraseña"}
                      </span>
                    </TableCell>

                    <TableCell className="px-6">
                      <div className="flex gap-2">
                        <Button
                          variant="outline"
                          size="icon"
                          aria-label="Editar tipo"
                          onClick={() => openEdit(item)}
                        >
                          <Pencil className="size-4" />
                        </Button>
                        <Button
                          variant="outline"
                          size="icon"
                          aria-label="Eliminar tipo"
                          onClick={() => setToDelete(item)}
                          className="border-red-100 bg-red-50 text-red-500 hover:bg-red-100 hover:text-red-600"
                        >
                          <Trash2 className="size-4" />
                        </Button>
                      </div>
                    </TableCell>
                  </TableRow>
                ))}
              </TableBody>
            </Table>

            <div className="flex flex-wrap items-center justify-between gap-3 border-t px-6 py-3">
              <p className="text-xs text-slate-400">
                {filtered.length === 0
                  ? "Sin resultados"
                  : `Mostrando ${start + 1}-${start + rows.length} de ${filtered.length} ${
                      filtered.length === 1 ? "tipo" : "tipos"
                    }`}
              </p>

              {totalPages > 1 && (
                <div className="flex items-center gap-2">
                  <Button
                    variant="outline"
                    size="sm"
                    disabled={current === 1}
                    onClick={() => setPage(current - 1)}
                  >
                    <ChevronLeft className="size-4" />
                    Anterior
                  </Button>
                  <span className="text-xs text-slate-500">
                    Página {current} de {totalPages}
                  </span>
                  <Button
                    variant="outline"
                    size="sm"
                    disabled={current === totalPages}
                    onClick={() => setPage(current + 1)}
                  >
                    Siguiente
                    <ChevronRight className="size-4" />
                  </Button>
                </div>
              )}
            </div>
          </>
        )}
      </div>

      <DeviceTypeFormDialog open={formOpen} deviceType={editing} onClose={() => setFormOpen(false)} />
      <DeleteDeviceTypeDialog deviceType={toDelete} onClose={() => setToDelete(null)} />
    </div>
  );
}