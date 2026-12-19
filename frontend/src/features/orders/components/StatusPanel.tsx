import { useState } from "react"
import { useMutation, useQuery, useQueryClient } from "@tanstack/react-query"
import { toast } from "sonner"
import { Activity, PackageX } from "lucide-react"
import { Button } from "@/components/ui/button"
import { Input } from "@/components/ui/input"
import { Label } from "@/components/ui/label"
import {
  Dialog,
  DialogContent,
  DialogDescription,
  DialogFooter,
  DialogHeader,
  DialogTitle,
} from "@/components/ui/dialog"
import { tint } from "@/lib/color"
import { getErrorMessage } from "@/lib/errors"
import { cn } from "@/lib/utils"
import SectionCard from "./SectionCard"
import { changeStatus, fetchStatuses, type ChangeStatusPayload } from "../api"
import { customerName } from "../utils"
import type { Order, Status } from "../types"

export default function StatusPanel({ order, canEdit }: { order: Order; canEdit: boolean }) {
  const qc = useQueryClient()
  const [target, setTarget] = useState<Status | null>(null)
  const [noCharge, setNoCharge] = useState(false)
  const [notes, setNotes] = useState("")
  const [cost, setCost] = useState("")
  const [method, setMethod] = useState("")
  const [receivedBy, setReceivedBy] = useState("")
  const [deliveryNotes, setDeliveryNotes] = useState("")

  const statuses = useQuery({
    queryKey: ["statuses"],
    queryFn: fetchStatuses,
    retry: false,
    staleTime: 5 * 60_000,
  })

  const list = statuses.data?.length
    ? [...statuses.data].sort((a, b) => (a.sort_order ?? 0) - (b.sort_order ?? 0))
    : order.status
      ? [order.status]
      : []

  const doneStatus = list.find((s) => s.code === "TERMINADO")

  const mutation = useMutation({
    mutationFn: (payload: ChangeStatusPayload) => changeStatus(order.id, payload),
    onSuccess: () => {
      toast.success(noCharge ? "Equipo entregado sin reparar" : "Estado actualizado")
      setTarget(null)
      setNoCharge(false)
      qc.invalidateQueries({ queryKey: ["order"] })
      qc.invalidateQueries({ queryKey: ["orders"] })
      qc.invalidateQueries({ queryKey: ["dashboard"] })
    },
    onError: (e) => toast.error(getErrorMessage(e)),
  })

  function pick(s: Status) {
    if (!canEdit || s.code === order.status?.code) return
    setNoCharge(false)
    setNotes("")
    setCost(Number(order.estimated_cost) > 0 ? String(order.estimated_cost) : "")
    setMethod("")
    setReceivedBy(customerName(order))
    setDeliveryNotes("")
    setTarget(s)
  }

  // Entrega sin reparar: se termina la orden con costo $0 (sin cobro y sin garantía)
  function startNoRepair() {
    if (!canEdit || !doneStatus) return
    setNoCharge(true)
    setNotes("No se pudo reparar. Entrega sin cobro.")
    setCost("0")
    setMethod("Sin cobro")
    setReceivedBy(customerName(order))
    setDeliveryNotes("Equipo entregado sin reparar")
    setTarget(doneStatus)
  }

  function close() {
    setTarget(null)
    setNoCharge(false)
  }

  const isDone = target?.code === "TERMINADO"
  const missingSolution = isDone && !order.solution?.trim()
  const zeroCost = isDone && !noCharge && cost !== "" && Number(cost) === 0
  const valid =
    !missingSolution &&
    (!isDone ||
      (cost !== "" && Number(cost) >= 0 && method.trim() !== "" && receivedBy.trim() !== ""))

  function submit() {
    if (!target) return
    const payload: ChangeStatusPayload = {
      status_code: target.code,
      notes: notes.trim() || undefined,
    }
    if (isDone) {
      payload.service_cost = noCharge ? 0 : Number(cost)
      payload.payment_method = noCharge ? "Sin cobro" : method.trim()
      payload.received_by = receivedBy.trim()
      payload.delivery_notes = deliveryNotes.trim() || undefined
    }
    mutation.mutate(payload)
  }

  const showNoRepair = canEdit && !!doneStatus && order.status?.code !== "TERMINADO"

  return (
    <>
      <SectionCard icon={Activity} title="Estado de la orden">
        <div className="space-y-2">
          {list.map((s) => {
            const current = s.code === order.status?.code
            return (
              <button
                key={s.code}
                disabled={!canEdit && !current}
                onClick={() => pick(s)}
                className={cn(
                  "flex w-full items-center gap-3 rounded-lg border px-4 py-2.5 text-left text-sm font-medium transition",
                  current
                    ? "border-brand-700 bg-brand-700 text-white"
                    : "bg-white text-slate-700 hover:bg-slate-50 disabled:opacity-50"
                )}
              >
                <span
                  className="size-2 rounded-full"
                  style={{ backgroundColor: current ? "white" : tint(s.color).base }}
                />
                {s.name}
              </button>
            )
          })}
        </div>

        {showNoRepair && (
          <div className="mt-4 border-t pt-4">
            <button
              type="button"
              onClick={startNoRepair}
              className="flex w-full items-center justify-center gap-2 rounded-lg border border-dashed border-amber-400 bg-amber-50 px-4 py-2.5 text-sm font-medium text-amber-800 transition hover:bg-amber-100"
            >
              <PackageX className="size-4" />
              Entregar sin reparar
            </button>
            <p className="mt-2 text-xs text-slate-500">
              Para cuando no hubo solución: se entrega sin cobro y sin garantía.
            </p>
          </div>
        )}
      </SectionCard>

      <Dialog open={!!target} onOpenChange={(o) => !o && close()}>
        <DialogContent>
          <DialogHeader>
            <DialogTitle>
              {noCharge ? "Entregar sin reparar" : `Cambiar estado a ${target?.name}`}
            </DialogTitle>
            <DialogDescription>Orden {order.folio}</DialogDescription>
          </DialogHeader>

          <div className="space-y-4">
            {missingSolution && (
              <p className="rounded-lg border border-amber-200 bg-amber-50 p-3 text-sm text-amber-800">
                {noCharge
                  ? 'Primero guarda en "Solución" el motivo, por ejemplo: "No se pudo reparar: ...". El sistema lo exige para terminar la orden.'
                  : 'Para terminar la orden primero agrega la solución en la sección "Agregar solución".'}
              </p>
            )}

            {noCharge && (
              <div className="rounded-lg border border-blue-200 bg-blue-50 p-3 text-sm text-blue-900">
                <p className="font-semibold">Se registrará así:</p>
                <ul className="mt-1 list-inside list-disc space-y-0.5">
                  <li>Costo del servicio: $0.00 (sin cobro)</li>
                  <li>Sin garantía</li>
                  <li>La orden pasa a Terminado y queda solo para consulta</li>
                </ul>
              </div>
            )}

            {isDone && (
              <>
                {!noCharge && (
                  <>
                    <div className="space-y-2">
                      <Label htmlFor="cost">Costo del servicio</Label>
                      <Input
                        id="cost"
                        type="number"
                        min="0"
                        step="0.01"
                        value={cost}
                        onChange={(e) => setCost(e.target.value)}
                      />
                      {zeroCost && (
                        <p className="text-xs text-amber-700">
                          Con costo $0 la entrega se considera sin cobro y sin garantía.
                        </p>
                      )}
                    </div>
                    <div className="space-y-2">
                      <Label htmlFor="method">Método de pago</Label>
                      <Input
                        id="method"
                        list="payment-methods"
                        value={method}
                        onChange={(e) => setMethod(e.target.value)}
                        placeholder="Efectivo, tarjeta..."
                      />
                      <datalist id="payment-methods">
                        <option value="Efectivo" />
                        <option value="Tarjeta" />
                        <option value="Transferencia" />
                      </datalist>
                    </div>
                  </>
                )}
                <div className="space-y-2">
                  <Label htmlFor="received">Quién recibe el equipo</Label>
                  <Input
                    id="received"
                    value={receivedBy}
                    onChange={(e) => setReceivedBy(e.target.value)}
                  />
                </div>
                <div className="space-y-2">
                  <Label htmlFor="dnotes">Notas de entrega (opcional)</Label>
                  <Input
                    id="dnotes"
                    value={deliveryNotes}
                    onChange={(e) => setDeliveryNotes(e.target.value)}
                  />
                </div>
              </>
            )}

            <div className="space-y-2">
              <Label htmlFor="notes">Notas del cambio (opcional)</Label>
              <textarea
                id="notes"
                rows={2}
                value={notes}
                onChange={(e) => setNotes(e.target.value)}
                className="w-full resize-none rounded-lg border bg-white p-3 text-sm outline-none focus:border-brand-600"
              />
            </div>
          </div>

          <DialogFooter>
            <Button variant="outline" onClick={close}>
              Cancelar
            </Button>
            <Button
              disabled={!valid || mutation.isPending}
              onClick={submit}
              className="bg-brand-700 hover:bg-brand-600"
            >
              {mutation.isPending ? "Guardando..." : "Confirmar"}
            </Button>
          </DialogFooter>
        </DialogContent>
      </Dialog>
    </>
  )
}