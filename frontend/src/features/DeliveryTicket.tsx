import type { ReactNode } from "react"
import { money } from "@/lib/format"
import { WARRANTY_DAYS, describeNoWarranty, getDeliveryTerms } from "./deliveryTerms"
import { fmtDateTime, fmtDay, type DeliveryTicketData } from "./deliveryData"

function Title({ children }: { children: ReactNode }) {
  return (
    <h3 className="border-b-2 border-black pb-1 text-[10px] font-black uppercase tracking-[0.2em]">
      {children}
    </h3>
  )
}

function Pair({ label, value }: { label: string; value?: string | null }) {
  return (
    <div className="grid grid-cols-[38%_1fr] gap-2 py-0.5 text-[12px]">
      <span className="text-[10px] font-semibold uppercase tracking-wide text-slate-500">{label}</span>
      <span className="font-semibold">{value?.trim() ? value : "—"}</span>
    </div>
  )
}

function TextBox({ children }: { children: ReactNode }) {
  return (
    <div className="mt-1.5 whitespace-pre-wrap break-words border-l-4 border-black bg-slate-50 px-3 py-2 text-[12px]">
      {children}
    </div>
  )
}

export function DeliveryTicket({
  data,
  generatedAt = new Date(),
}: {
  data: DeliveryTicketData
  generatedAt?: Date
}) {
  const { device, delivery } = data
  const hasDelivery = delivery.receivedBy || delivery.deliveredAt || delivery.notes
    const terms = getDeliveryTerms(data.noWarrantyReason, data.noWarrantyNote)
  const noWarranty = data.noWarrantyReason
    ? describeNoWarranty(data.noWarrantyReason, data.noWarrantyNote)
    : null

  const warrantyText = noWarranty
    ? `${noWarranty.title} · ${noWarranty.reason}`
    : data.warrantyUntil
      ? `${WARRANTY_DAYS} días · vence ${fmtDay(data.warrantyUntil)}`
      : `${WARRANTY_DAYS} días naturales`

  return (
    <div className="mx-auto w-full max-w-[820px] bg-white font-[Arial,Helvetica,sans-serif] text-black">
      {/* Encabezado */}
      <header className="flex items-start justify-between border-b border-slate-300 pb-3">
        <div>
          <h1 className="text-[30px] font-black leading-none tracking-[0.3em]">DELUX</h1>
          <p className="mt-1 text-[10px] uppercase tracking-[0.15em] text-slate-500">
            Tecnología y Soluciones · Soporte técnico
          </p>
        </div>
        <div className="text-right">
          <p className="text-[9px] uppercase tracking-[0.2em] text-slate-500">No. de orden</p>
          <p className="text-[20px] font-black tracking-[0.12em]">{data.folio}</p>
          <p className="mt-1 text-[10px] font-bold uppercase tracking-[0.15em] text-slate-500">
            Entrega de equipo
          </p>
          <p className="text-[10px] text-slate-500">Ingreso: {fmtDateTime(data.receivedAt)}</p>
        </div>
      </header>

      {/* Cliente y dispositivo */}
      <section className="mt-5 grid grid-cols-2 gap-x-8">
        <div>
          <Title>Cliente</Title>
          <div className="mt-1.5">
            <Pair label="Nombre" value={data.customerName} />
            <Pair label="Teléfono" value={data.customerPhone} />
          </div>
        </div>
        <div>
          <Title>Dispositivo</Title>
          <div className="mt-1.5">
            <Pair label="Tipo" value={device.type} />
            <Pair
              label="Marca / Modelo"
              value={[device.brand, device.model].filter(Boolean).join(" ")}
            />
            <Pair label="No. serie" value={device.serialNumber} />
            <Pair label="Accesorios" value={device.accessories} />
          </div>
        </div>
      </section>

      {data.serviceType && (
        <section className="mt-4">
          <Title>Tipo de servicio</Title>
          <p className="mt-1.5 text-[12px] font-semibold">{data.serviceType}</p>
        </section>
      )}

            {noWarranty && (
        <section className="mt-4 break-inside-avoid rounded-lg border-2 border-black px-4 py-2.5">
          <p className="text-[12px] font-black uppercase tracking-[0.12em]">{noWarranty.title}</p>
          <p className="mt-0.5 text-[11.5px]">{noWarranty.detail}</p>
        </section>
      )}

      {data.diagnosis?.trim() && (
        <section className="mt-4 break-inside-avoid">
          <Title>Diagnóstico</Title>
          <TextBox>{data.diagnosis}</TextBox>
        </section>
      )}

      {data.solution?.trim() && (
        <section className="mt-4 break-inside-avoid">
          <Title>{data.noWarrantyReason === "no_charge" ? "Resultado del servicio" : "Solución aplicada"}</Title>
          <TextBox>{data.solution}</TextBox>
        </section>
      )}

           {data.components.length > 0 && !data.noCharge && (
        <section className="mt-4 break-inside-avoid">
          <Title>Componentes utilizados</Title>
          <table className="mt-1.5 w-full text-[12px]">
            <thead>
              <tr className="border-b border-slate-300 text-[10px] font-black uppercase tracking-wide">
                <th className="py-1 text-left">Descripción</th>
                <th className="py-1 text-right">Costo</th>
              </tr>
            </thead>
            <tbody>
              {data.components.map((c, i) => (
                <tr key={i} className="border-b border-slate-100">
                  <td className="py-1 uppercase">{c.description}</td>
                  <td className="py-1 text-right font-bold">{money(c.cost)}</td>
                </tr>
              ))}
            </tbody>
          </table>
        </section>
      )}

      {/* Pago */}
          {/* Pago */}
      <section className="mt-4 break-inside-avoid">
        <Title>Resumen de pago</Title>
        {data.noCharge ? (
          <div className="mt-1.5 rounded-lg border border-slate-300 px-4 py-3">
            <p className="text-[18px] font-black uppercase tracking-wide">Sin cobro</p>
            <p className="text-[11px] text-slate-500">
              No se realizó ningún cargo por esta entrega.
            </p>
          </div>
        ) : (
          <div className="mt-1.5 flex items-center justify-between rounded-lg border border-slate-300 px-4 py-3">
            <div>
              <p className="text-[10px] font-black uppercase tracking-wide">Total pagado</p>
              <p className="text-[11px] text-slate-500">{data.paymentMethods || "—"}</p>
            </div>
            <p className="text-[28px] font-black">{money(data.totalPaid)}</p>
          </div>
        )}
      </section>

      {/* Entrega */}
      <section className="mt-4 break-inside-avoid">
        <Title>Datos de entrega</Title>
        {hasDelivery ? (
          <div className="mt-1.5 grid grid-cols-2 gap-x-8">
            <div>
              <Pair label="Recibió" value={delivery.receivedBy} />
              <Pair label="Parentesco" value={delivery.relationship} />
              <Pair label="Identificación" value={delivery.identification} />
            </div>
            <div>
              <Pair
                label="Fecha de entrega"
                value={delivery.deliveredAt ? fmtDateTime(delivery.deliveredAt) : null}
              />
              <Pair label="Garantía" value={warrantyText} />
              <Pair label="Notas" value={delivery.notes} />
            </div>
          </div>
        ) : (
          <p className="mt-1.5 text-[12px] text-slate-500">—</p>
        )}
      </section>

      {/* Términos */}
      <section className="mt-4 break-inside-avoid rounded-lg border border-slate-300 px-4 py-3">
        <h3 className="mb-1.5 text-[10px] font-black uppercase tracking-[0.2em]">
          Términos de entrega
        </h3>
        <ol className="space-y-0.5 text-[10.5px] leading-snug">
          {terms.map((t, i) => (
            <li key={i} className="grid grid-cols-[16px_1fr]">
              <span>{i + 1}.</span>
              <span>{t}</span>
            </li>
          ))}
        </ol>
      </section>

      {/* Firmas */}
      <section className="mt-10 grid grid-cols-2 gap-x-16 break-inside-avoid text-center">
        <div className="border-t border-black pt-1">
          <p className="text-[12px] font-bold">{delivery.receivedBy || data.customerName}</p>
          <p className="text-[10px] text-slate-500">Firma de conformidad — Recibe el equipo</p>
        </div>
        <div className="border-t border-black pt-1">
          <p className="text-[12px] font-bold">Técnico responsable</p>
          <p className="text-[10px] text-slate-500">Firma Delux — Entrega el equipo</p>
        </div>
      </section>

      <footer className="mt-5 border-t border-slate-200 pt-2 text-center text-[10px] text-slate-500">
        Folio: {data.folio} · Documento generado el {fmtDateTime(generatedAt)}
      </footer>
    </div>
  )
}

export default DeliveryTicket