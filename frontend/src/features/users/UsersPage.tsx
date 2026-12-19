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

function RoleBadge({ name }: { name?: string | null }) {
  return (
    <span className="inline-flex items-center gap-1.5 rounded-full bg-blue-50 px-3 py-1 text-xs font-medium text-blue-700">
      <span className="size-1.5 rounded-full bg-blue-500" />
      {roleLabel(name)}
    </span>
  );
}

function StatusBadge({ active }: { active: boolean }) {
  return active ? (
    <span className="inline-flex items-center gap-1.5 rounded-full bg-emerald-50 px-3 py-1 text-xs font-medium text-emerald-700">
      <span className="size-1.5 rounded-full bg-emerald-500" />
      Activo
    </span>
  ) : (
    <span className="inline-flex items-center gap-1.5 rounded-full bg-slate-100 px-3 py-1 text-xs font-medium text-slate-600">
      <span className="size-1.5 rounded-full bg-slate-400" />
      Inactivo
    </span>
  );
}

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

  function Actions({ u }: { u: User }) {
    const isSelf = me?.id === u.id;
    return (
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
    );
  }

  return (
    <div className="space-y-4 sm:space-y-6">
      <div className="flex flex-wrap items-center justify-between gap-4">
        <div>
          <h1 className="text-xl font-bold text-slate-900 sm:text-2xl">Usuarios del sistema</h1>
          <p className="text-sm text-slate-500">
            {total} {total === 1 ? "usuario registrado" : "usuarios registrados"}
          </p>
        </div>
        <Button
          asChild
          className="w-full bg-brand-700 text-white shadow-md hover:bg-brand-900 sm:w-auto"
        >
          <Link to="/users/new">
            <Plus className="size-4" />
            Nuevo usuario
          </Link>
        </Button>
      </div>

      <div className="overflow-hidden rounded-2xl border bg-white shadow-sm">
        <div className="h-1 bg-linear-to-r from-brand-700 to-sky-500" />

        <div className="p-4 sm:p-5">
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

        {usersQuery.isLoading && (
          <p className="px-6 pb-6 text-sm text-slate-500">Cargando usuarios...</p>
        )}

        {usersQuery.isError && (
          <p className="px-6 pb-6 text-sm text-red-600">{getErrorMessage(usersQuery.error)}</p>
        )}

        {users && (
          <>
            {filtered.length === 0 && (
              <p className="py-10 text-center text-sm text-slate-500">
                No se encontraron usuarios.
              </p>
            )}

            {/* Tarjetas (móvil y tableta) */}
            {filtered.length > 0 && (
              <ul className="divide-y border-t lg:hidden">
                {filtered.map((u) => (
                  <li key={u.id} className="space-y-3 p-4">
                    <div className="flex items-start justify-between gap-3">
                      <div className="flex min-w-0 items-center gap-3">
                        <UserAvatar user={u} />
                        <div className="min-w-0">
                          <p className="truncate font-semibold text-slate-900">{u.name}</p>
                          <p className="truncate text-xs text-slate-400">@{u.username}</p>
                        </div>
                      </div>
                      <Actions u={u} />
                    </div>
                    <div className="space-y-0.5 text-sm">
                      <p className="break-all text-slate-700">{u.email}</p>
                      {u.phone && <p className="text-xs text-slate-400">{u.phone}</p>}
                    </div>
                    <div className="flex flex-wrap items-center gap-2">
                      <RoleBadge name={u.role?.name} />
                      <StatusBadge active={!!u.is_active} />
                      <span className="text-xs text-slate-400">
                        {formatRegistered(u.created_at)}
                      </span>
                    </div>
                  </li>
                ))}
              </ul>
            )}

            {/* Tabla (escritorio) */}
            {filtered.length > 0 && (
              <div className="hidden lg:block">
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
                    {filtered.map((u) => (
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
                          <RoleBadge name={u.role?.name} />
                        </TableCell>
                        <TableCell>
                          <StatusBadge active={!!u.is_active} />
                        </TableCell>
                        <TableCell className="text-sm text-slate-500">
                          {formatRegistered(u.created_at)}
                        </TableCell>
                        <TableCell className="px-6">
                          <Actions u={u} />
                        </TableCell>
                      </TableRow>
                    ))}
                  </TableBody>
                </Table>
              </div>
            )}

            <div className="border-t px-4 py-3 text-xs text-slate-400 sm:px-6">
              Mostrando {filtered.length} de {total} {total === 1 ? "usuario" : "usuarios"}
            </div>
          </>
        )}
      </div>

      <DeleteUserDialog user={toDelete} onClose={() => setToDelete(null)} />
    </div>
  );
}