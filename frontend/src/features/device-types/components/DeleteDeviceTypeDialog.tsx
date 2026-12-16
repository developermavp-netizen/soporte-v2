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
import { deleteDeviceType } from "../api";
import type { DeviceType } from "../types";

interface Props {
  deviceType: DeviceType | null;
  onClose: () => void;
}

export function DeleteDeviceTypeDialog({ deviceType, onClose }: Props) {
  const queryClient = useQueryClient();

  const mutation = useMutation({
    mutationFn: (id: number) => deleteDeviceType(id),
    onSuccess: () => {
      queryClient.invalidateQueries({ queryKey: ["device-types"] });
      toast.success("Tipo de dispositivo eliminado");
      onClose();
    },
    // Si tiene marcas asociadas, el backend responde 400 con un mensaje en español
    onError: (error) => toast.error(getErrorMessage(error)),
  });

  return (
    <Dialog
      open={Boolean(deviceType)}
      onOpenChange={(open) => !open && !mutation.isPending && onClose()}
    >
      <DialogContent className="sm:max-w-md">
        {deviceType && (
          <>
            <DialogHeader>
              <div className="flex items-center gap-3">
                <div className="flex size-10 items-center justify-center rounded-xl bg-red-100 text-red-600">
                  <Trash2 className="size-5" />
                </div>
                <DialogTitle>¿Eliminar tipo de dispositivo?</DialogTitle>
              </div>
              <DialogDescription className="pt-2">
                Estás a punto de eliminar{" "}
                <strong className="text-slate-800">"{deviceType.name}"</strong>. Esta acción no se puede
                deshacer.
              </DialogDescription>
            </DialogHeader>
            <DialogFooter>
              <Button variant="outline" onClick={onClose} disabled={mutation.isPending}>
                Cancelar
              </Button>
              <Button
                variant="destructive"
                onClick={() => mutation.mutate(deviceType.id)}
                disabled={mutation.isPending}
              >
                {mutation.isPending ? "Eliminando..." : "Eliminar"}
              </Button>
            </DialogFooter>
          </>
        )}
      </DialogContent>
    </Dialog>
  );
}