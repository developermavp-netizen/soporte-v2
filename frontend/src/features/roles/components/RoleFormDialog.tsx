import { useState, type FormEvent } from "react";
import { useMutation, useQueryClient } from "@tanstack/react-query";
import { Check, Pencil, Save, Shield } from "lucide-react";
import { toast } from "sonner";
import { Button } from "@/components/ui/button";
import {
  Dialog,
  DialogContent,
  DialogDescription,
  DialogHeader,
  DialogTitle,
} from "@/components/ui/dialog";
import { Input } from "@/components/ui/input";
import { Label } from "@/components/ui/label";
import { getErrorMessage } from "@/lib/errors";
import { createRole, updateRole } from "../api";
import type { Role, RolePayload } from "../../roles/type";
import { isDefaultRole, translateRoleError } from "../utils";
import { RoleBadge } from "./RoleBadge";

interface Props {
  open: boolean;
  /** null = crear uno nuevo */
  role: Role | null;
  onClose: () => void;
}

export function RoleFormDialog({ open, role, onClose }: Props) {
  return (
    <Dialog open={open} onOpenChange={(next) => !next && onClose()}>
      <DialogContent className="sm:max-w-lg">
        {/* Radix desmonta el contenido al cerrar, así el formulario siempre arranca limpio */}
        <RoleForm role={role} onClose={onClose} />
      </DialogContent>
    </Dialog>
  );
}

function RoleForm({ role, onClose }: { role: Role | null; onClose: () => void }) {
  const isEdit = Boolean(role);
  const locked = role ? isDefaultRole(role.name) : false;
  const queryClient = useQueryClient();

  const [name, setName] = useState(role?.name ?? "");
  const [description, setDescription] = useState(role?.description ?? "");
  const [error, setError] = useState("");

  const mutation = useMutation({
    mutationFn: (payload: RolePayload) =>
      role ? updateRole(role.id, payload) : createRole(payload),
    onSuccess: () => {
      queryClient.invalidateQueries({ queryKey: ["roles"] });
      // El nombre del rol viaja dentro de cada usuario
      queryClient.invalidateQueries({ queryKey: ["users"] });
      toast.success(isEdit ? "Rol actualizado" : "Rol creado");
      onClose();
    },
    onError: (err) => toast.error(translateRoleError(getErrorMessage(err))),
  });

  function handleSubmit(event: FormEvent) {
    event.preventDefault();
    const trimmed = name.trim();
    if (!trimmed) {
      setError("El nombre del rol es obligatorio.");
      return;
    }
    setError("");
    mutation.mutate({ name: trimmed, description: description.trim() || null });
  }

  return (
    <form onSubmit={handleSubmit} noValidate className="space-y-5">
      <DialogHeader>
        <div className="flex items-center gap-3">
          <div className="flex size-9 items-center justify-center rounded-xl bg-brand-700 text-white">
            {isEdit ? <Pencil className="size-4" /> : <Shield className="size-4" />}
          </div>
          <DialogTitle>{isEdit ? "Editar rol" : "Nuevo rol"}</DialogTitle>
        </div>
        <DialogDescription className="sr-only">
          {isEdit ? "Modifica los datos del rol" : "Captura los datos del nuevo rol"}
        </DialogDescription>
      </DialogHeader>

      <div className="space-y-1.5">
        <Label htmlFor="role-name">
          Nombre del rol <span className="text-brand-600">*</span>
        </Label>
        <Input
          id="role-name"
          autoFocus={!locked}
          value={name}
          disabled={locked}
          placeholder="Ej: Administrador, Técnico..."
          onChange={(e) => setName(e.target.value)}
        />
        {error ? (
          <p className="text-xs text-red-600">{error}</p>
        ) : locked ? (
          <p className="text-xs text-slate-400">
            Los roles por defecto no se pueden renombrar: el sistema depende de su nombre.
          </p>
        ) : (
          <p className="text-xs text-slate-400">
            Se recomienda usar mayúsculas: ADMIN, TECNICO, VENTAS
          </p>
        )}
      </div>

      <div className="space-y-1.5">
        <Label htmlFor="role-description">Descripción</Label>
        <textarea
          id="role-description"
          rows={2}
          value={description}
          placeholder="Qué puede hacer este rol (opcional)"
          onChange={(e) => setDescription(e.target.value)}
          className="w-full resize-none rounded-md border border-input bg-background px-3 py-2 text-sm outline-none placeholder:text-muted-foreground focus-visible:ring-2 focus-visible:ring-brand-600/40"
        />
      </div>

      {isEdit && name.trim() && (
        <div className="flex items-center gap-3 rounded-xl border bg-slate-50 px-4 py-3">
          <span className="text-sm text-slate-500">Vista previa:</span>
          <RoleBadge name={name.trim()} />
        </div>
      )}

      <div className="flex justify-end gap-3 border-t pt-4">
        <Button type="button" variant="outline" onClick={onClose} disabled={mutation.isPending}>
          Cancelar
        </Button>
        <Button
          type="submit"
          disabled={mutation.isPending}
          className="bg-brand-700 text-white shadow-md hover:bg-brand-900"
        >
          {isEdit ? <Save className="size-4" /> : <Check className="size-4" />}
          {mutation.isPending ? "Guardando..." : isEdit ? "Guardar cambios" : "Crear rol"}
        </Button>
      </div>
    </form>
  );
}