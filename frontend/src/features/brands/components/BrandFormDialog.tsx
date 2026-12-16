import { useState, type FormEvent } from "react";
import { useMutation, useQuery, useQueryClient } from "@tanstack/react-query";
import { Check, Pencil, Plus, Save } from "lucide-react";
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
import { getDeviceTypes } from "@/features/device-types/api";
import { getErrorMessage } from "@/lib/errors";
import { createBrand, updateBrand } from "../api";
import type { Brand, BrandPayload } from "../../brands/type";
import { translateBrandError } from "../utils";

interface Props {
  open: boolean;
  /** null = crear una nueva */
  brand: Brand | null;
  onClose: () => void;
}

export function BrandFormDialog({ open, brand, onClose }: Props) {
  return (
    <Dialog open={open} onOpenChange={(next) => !next && onClose()}>
      <DialogContent className="sm:max-w-lg">
        {/* Radix desmonta el contenido al cerrar, así el formulario siempre arranca limpio */}
        <BrandForm brand={brand} onClose={onClose} />
      </DialogContent>
    </Dialog>
  );
}

function BrandForm({ brand, onClose }: { brand: Brand | null; onClose: () => void }) {
  const isEdit = Boolean(brand);
  const queryClient = useQueryClient();

  const typesQuery = useQuery({ queryKey: ["device-types"], queryFn: getDeviceTypes });

  const [name, setName] = useState(brand?.name ?? "");
  const [typeId, setTypeId] = useState(brand ? String(brand.device_type_id) : "");
  const [errors, setErrors] = useState<{ name?: string; type?: string }>({});

  const mutation = useMutation({
    mutationFn: (payload: BrandPayload) =>
      brand ? updateBrand(brand.id, payload) : createBrand(payload),
    onSuccess: () => {
      queryClient.invalidateQueries({ queryKey: ["brands"] });
      toast.success(isEdit ? "Marca actualizada" : "Marca creada");
      onClose();
    },
    onError: (err) => toast.error(translateBrandError(getErrorMessage(err))),
  });

  function handleSubmit(event: FormEvent) {
    event.preventDefault();
    const next: { name?: string; type?: string } = {};
    if (!name.trim()) next.name = "El nombre es obligatorio.";
    if (!typeId) next.type = "Selecciona un tipo de dispositivo.";
    setErrors(next);
    if (Object.keys(next).length > 0) return;

    mutation.mutate({ name: name.trim(), device_type_id: Number(typeId) });
  }

  return (
    <form onSubmit={handleSubmit} noValidate className="space-y-5">
      <DialogHeader>
        <div className="flex items-center gap-3">
          <div className="flex size-9 items-center justify-center rounded-xl bg-brand-700 text-white">
            {isEdit ? <Pencil className="size-4" /> : <Plus className="size-4" />}
          </div>
          <DialogTitle>{isEdit ? "Editar marca" : "Nueva marca"}</DialogTitle>
        </div>
        <DialogDescription className="sr-only">
          {isEdit ? "Modifica los datos de la marca" : "Captura los datos de la nueva marca"}
        </DialogDescription>
      </DialogHeader>

      <div className="space-y-1.5">
        <Label htmlFor="brand-name">
          Nombre <span className="text-brand-600">*</span>
        </Label>
        <Input
          id="brand-name"
          autoFocus
          value={name}
          placeholder="Ej: Samsung, HP, Brother..."
          onChange={(e) => setName(e.target.value)}
        />
        {errors.name && <p className="text-xs text-red-600">{errors.name}</p>}
      </div>

      <div className="space-y-1.5">
        <Label htmlFor="brand-type">
          Tipo de dispositivo <span className="text-brand-600">*</span>
        </Label>
        <select
          id="brand-type"
          value={typeId}
          disabled={typesQuery.isLoading}
          onChange={(e) => setTypeId(e.target.value)}
          className="h-10 w-full rounded-md border border-input bg-background px-3 text-sm outline-none focus-visible:ring-2 focus-visible:ring-brand-600/40 disabled:opacity-60"
        >
          <option value="">
            {typesQuery.isLoading ? "Cargando tipos..." : "Selecciona un tipo"}
          </option>
          {typesQuery.data?.map((type) => (
            <option key={type.id} value={type.id}>
              {type.name}
            </option>
          ))}
        </select>
        {errors.type ? (
          <p className="text-xs text-red-600">{errors.type}</p>
        ) : typesQuery.isError ? (
          <p className="text-xs text-red-600">{getErrorMessage(typesQuery.error)}</p>
        ) : (
          <p className="text-xs text-slate-400">
            Una misma marca puede existir en varios tipos (por ejemplo Samsung en Celular y en Tablet).
          </p>
        )}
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
          {mutation.isPending ? "Guardando..." : isEdit ? "Guardar cambios" : "Crear marca"}
        </Button>
      </div>
    </form>
  );
}