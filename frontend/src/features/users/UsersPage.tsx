import { useMemo, useState } from "react";
import { useQuery } from "@tanstack/react-query";
import { Pencil, Plus, Search, Trash2 } from "lucide-react";
import { Link } from "react-router-dom";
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
import { useAuth } from "@/features/auth/useAuth";
import { getErrorMessage } from "@/lib/errors";
import { getUsers } from "./api";
import { DeleteUserDialog } from "./components/DeleteUserDialog";
import { UserAvatar } from "./components/UserAvatar";
import type { User } from "./../users/type";
import { formatRegistered, normalize, roleLabel } from "./utils";

const HEAD = "text-xs font-semibold uppercase tracking-wide text-slate-500";

export default function UsersPage() {
  const { user: me } = useAuth();
  const [search, setSearch] = useState("");
  const [toDelete, setToDelete] = useState<User | null>(null);

  const usersQuery = useQuery({ queryKey: ["users"], queryFn: getUsers });
  const users = usersQuery.data;

  const filtered = useMemo(() => {
    if (!users) return [];
    const q = normalize(search.trim());
    if (!q) return users;
    return users.filter((u) =>
      [u.name, u.username, u.email].some((value) => normalize(value).includes(q)),
    );
  }, [users, search]);

  const total = users?.length ?? 0;

  return (
    <div className="space-y-6">
      <div className="flex flex-wrap items-center justify-between gap-4">
        <div>
          <h1 className="text-2xl font-bold text-slate-900">Usuarios del sistema</h1>
          <p className="text-sm text-slate-500">
            {total} {total === 1 ? "usuario registrado" : "usuarios registrados"}
          </p>
        </div>
        <Button asChild className="bg-brand-700 text-white shadow-md hover:bg-brand-900">
          <Link to="/users/new">
            <Plus className="size-4" />
            Nuevo usuario
          </Link>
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
              placeholder="Buscar por nombre, usuario o email..."
              className="pl-9"
            />
          </div>
        </div>

        {usersQuery.isLoading && <p className="px-6 pb-6 text-sm text-slate-500">Cargando usuarios...</p>}

        {usersQuery.isError && (
          <p className="px-6 pb-6 text-sm text-red-600">{getErrorMessage(usersQuery.error)}</p>
        )}

        {users && (
          <>
            <Table>
              <TableHeader>
                <TableRow className="bg-slate-50/70 hover:bg-slate-50/70">
                  <TableHead className={`px-6 ${HEAD}`}>Usuario</TableHead>
                  <TableHead className={HEAD}>Contacto</TableHead>
                  <TableHead className={HEAD}>Rol</TableHead>
                  <TableHead className={HEAD}>Estado</TableHead>
                  <TableHead className={HEAD}>Registrado</TableHead>
                  <TableHead className={`px-6 ${HEAD}`}>Acciones</TableHead>
                </TableRow>
              </TableHeader>
              <TableBody>
                {filtered.length === 0 && (
                  <TableRow>
                    <TableCell colSpan={6} className="py-10 text-center text-sm text-slate-500">
                      No se encontraron usuarios.
                    </TableCell>
                  </TableRow>
                )}

                {filtered.map((u) => {
                  const isSelf = me?.id === u.id;
                  return (
                    <TableRow key={u.id}>
                      <TableCell className="px-6 py-4">
                        <div className="flex items-center gap-3">
                          <UserAvatar user={u} />
                          <div className="min-w-0">
                            <p className="truncate font-semibold text-slate-900">{u.name}</p>
                            <p className="truncate text-xs text-slate-400">@{u.username}</p>
                          </div>
                        </div>
                      </TableCell>

                      <TableCell>
                        <p className="text-sm text-slate-700">{u.email}</p>
                        {u.phone && <p className="text-xs text-slate-400">{u.phone}</p>}
                      </TableCell>

                      <TableCell>
                        <span className="inline-flex items-center gap-1.5 rounded-full bg-blue-50 px-3 py-1 text-xs font-medium text-blue-700">
                          <span className="size-1.5 rounded-full bg-blue-500" />
                          {roleLabel(u.role?.name)}
                        </span>
                      </TableCell>

                      <TableCell>
                        {u.is_active ? (
                          <span className="inline-flex items-center gap-1.5 rounded-full bg-emerald-50 px-3 py-1 text-xs font-medium text-emerald-700">
                            <span className="size-1.5 rounded-full bg-emerald-500" />
                            Activo
                          </span>
                        ) : (
                          <span className="inline-flex items-center gap-1.5 rounded-full bg-slate-100 px-3 py-1 text-xs font-medium text-slate-600">
                            <span className="size-1.5 rounded-full bg-slate-400" />
                            Inactivo
                          </span>
                        )}
                      </TableCell>

                      <TableCell className="text-sm text-slate-500">
                        {formatRegistered(u.created_at)}
                      </TableCell>

                      <TableCell className="px-6">
                        <div className="flex gap-2">
                          <Button asChild variant="outline" size="icon" aria-label="Editar usuario">
                            <Link to={`/users/${u.id}/edit`}>
                              <Pencil className="size-4" />
                            </Link>
                          </Button>
                          <Button
                            variant="outline"
                            size="icon"
                            aria-label="Eliminar usuario"
                            title={isSelf ? "No puedes eliminarte a ti mismo" : "Eliminar usuario"}
                            disabled={isSelf}
                            onClick={() => setToDelete(u)}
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
              Mostrando {filtered.length} de {total} {total === 1 ? "usuario" : "usuarios"}
            </div>
          </>
        )}
      </div>

      <DeleteUserDialog user={toDelete} onClose={() => setToDelete(null)} />
    </div>
  );
}