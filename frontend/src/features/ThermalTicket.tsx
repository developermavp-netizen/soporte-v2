import { useState, type ReactNode } from "react";
import { createPortal } from "react-dom";
import { TERMS } from "./ticketTerms";
import { BRANCH, PRIVACY_NOTICE } from "./ticketConfig";

/* ------------------------------------------------------------------ */
/* Tipos                                                               */
/* ------------------------------------------------------------------ */

export interface ThermalTicketData {
  folio: string; // "DXZ-102026-00001"
  internalId?: number | string;
  createdAt: string | Date;
  customerName: string;
  customerPhone?: string | null;
  device: {
    type?: string | null;
    brand?: string | null;
    model?: string | null;
    serialNumber?: string | null;
    accessories?: string | null;
  };
  physicalCondition?: string | null;
  attendedBy?: string | null; // quien recibió el equipo (opcional)
  issue?: string | null; // falla o servicio solicitado
  /** El cliente aceptó el riesgo: el servicio no tendrá garantía. */
 noWarrantyText?: string | null;
}

/* ------------------------------------------------------------------ */
/* Utilidades                                                          */
/* ------------------------------------------------------------------ */

const fmtDate = (d: string | Date) =>
  new Intl.DateTimeFormat("es-MX", {
    day: "2-digit",
    month: "2-digit",
    year: "numeric",
    hour: "2-digit",
    minute: "2-digit",
    hour12: true,
  })
    .format(d instanceof Date ? d : new Date(d))
    .replace(/\u202f/g, " ");

// Ancho imprimible típico en papel térmico de 80 mm
const PRINTABLE_MM = 72;

/* ------------------------------------------------------------------ */
/* Piezas                                                              */
/* ------------------------------------------------------------------ */

function Divider() {
  return <div className="my-2 border-t border-dashed border-black" />;
}

function Line({ label, value }: { label: string; value?: string | null }) {
  if (!value?.trim()) return null;
  return (
    <p className="break-words leading-snug">
      <span className="font-bold">{label}: </span>
      {value}
    </p>
  );
}

/* ------------------------------------------------------------------ */
/* Ticket                                                              */
/* ------------------------------------------------------------------ */

export function ThermalTicket({ data }: { data: ThermalTicketData }) {
  const { device } = data;
  const deviceName = [device.type, device.brand, device.model]
    .filter(Boolean)
    .join(" ");

  return (
    <div
      className="bg-white text-black"
      style={{
        width: `${PRINTABLE_MM}mm`,
        // Arial imprime más firme que Courier en térmicas de 203 dpi.
        // El trazo extra (text-stroke) engrosa el texto normal sin ponerlo en negritas.
        fontFamily: "Arial, Helvetica, sans-serif",
        fontSize: "12px",
        WebkitTextStroke: "0.3px #000",
        padding: "2mm 0 10mm",
      }}
    >
      {/* Empresa y sucursal */}
      <div className="text-center">
        <p className="text-[19px] font-black leading-tight tracking-[0.12em]">
          {BRANCH.name}
        </p>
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

      <p className="text-center font-bold uppercase">Recepción de equipo</p>
      <div className="mt-2">
        <Line label="Orden" value={data.folio} />
        <Line label="Fecha" value={fmtDate(data.createdAt)} />
        <Line label="Atendió" value={data.attendedBy} />
      </div>

      <Divider />

      {/* Cliente */}
      <p className="font-bold uppercase">Cliente</p>
      <Line label="Nombre" value={data.customerName} />
      <Line label="Tel" value={data.customerPhone} />

      <Divider />

      {/* Equipo */}
      <p className="font-bold uppercase">Equipo</p>
      <Line label="Equipo" value={deviceName} />
      <Line label="Serie" value={device.serialNumber} />
      <Line label="Accesorios" value={device.accessories} />
      <Line label="Estado" value={data.physicalCondition} />

      <Divider />

      {/* Falla */}
      <p className="font-bold uppercase">Falla o servicio solicitado</p>
      <p className="whitespace-pre-wrap break-words leading-snug">
        {data.issue?.trim() || "—"}
      </p>

            {data.noWarrantyText && (
        <>
          <Divider />
          <p className="text-center text-[13px] font-black uppercase">Servicio sin garantía</p>
          <p className="mt-1 leading-snug">{data.noWarrantyText}</p>
        </>
      )}

      <Divider />

      {/* Condiciones */}
      <p className="font-bold uppercase">Condiciones</p>
      <ol className="mt-1 space-y-1 text-[11px] leading-snug">
        {TERMS.map((term, i) => (
          <li
            key={i}
            className={`grid grid-cols-[14px_1fr] ${term.strong ? "font-bold" : ""}`}
          >
            <span>{i + 1}.</span>
            <span className="break-words">{term.text}</span>
          </li>
        ))}
      </ol>

      <Divider />

      <p className="text-center text-[10px] leading-snug">{PRIVACY_NOTICE}</p>

      <p className="mt-2 text-center text-[11px] font-bold">
        Conserve este comprobante
      </p>
    </div>
  );
}

/* ------------------------------------------------------------------ */
/* Botón de impresión                                                  */
/* ------------------------------------------------------------------ */

/**
 * Monta el ticket en un portal y abre el diálogo de impresión.
 * En el diálogo elige la térmica de 80 mm y desactiva "Encabezados y pies de página".
 */
export function PrintThermalTicketButton({
  data,
  label = "Ticket",
  className = "rounded-md border bg-white px-3 py-1.5 text-xs font-medium hover:bg-slate-50",
}: {
  data: ThermalTicketData;
  label?: ReactNode;
  className?: string;
}) {
  const [printing, setPrinting] = useState(false);

  const handlePrint = () => {
    setPrinting(true);

    const cleanup = () => {
      setPrinting(false);
      window.removeEventListener("afterprint", cleanup);
    };
    window.addEventListener("afterprint", cleanup);

    requestAnimationFrame(() => requestAnimationFrame(() => window.print()));
  };

  return (
    <>
      <button type="button" onClick={handlePrint} className={className}>
        {label}
      </button>

      {printing &&
        createPortal(
          <div id="thermal-print-root">
            <style>{`
              #thermal-print-root { display: none; }
              @media print {
                @page { size: 80mm auto; margin: 0; }
                body > *:not(#thermal-print-root) { display: none !important; }
                #thermal-print-root { display: block !important; margin: 0 auto; width: ${PRINTABLE_MM}mm; }
                html, body { background: #fff !important; margin: 0 !important; padding: 0 !important; }
                * { -webkit-print-color-adjust: exact; print-color-adjust: exact; }
              }
            `}</style>
            <ThermalTicket data={data} />
          </div>,
          document.body,
        )}
    </>
  );
}

export default ThermalTicket;