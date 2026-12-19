import { money } from "@/lib/format"
import { BRANCH, PRIVACY_NOTICE } from "./ticketConfig"
import { WARRANTY_DAYS, describeNoWarranty, getDeliveryTerms } from "./deliveryTerms"
import { fmtDateTime, fmtDay, type DeliveryTicketData } from "./deliveryData"

// Ancho imprimible típico en papel térmico de 80 mm
export const PRINTABLE_MM = 72

function Divider() {
  return <div className="my-2 border-t border-dashed border-black" />
}

function Line({ label, value }: { label: string; value?: string | null }) {
  if (!value?.trim()) return null
  return (
    <p className="break-words leading-snug">
      <span className="font-bold">{label}: </span>
      {value}
    </p>
  )
}

export function ThermalDeliveryTicket({ data }: { data: DeliveryTicketData }) {
  const { device, delivery } = data
  const deviceName = [device.type, device.brand, device.model].filter(Boolean).join(" ")
  const terms = getDeliveryTerms(data.noWarrantyReason, data.noWarrantyNote)
  const noWarranty = data.noWarrantyReason
    ? describeNoWarranty(data.noWarrantyReason, data.noWarrantyNote)
    : null
  return (
    <div
      className="bg-white text-black"
      style={{
        width: `${PRINTABLE_MM}mm`,
        fontFamily: "Arial, Helvetica, sans-serif",
        fontSize: "12px",
        WebkitTextStroke: "0.3px #000",
        padding: "2mm 0 10mm",
      }}
    >
      <div className="text-center">
        <p className="text-[19px] font-black leading-tight tracking-[0.12em]">{BRANCH.name}</p>
        <p className="mt-0.5 text-[13px] font-bold uppercase">{BRANCH.branch}</p>
        <div className="mt-1 text-[11px] leading-snug">
          {BRANCH.addressLines.map((line) => (
            <p key={line}>{line}</p>
          ))}
          {BRANCH.phone && <p>Tel. {BRANCH.phone}</p>}
          {BRANCH.hours && <p>{BRANCH.hours}</p>}
        </div>
        <p className="mt-1.5 text-[12px] font-bold italic">{BRANCH.tagline}</p>
      </div>

      <Divider />

      <p className="text-center font-bold uppercase">Entrega de equipo</p>
      <div className="mt-2">
        <Line label="Orden" value={data.folio} />
        <Line label="Ingreso" value={fmtDateTime(data.receivedAt)} />
        <Line
          label="Entrega"
          value={delivery.deliveredAt ? fmtDateTime(delivery.deliveredAt) : null}
        />
      </div>

      <Divider />

      <p className="font-bold uppercase">Cliente</p>
      <Line label="Nombre" value={data.customerName} />
      <Line label="Tel" value={data.customerPhone} />

      <Divider />

      <p className="font-bold uppercase">Equipo</p>
      <Line label="Equipo" value={deviceName} />
      <Line label="Serie" value={device.serialNumber} />
      <Line label="Servicio" value={data.serviceType} />

      {data.solution?.trim() && (
        <>
          <Divider />
          <p className="font-bold uppercase">
            {data.noWarrantyReason === "no_charge" ? "Resultado del servicio" : "Solución aplicada"}
          </p>
          <p className="whitespace-pre-wrap break-words leading-snug">{data.solution}</p>
        </>
      )}

      <Divider />
      {data.noCharge ? (
        <>
          <p className="font-bold uppercase">Pago</p>
          <p className="text-[17px] font-black uppercase">Sin cobro</p>
          <p className="leading-snug">No se realizó ningún cargo por esta entrega.</p>
        </>
      ) : (
        <>
          <div className="flex items-baseline justify-between">
            <p className="font-bold uppercase">Total pagado</p>
            <p className="text-[17px] font-black">{money(data.totalPaid)}</p>
          </div>
          <Line label="Método" value={data.paymentMethods} />
        </>
      )}
      <Line label="Método" value={data.paymentMethods} />

      <Divider />

      <p className="font-bold uppercase">Garantía</p>
           {noWarranty ? (
        <p className="leading-snug">
          <span className="font-black">{noWarranty.title}.</span> {noWarranty.detail}
        </p>
      ) : (
        <p className="leading-snug">
          {WARRANTY_DAYS} días naturales
          {data.warrantyUntil ? `. Vence: ${fmtDay(data.warrantyUntil)}` : ""}
        </p>
      )}
      <Line label="Recibió" value={delivery.receivedBy} />

      <Divider />

      <p className="font-bold uppercase">Condiciones</p>
      <ol className="mt-1 space-y-1 text-[11px] leading-snug">
        {terms.map((t, i) => (
          <li key={i} className="grid grid-cols-[14px_1fr]">
            <span>{i + 1}.</span>
            <span className="break-words">{t}</span>
          </li>
        ))}
      </ol>

      <div className="mt-8 border-t border-black pt-1 text-center text-[11px]">
        Firma de conformidad
      </div>

      <Divider />

      <p className="text-center text-[10px] leading-snug">{PRIVACY_NOTICE}</p>
      <p className="mt-2 text-center text-[11px] font-bold">Conserve este comprobante</p>
    </div>
  )
}

export default ThermalDeliveryTicket