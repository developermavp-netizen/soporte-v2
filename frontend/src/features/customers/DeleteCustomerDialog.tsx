import { Trash2 } from "lucide-react"
import { Button } from "@/components/ui/button"
import {
  Dialog,
  DialogContent,
  DialogDescription,
  DialogFooter,
  DialogHeader,
  DialogTitle,
} from "@/components/ui/dialog"
import type { Customer } from "../../../src/features/customers/types"
import { fullName } from "..//orders../../customers/utils"

export default function DeleteCustomerDialog({
  customer,
  pending,
  onCancel,
  onConfirm,
}: {
  customer: Customer | null
  pending: boolean
  onCancel: () => void
  onConfirm: () => void
}) {
  return (
    <Dialog open={!!customer} onOpenChange={(open) => !open && !pending && onCancel()}>
      {/* Si showCloseButton no existe en tu versión de shadcn, quita esa prop */}
      <DialogContent showCloseButton={false} className="gap-0 overflow-hidden p-0 sm:max-w-md">
        <div className="flex items-start gap-4 bg-red-50/70 p-6">
          <span className="flex size-11 shrink-0 items-center justify-center rounded-xl bg-red-100 text-red-500">
            <Trash2 className="size-5" />
          </span>
          <DialogHeader className="gap-2 text-left">
            <DialogTitle className="text-lg font-bold text-slate-900">¿Eliminar cliente?</DialogTitle>
            <DialogDescription className="text-slate-500">
              Estás a punto de eliminar a{" "}
              <strong className="font-semibold text-slate-800">
                {customer ? fullName(customer) : ""}
              </strong>
              . Esta acción no se puede deshacer.
            </DialogDescription>
          </DialogHeader>
        </div>

        <DialogFooter className="flex-row justify-end gap-3 border-t bg-slate-50 px-6 py-4">
          <Button variant="outline" onClick={onCancel} disabled={pending} className="rounded-xl">
            Cancelar
          </Button>
          <Button
            onClick={onConfirm}
            disabled={pending}
            className="rounded-xl bg-red-500 text-white hover:bg-red-600"
          >
            {pending ? "Eliminando..." : "Eliminar cliente"}
          </Button>
        </DialogFooter>
      </DialogContent>
    </Dialog>
  )
}