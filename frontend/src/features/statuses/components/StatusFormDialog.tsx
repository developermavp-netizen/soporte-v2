import { useState, type FormEvent } from "react";
import { useMutation, useQueryClient } from "@tanstack/react-query";
import { AlertCircle, Check, Pencil, Save } from "lucide-react";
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
import { createStatus, updateStatus } from "../api";
import type { Status, StatusPayload } from "../types";
import {
  COLOR_SUGGESTIONS,
  DEFAULT_COLOR,
  invalidateStatusQueries,
  isHexColor,
  isProtectedCode,
  normalizeHex,
  translateStatusError,
} from "../utils";
import { StatusBadge } from "./StatusBadge";

interface Props {
  open: boolean;
  /** null = crear uno nuevo */
  status: Status | null;
  onClose: () => void;
}

export function StatusFormDialog({ open, status, onClose }: Props) {
  return (
    <Dialog open={open} onOpenChange={(next) => !next && onClose()}>
      <DialogContent className="sm:max-w-lg">
        {/* Radix desmonta el contenido al cerrar, así el formulario siempre arranca limpio */}
        <StatusForm status={status} onClose={onClose} />
      </DialogContent>
    </Dialog>
  );
}

type Errors = Partial<Record<"code" | "name" | "order" | "color", string>>;

function StatusForm({ status, onClose }: { status: Status | null; onClose: () => void }) {
  const isEdit = Boolean(status);
  const locked = status ? isProtectedCode(status.code) : false;
  const queryClient = useQueryClient();

  const [code, setCode] = useState(status?.code ?? "");
  const [sortOrder, setSortOrder] = useState(String(status?.sort_order ?? 0));
  const [name, setName] = useState(status?.name ?? "");
  const [color, setColor] = useState(status?.color ?? DEFAULT_COLOR);
  const [errors, setErrors] = useState<Errors>({});

  const mutation = useMutation({
    mutationFn: (payload: StatusPayload) =>
      status ? updateStatus(status.id, payload) : createStatus(payload),
    onSuccess: () => {
      invalidateStatusQueries(queryClient);
      toast.success(isEdit ? "Estado actualizado" : "Estado creado");
      onClose();
    },
    onError: (err) => toast.error(translateStatusError(getErrorMessage(err))),
  });

  const hex = normalizeHex(color);
  const validHex = isHexColor(hex);
  const pickerColor = validHex ? hex.toLowerCase() : DEFAULT_COLOR;

  function handleSubmit(event: FormEvent) {
    event.preventDefault();
    const next: Errors = {};

    if (!code.trim()) next.code = "El código es obligatorio.";
    if (!name.trim()) next.name = "El nombre es obligatorio.";

    const order = sortOrder.trim() === "" ? 0 : Number(sortOrder);
    if (!Number.isInteger(order)) next.order = "Debe ser un número entero.";

    if (!validHex) next.color = "Usa un color hexadecimal, por ejemplo #3b82f6.";

    setErrors(next);
    if (Object.keys(next).length > 0) return;

    mutation.mutate({
      code: code.trim().toUpperCase(),
      name: name.trim(),
      color: hex.toLowerCase(),
      sort_order: order,
    });
  }

  return (
    <form onSubmit={handleSubmit} noValidate className="space-y-5">
      <DialogHeader>
        <div className="flex items-center gap-3">
          <div className="flex size-9 items-center justify-center rounded-xl bg-brand-700 text-white">
            {isEdit ? <Pencil className="size-4" /> : <AlertCircle className="size-4" />}
          </div>
          <DialogTitle>{isEdit ? "Editar estado" : "Nuevo estado de orden"}</DialogTitle>
        </div>
        <DialogDescription className="sr-only">
          {isEdit ? "Modifica los datos del estado" : "Captura los datos del nuevo estado"}
        </DialogDescription>
      </DialogHeader>

      <div className="grid grid-cols-[1fr_9rem] gap-4">
        <div className="space-y-1.5">
          <Label htmlFor="status-code">
            Código <span className="text-brand-600">*</span>
          </Label>
          <Input
            id="status-code"
            value={code}
            disabled={locked}
            placeholder="PENDIENTE"
            className="font-mono"
            onChange={(e) => setCode(e.target.value.toUpperCase())}
          />
          {errors.code && <p className="text-xs text-red-600">{errors.code}</p>}
        </div>

        <div className="space-y-1.5">
          <Label htmlFor="status-order">Orden</Label>
          <Input
            id="status-order"
            type="number"
            step={1}
            value={sortOrder}
            onChange={(e) => setSortOrder(e.target.value)}
          />
          {errors.order && <p className="text-xs text-red-600">{errors.order}</p>}
        </div>
      </div>

      {locked ? (
        <p className="-mt-3 text-xs text-slate-400">
          Este código lo usa el sistema en sus reglas, por eso no se puede cambiar.
        </p>
      ) : isEdit ? (
        <p className="-mt-3 text-xs text-slate-400">
          Cambiar el código puede afectar pantallas y reglas que dependen de él.
        </p>
      ) : null}

      <div className="space-y-1.5">
        <Label htmlFor="status-name">
          Nombre <span className="text-brand-600">*</span>
        </Label>
        <Input
          id="status-name"
          autoFocus={!locked}
          value={name}
          placeholder="Ej: Pendiente, En proceso, Entregado..."
          onChange={(e) => setName(e.target.value)}
        />
        {errors.name && <p className="text-xs text-red-600">{errors.name}</p>}
      </div>

      <div className="space-y-2">
        <Label>Color</Label>

        <div className="flex items-center gap-3 rounded-xl border bg-slate-50 p-3">
          <label
            className="relative size-11 shrink-0 cursor-pointer overflow-hidden rounded-xl border-2 border-white shadow ring-1 ring-slate-200"
            style={{ backgroundColor: pickerColor }}
          >
            <input
              type="color"
              aria-label="Elegir color"
              value={pickerColor}
              onChange={(e) => setColor(e.target.value)}
              className="absolute inset-0 size-full cursor-pointer opacity-0"
            />
          </label>

          <Input
            value={color}
            maxLength={7}
            placeholder="#3b82f6"
            className="flex-1 bg-white font-mono"
            onChange={(e) => setColor(e.target.value)}
          />

          {isEdit && validHex && code.trim() && (
            <StatusBadge code={code.trim()} color={hex} />
          )}
        </div>

        {errors.color && <p className="text-xs text-red-600">{errors.color}</p>}

        <div className="flex items-center gap-2">
          <span className="text-xs text-slate-400">Sugerencias:</span>
          {COLOR_SUGGESTIONS.map((c) => (
            <button
              key={c}
              type="button"
              aria-label={`Usar color ${c}`}
              onClick={() => setColor(c)}
              className={cn(
                "size-7 rounded-lg transition-transform hover:scale-110",
                pickerColor === c && "ring-2 ring-brand-600 ring-offset-2",
              )}
              style={{ backgroundColor: c }}
            />
          ))}
        </div>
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
          {mutation.isPending ? "Guardando..." : isEdit ? "Guardar cambios" : "Crear estado"}
        </Button>
      </div>
    </form>
  );
}