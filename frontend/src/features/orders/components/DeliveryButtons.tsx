import { useMemo, useState } from "react"
import { createPortal } from "react-dom"
import { FileCheck2, Receipt } from "lucide-react"
import DeliveryTicket from "../../DeliveryTicket"
import ThermalDeliveryTicket, { PRINTABLE_MM } from "../../ThermalDeliveryTicket"
import { buildDeliveryData, type DeliverySource } from "../../deliveryData"

type Mode = "letter" | "thermal"

const btnClass =
  "flex items-center gap-1.5 rounded-lg border bg-white px-3 py-1.5 text-xs font-medium text-slate-700 hover:bg-slate-50"

export default function DeliveryButtons({ order }: { order: DeliverySource }) {
  const [mode, setMode] = useState<Mode | null>(null)
  const data = useMemo(() => buildDeliveryData(order), [order])

  function print(next: Mode) {
    setMode(next)
    const cleanup = () => {
      setMode(null)
      window.removeEventListener("afterprint", cleanup)
    }
    window.addEventListener("afterprint", cleanup)
    requestAnimationFrame(() => requestAnimationFrame(() => window.print()))
  }

  const pageCss =
    mode === "thermal"
      ? `@page { size: 80mm auto; margin: 0; }
         #delivery-print-root { display: block !important; margin: 0 auto; width: ${PRINTABLE_MM}mm; }`
      : `@page { size: letter; margin: 0.45in; }
         #delivery-print-root { display: block !important; }`

  return (
    <>
      <button type="button" onClick={() => print("letter")} className={btnClass}>
        <FileCheck2 className="size-3.5" />
        Entrega
      </button>
      <button type="button" onClick={() => print("thermal")} className={btnClass}>
        <Receipt className="size-3.5" />
        Entrega térmico
      </button>

      {mode &&
        createPortal(
          <div id="delivery-print-root">
            <style>{`
              #delivery-print-root { display: none; }
              @media print {
                ${pageCss}
                body > *:not(#delivery-print-root) { display: none !important; }
                html, body { background: #fff !important; margin: 0 !important; padding: 0 !important; }
                * { -webkit-print-color-adjust: exact; print-color-adjust: exact; }
              }
            `}</style>
            {mode === "thermal" ? (
              <ThermalDeliveryTicket data={data} />
            ) : (
              <DeliveryTicket data={data} generatedAt={new Date()} />
            )}
          </div>,
          document.body,
        )}
    </>
  )
}