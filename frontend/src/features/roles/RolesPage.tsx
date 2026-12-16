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
import { getRoles } from "./api";
import { DeleteRoleDialog } from "./components/DeleteRoleDialog";
import { RoleAvatar, RoleBadge } from "./components/RoleBadge";
import { RoleFormDialog } from "./components/RoleFormDialog";
import type { Role } from "./../roles/type";
import { isDefaultRole, normalize } from "./utils";

const HEAD = "text-xs font-semibold uppercase tracking-wide text-slate-500";

export default function RolesPage() {
  const [search, setSearch] = useState("");
  const [formOpen, setFormOpen] = useState(false);
  const [editing, setEditing] = useState<Role | null>(null);
  const [toDelete, setToDelete] = useState<Role | null>(null);

  const query = useQuery({ queryKey: ["roles"], queryFn: getRoles });
  const roles = query.data;

  const filtered = useMemo(() => {
    if (!roles) return [];
    const q = normalize(search.trim());
    if (!q) return roles;
    return roles.filter((r) => normalize(`${r.name} ${r.description ?? ""}`).includes(q));
  }, [roles, search]);

  const total = roles?.length ?? 0;

  function openCreate() {
    setEditing(null);
    setFormOpen(true);
  }

  function openEdit(role: Role) {
    setEditing(role);
    setFormOpen(true);
  }

  return (
    <div className="space-y-6">
      <div className="flex flex-wrap items-center justify-between gap-4">
        <div>
          <h1 className="text-2xl font-bold text-slate-900">Roles</h1>
          <p className="text-sm text-slate-500">
            {total} {total === 1 ? "rol registrado" : "roles registrados"}
          </p>
        </div>
        <Button onClick={openCreate} className="bg-brand-700 text-white shadow-md hover:bg-brand-900">
          <Plus className="size-4" />
          Nuevo rol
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
              placeholder="Buscar rol..."
              className="pl-9"
            />
          </div>
        </div>

        {query.isLoading && <p className="px-6 pb-6 text-sm text-slate-500">Cargando roles...</p>}

        {query.isError && (
          <p className="px-6 pb-6 text-sm text-red-600">{getErrorMessage(query.error)}</p>
        )}

        {roles && (
          <>
            <Table>
              <TableHeader>
                <TableRow className="bg-slate-50/70 hover:bg-slate-50/70">
                  <TableHead className={`w-20 px-6 ${HEAD}`}>#</TableHead>
                  <TableHead className={HEAD}>Rol</TableHead>
                  <TableHead className={HEAD}>Descripción</TableHead>
                  <TableHead className={`px-6 ${HEAD}`}>Acciones</TableHead>
                </TableRow>
              </TableHeader>
              <TableBody>
                {filtered.length === 0 && (
                  <TableRow>
                    <TableCell colSpan={4} className="py-10 text-center text-sm text-slate-500">
                      No se encontraron roles.
                    </TableCell>
                  </TableRow>
                )}

                {filtered.map((role) => {
                  const protectedRole = isDefaultRole(role.name);
                  return (
                    <TableRow key={role.id}>
                      <TableCell className="px-6 text-xs font-medium text-slate-300">#{role.id}</TableCell>

                      <TableCell className="py-4">
                        <div className="flex items-center gap-3">
                          <RoleAvatar name={role.name} />
                          <RoleBadge name={role.name} />
                        </div>
                      </TableCell>

                      <TableCell className="text-sm text-slate-600">
                        {role.description || <span className="text-slate-300">—</span>}
                      </TableCell>

                      <TableCell className="px-6">
                        <div className="flex gap-2">
                          <Button
                            variant="outline"
                            size="icon"
                            aria-label="Editar rol"
                            onClick={() => openEdit(role)}
                          >
                            <Pencil className="size-4" />
                          </Button>
                          <Button
                            variant="outline"
                            size="icon"
                            aria-label="Eliminar rol"
                            title={protectedRole ? "Los roles por defecto no se pueden eliminar" : "Eliminar rol"}
                            disabled={protectedRole}
                            onClick={() => setToDelete(role)}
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
                ? `${total} ${total === 1 ? "rol" : "roles"} en total`
                : `Mostrando ${filtered.length} de ${total} roles`}
            </div>
          </>
        )}
      </div>

      <RoleFormDialog open={formOpen} role={editing} onClose={() => setFormOpen(false)} />
      <DeleteRoleDialog role={toDelete} onClose={() => setToDelete(null)} />
    </div>
  );
}