import { useState, type FormEvent } from "react";
import { useMutation, useQueryClient } from "@tanstack/react-query";
import { Check, Lock, Pencil, Plus, Save } from "lucide-react";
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
import { cn } from "@/lib/utils";
import { createDeviceType, updateDeviceType } from "../api";
import type { DeviceType, DeviceTypePayload } from "../types";
import { translateDeviceTypeError } from "../utils";

interface Props {
  open: boolean;
  /** null = crear uno nuevo */
  deviceType: DeviceType | null;
  onClose: () => void;
}

export function DeviceTypeFormDialog({ open, deviceType, onClose }: Props) {
  return (
    <Dialog open={open} onOpenChange={(next) => !next && onClose()}>
      <DialogContent className="sm:max-w-lg">
        {/* Radix desmonta el contenido al cerrar, así el formulario siempre arranca limpio */}
        <DeviceTypeForm deviceType={deviceType} onClose={onClose} />
      </DialogContent>
    </Dialog>
  );
}

function DeviceTypeForm({
  deviceType,
  onClose,
}: {
  deviceType: DeviceType | null;
  onClose: () => void;
}) {
  const isEdit = Boolean(deviceType);
  const queryClient = useQueryClient();

  const [name, setName] = useState(deviceType?.name ?? "");
  const [requiresPassword, setRequiresPassword] = useState(deviceType?.requires_password ?? false);
  const [error, setError] = useState("");

  const mutation = useMutation({
    mutationFn: (payload: DeviceTypePayload) =>
      deviceType ? updateDeviceType(deviceType.id, payload) : createDeviceType(payload),
    onSuccess: () => {
      queryClient.invalidateQueries({ queryKey: ["device-types"] });
      toast.success(isEdit ? "Tipo de dispositivo actualizado" : "Tipo de dispositivo creado");
      onClose();
    },
    onError: (err) => toast.error(translateDeviceTypeError(getErrorMessage(err))),
  });

  function handleSubmit(event: FormEvent) {
    event.preventDefault();
    const trimmed = name.trim();
    if (!trimmed) {
      setError("El nombre es obligatorio.");
      return;
    }
    if (trimmed.length > 255) {
      setError("Máximo 255 caracteres.");
      return;
    }
    setError("");
    mutation.mutate({ name: trimmed, requires_password: requiresPassword });
  }

  return (
    <form onSubmit={handleSubmit} noValidate className="space-y-5">
      <DialogHeader>
        <div className="flex items-center gap-3">
          <div className="flex size-9 items-center justify-center rounded-xl bg-brand-700 text-white">
            {isEdit ? <Pencil className="size-4" /> : <Plus className="size-4" />}
          </div>
          <DialogTitle>{isEdit ? "Editar tipo de dispositivo" : "Nuevo tipo de dispositivo"}</DialogTitle>
        </div>
        <DialogDescription className="sr-only">
          {isEdit ? "Modifica los datos del tipo de dispositivo" : "Captura los datos del nuevo tipo de dispositivo"}
        </DialogDescription>
      </DialogHeader>

      <div className="space-y-1.5">
        <Label htmlFor="device-type-name">
          Nombre <span className="text-brand-600">*</span>
        </Label>
        <Input
          id="device-type-name"
          autoFocus
          value={name}
          placeholder="Ej: Laptop, Celular, Tablet..."
          onChange={(e) => setName(e.target.value)}
        />
        {error && <p className="text-xs text-red-600">{error}</p>}
      </div>

      <div
        className={cn(
          "flex items-center gap-3 rounded-xl border p-4 transition-colors",
          requiresPassword ? "border-blue-200 bg-blue-50/60" : "bg-slate-50",
        )}
      >
        <div
          className={cn(
            "flex size-9 shrink-0 items-center justify-center rounded-lg",
            requiresPassword ? "bg-blue-100 text-brand-600" : "bg-slate-100 text-slate-400",
          )}
        >
          <Lock className="size-4" />
        </div>
        <div className="min-w-0 flex-1">
          <p className={cn("text-sm font-semibold", requiresPassword ? "text-brand-700" : "text-slate-700")}>
            Requiere contraseña
          </p>
          <p className="text-xs text-slate-400">Aplica para celulares, laptops, tablets</p>
        </div>
        <button
          type="button"
          role="switch"
          aria-checked={requiresPassword}
          aria-label="Requiere contraseña"
          onClick={() => setRequiresPassword((v) => !v)}
          className={cn(
            "relative h-6 w-11 shrink-0 rounded-full transition-colors",
            requiresPassword ? "bg-brand-600" : "bg-slate-300",
          )}
        >
          <span
            className={cn(
              "absolute left-0.5 top-0.5 size-5 rounded-full bg-white shadow transition-transform",
              requiresPassword && "translate-x-5",
            )}
          />
        </button>
      </div>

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
          {mutation.isPending ? "Guardando..." : isEdit ? "Guardar cambios" : "Crear tipo"}
        </Button>
      </div>
    </form>
  );
}