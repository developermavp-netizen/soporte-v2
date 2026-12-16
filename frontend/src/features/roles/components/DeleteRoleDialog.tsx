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
import { deleteRole } from "../api";
import type { Role } from "../../roles/type";

interface Props {
  role: Role | null;
  onClose: () => void;
}

export function DeleteRoleDialog({ role, onClose }: Props) {
  const queryClient = useQueryClient();

  const mutation = useMutation({
    mutationFn: (id: number) => deleteRole(id),
    onSuccess: () => {
      queryClient.invalidateQueries({ queryKey: ["roles"] });
      toast.success("Rol eliminado");
      onClose();
    },
    // Si es un rol por defecto o tiene usuarios, el backend responde 400 con mensaje en español
    onError: (error) => toast.error(getErrorMessage(error)),
  });

  return (
    <Dialog open={Boolean(role)} onOpenChange={(open) => !open && !mutation.isPending && onClose()}>
      <DialogContent className="sm:max-w-md">
        {role && (
          <>
            <DialogHeader>
              <div className="flex items-center gap-3">
                <div className="flex size-10 items-center justify-center rounded-xl bg-red-100 text-red-600">
                  <Trash2 className="size-5" />
                </div>
                <DialogTitle>¿Eliminar rol?</DialogTitle>
              </div>
              <DialogDescription className="pt-2">
                Estás a punto de eliminar el rol{" "}
                <strong className="text-slate-800">"{role.name}"</strong>. Los usuarios con este rol
                podrían perder acceso. Esta acción no se puede deshacer.
              </DialogDescription>
            </DialogHeader>
            <DialogFooter>
              <Button variant="outline" onClick={onClose} disabled={mutation.isPending}>
                Cancelar
              </Button>
              <Button
                variant="destructive"
                onClick={() => mutation.mutate(role.id)}
                disabled={mutation.isPending}
              >
                {mutation.isPending ? "Eliminando..." : "Eliminar rol"}
              </Button>
            </DialogFooter>
          </>
        )}
      </DialogContent>
    </Dialog>
  );
}