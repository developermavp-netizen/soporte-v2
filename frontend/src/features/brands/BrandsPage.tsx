import { useMemo, useState } from "react";
import { useQuery } from "@tanstack/react-query";
import { Pencil, Plus, Search, Smartphone, Trash2 } from "lucide-react";
import { PagerFooter } from "@/components/PagerFooter";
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
import { getBrands } from "./api";
import { BrandFormDialog } from "./components/BrandFormDialog";
import { DeleteBrandDialog } from "./components/DeleteBrandDialog";
import type { Brand } from "./../brands/type";
import { avatarColor, normalize } from "./utils";

const PAGE_SIZE = 10;
const HEAD = "text-xs font-semibold uppercase tracking-wide text-slate-500";

export default function BrandsPage() {
  const [search, setSearch] = useState("");
  const [page, setPage] = useState(1);
  const [formOpen, setFormOpen] = useState(false);
  const [editing, setEditing] = useState<Brand | null>(null);
  const [toDelete, setToDelete] = useState<Brand | null>(null);

  const query = useQuery({ queryKey: ["brands"], queryFn: getBrands });
  const brands = query.data;

  const filtered = useMemo(() => {
    if (!brands) return [];
    const q = normalize(search.trim());
    if (!q) return brands;
    return brands.filter((b) =>
      normalize(`${b.name} ${b.device_type?.name ?? ""}`).includes(q),
    );
  }, [brands, search]);

  const total = brands?.length ?? 0;
  const totalPages = Math.max(1, Math.ceil(filtered.length / PAGE_SIZE));
  const current = Math.min(page, totalPages);
  const start = (current - 1) * PAGE_SIZE;
  const rows = filtered.slice(start, start + PAGE_SIZE);

  function openCreate() {
    setEditing(null);
    setFormOpen(true);
  }

  function openEdit(brand: Brand) {
    setEditing(brand);
    setFormOpen(true);
  }

  return (
    <div className="space-y-6">
      <div className="flex flex-wrap items-center justify-between gap-4">
        <div>
          <h1 className="text-2xl font-bold text-slate-900">Marcas</h1>
          <p className="text-sm text-slate-500">
            {total} {total === 1 ? "marca registrada" : "marcas registradas"}
          </p>
        </div>
        <Button onClick={openCreate} className="bg-brand-700 text-white shadow-md hover:bg-brand-900">
          <Plus className="size-4" />
          Nueva marca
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
              placeholder="Buscar marca..."
              className="pl-9"
            />
          </div>
        </div>

        {query.isLoading && <p className="px-6 pb-6 text-sm text-slate-500">Cargando marcas...</p>}

        {query.isError && (
          <p className="px-6 pb-6 text-sm text-red-600">{getErrorMessage(query.error)}</p>
        )}

        {brands && (
          <>
            <Table>
              <TableHeader>
                <TableRow className="bg-slate-50/70 hover:bg-slate-50/70">
                  <TableHead className={`w-20 px-6 ${HEAD}`}>#</TableHead>
                  <TableHead className={HEAD}>Marca</TableHead>
                  <TableHead className={HEAD}>Tipo de dispositivo</TableHead>
                  <TableHead className={`px-6 ${HEAD}`}>Acciones</TableHead>
                </TableRow>
              </TableHeader>
              <TableBody>
                {rows.length === 0 && (
                  <TableRow>
                    <TableCell colSpan={4} className="py-10 text-center text-sm text-slate-500">
                      No se encontraron marcas.
                    </TableCell>
                  </TableRow>
                )}

                {rows.map((brand) => (
                  <TableRow key={brand.id}>
                    <TableCell className="px-6 text-xs font-medium text-slate-300">#{brand.id}</TableCell>

                    <TableCell className="py-4">
                      <div className="flex items-center gap-3">
                        <div
                          className={cn(
                            "flex size-10 shrink-0 items-center justify-center rounded-xl text-sm font-bold text-white",
                            avatarColor(brand.id),
                          )}
                        >
                          {brand.name.trim().charAt(0).toUpperCase() || "?"}
                        </div>
                        <span className="font-semibold text-slate-900">{brand.name}</span>
                      </div>
                    </TableCell>

                    <TableCell>
                      <span className="inline-flex items-center gap-1.5 rounded-full border border-blue-200 bg-blue-50 px-3 py-1 text-xs font-medium text-blue-700">
                        <Smartphone className="size-3" />
                        {brand.device_type?.name ?? "Sin tipo"}
                      </span>
                    </TableCell>

                    <TableCell className="px-6">
                      <div className="flex gap-2">
                        <Button
                          variant="outline"
                          size="icon"
                          aria-label="Editar marca"
                          onClick={() => openEdit(brand)}
                        >
                          <Pencil className="size-4" />
                        </Button>
                        <Button
                          variant="outline"
                          size="icon"
                          aria-label="Eliminar marca"
                          onClick={() => setToDelete(brand)}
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

            <PagerFooter
              page={current}
              totalPages={totalPages}
              onPageChange={setPage}
              summary={
                filtered.length === 0
                  ? "Sin resultados"
                  : `Mostrando ${start + 1}-${start + rows.length} de ${filtered.length} ${
                      filtered.length === 1 ? "marca" : "marcas"
                    }`
              }
            />
          </>
        )}
      </div>

      <BrandFormDialog open={formOpen} brand={editing} onClose={() => setFormOpen(false)} />
      <DeleteBrandDialog brand={toDelete} onClose={() => setToDelete(null)} />
    </div>
  );
}