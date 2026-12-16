import { useMutation, useQueryClient } from "@tanstack/react-query";
import { Trash2 } from "lucide-react";
import { toast } from "sonner";
import { Button } from "@/components/ui/button";
import {
  Dialog,
  DialogContent,
  DialogDescription,
  DialogFooter,
  DialogHeader,
  DialogTitle,
} from "@/components/ui/dialog";
import { getErrorMessage } from "@/lib/errors";
import { deleteBrand } from "../api";
import type { Brand } from "../../brands/type";

interface Props {
  brand: Brand | null;
  onClose: () => void;
}

export function DeleteBrandDialog({ brand, onClose }: Props) {
  const queryClient = useQueryClient();

  const mutation = useMutation({
    mutationFn: (id: number) => deleteBrand(id),
    onSuccess: () => {
      queryClient.invalidateQueries({ queryKey: ["brands"] });
      toast.success("Marca eliminada");
      onClose();
    },
    // Si tiene dispositivos asociados, el backend responde 400 con mensaje en español
    onError: (error) => toast.error(getErrorMessage(error)),
  });

  return (
    <Dialog open={Boolean(brand)} onOpenChange={(open) => !open && !mutation.isPending && onClose()}>
      <DialogContent className="sm:max-w-md">
        {brand && (
          <>
            <DialogHeader>
              <div className="flex items-center gap-3">
                <div className="flex size-10 items-center justify-center rounded-xl bg-red-100 text-red-600">
                  <Trash2 className="size-5" />
                </div>
                <DialogTitle>¿Eliminar marca?</DialogTitle>
              </div>
              <DialogDescription className="pt-2">
                Estás a punto de eliminar <strong className="text-slate-800">"{brand.name}"</strong>
                {brand.device_type ? ` (${brand.device_type.name})` : ""}. Esta acción no se puede
                deshacer.
              </DialogDescription>
            </DialogHeader>
            <DialogFooter>
              <Button variant="outline" onClick={onClose} disabled={mutation.isPending}>
                Cancelar
              </Button>
              <Button
                variant="destructive"
                onClick={() => mutation.mutate(brand.id)}
                disabled={mutation.isPending}
              >
                {mutation.isPending ? "Eliminando..." : "Eliminar marca"}
              </Button>
            </DialogFooter>
          </>
        )}
      </DialogContent>
    </Dialog>
  );
}