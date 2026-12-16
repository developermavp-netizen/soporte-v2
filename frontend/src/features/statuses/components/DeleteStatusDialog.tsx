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
import { deleteStatus } from "../api";
import type { Status } from "../types";
import { invalidateStatusQueries } from "../utils";

interface Props {
  status: Status | null;
  onClose: () => void;
}

export function DeleteStatusDialog({ status, onClose }: Props) {
  const queryClient = useQueryClient();

  const mutation = useMutation({
    mutationFn: (id: number) => deleteStatus(id),
    onSuccess: () => {
      invalidateStatusQueries(queryClient);
      toast.success("Estado eliminado");
      onClose();
    },
    // Si hay órdenes con este estado, el backend responde 400 con mensaje en español
    onError: (error) => toast.error(getErrorMessage(error)),
  });

  return (
    <Dialog open={Boolean(status)} onOpenChange={(open) => !open && !mutation.isPending && onClose()}>
      <DialogContent className="sm:max-w-md">
        {status && (
          <>
            <DialogHeader>
              <div className="flex items-center gap-3">
                <div className="flex size-10 items-center justify-center rounded-xl bg-red-100 text-red-600">
                  <Trash2 className="size-5" />
                </div>
                <DialogTitle>¿Eliminar estado?</DialogTitle>
              </div>
              <DialogDescription className="pt-2">
                Estás a punto de eliminar <strong className="text-slate-800">"{status.name}"</strong>.
                Las órdenes con este estado podrían verse afectadas. Esta acción no se puede deshacer.
              </DialogDescription>
            </DialogHeader>
            <DialogFooter>
              <Button variant="outline" onClick={onClose} disabled={mutation.isPending}>
                Cancelar
              </Button>
              <Button
                variant="destructive"
                onClick={() => mutation.mutate(status.id)}
                disabled={mutation.isPending}
              >
                {mutation.isPending ? "Eliminando..." : "Eliminar estado"}
              </Button>
            </DialogFooter>
          </>
        )}
      </DialogContent>
    </Dialog>
  );
}