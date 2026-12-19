import { useState, type ReactNode } from "react";
import { createPortal } from "react-dom";
import { TERMS } from "./ticketTerms";

/* ------------------------------------------------------------------ */
/* Tipos                                                               */
/* ------------------------------------------------------------------ */

export interface ReceptionTicketData {
  orderNumber: string; // "DXZ-102026-00001"
  internalId: number | string; // 83
  createdAt: string | Date; // fecha de recepción
  client: {
    name: string;
    phone?: string | null;
    email?: string | null;
  };
  device: {
    type?: string | null;
    brand?: string | null;
    model?: string | null;
    serialNumber?: string | null;
    accessories?: string | null;
  };
  physicalCondition?: string | null;
  serviceType?: string | null; // "Instalación de software"
  serviceDescription?: string | null;
  /** El cliente aceptó el riesgo: el servicio no tendrá garantía. */
  noWarrantyText?: string | null;}

/* ------------------------------------------------------------------ */
/* Constantes                                                          */
/* ------------------------------------------------------------------ */

const BLUE = "#1e3a9f";
const BLUE_SOFT = "#4f63c4";
const LINE = "#cfd6ff";
const GRAY = "#8a8f9c";


/* ------------------------------------------------------------------ */
/* Utilidades                                                          */
/* ------------------------------------------------------------------ */

const toDate = (d: string | Date) => (d instanceof Date ? d : new Date(d));

const formatReceptionDate = (d: string | Date) =>
  new Intl.DateTimeFormat("es-MX", {
    day: "2-digit",
    month: "2-digit",
    year: "numeric",
    hour: "2-digit",
    minute: "2-digit",
    hour12: true,
  })
    .format(toDate(d))
    .replace(/\u202f/g, " ");

const formatGeneratedDate = (d: Date) =>
  new Intl.DateTimeFormat("es-MX", {
    day: "numeric",
    month: "numeric",
    year: "numeric",
    hour: "numeric",
    minute: "2-digit",
    second: "2-digit",
    hour12: true,
  })
    .format(d)
    .replace(/\u202f/g, " ");

/* ------------------------------------------------------------------ */
/* Piezas                                                              */
/* ------------------------------------------------------------------ */

function SectionTitle({ children }: { children: ReactNode }) {
  return (
    <h3
      className="mb-1 px-2 text-[11px] font-bold uppercase tracking-[0.18em]"
      style={{ color: GRAY }}
    >
      {children}
    </h3>
  );
}

function InfoTable({ rows }: { rows: [string, string | null | undefined][] }) {
  return (
    <div className="border-2" style={{ borderColor: LINE }}>
      {rows.map(([label, value], i) => (
        <div
          key={label}
          className="grid grid-cols-[30%_1fr]"
          style={{ borderTop: i === 0 ? undefined : `2px solid ${LINE}` }}
        >
          <div
            className="px-3 py-1.5 text-[13px] font-bold"
            style={{ color: BLUE, borderRight: `2px solid ${LINE}` }}
          >
            {label}
          </div>
          <div className="min-h-[28px] px-3 py-1.5 text-[13px] text-black">
            {value?.trim() ? value : "—"}
          </div>
        </div>
      ))}
    </div>
  );
}

function TextBox({ children }: { children: ReactNode }) {
  return (
    <div
      className="min-h-[56px] border-2 border-t-0 px-3 py-2 text-[13px] text-black"
      style={{ borderColor: LINE }}
    >
      {children}
    </div>
  );
}

function SignatureBox({
  name,
  caption,
}: {
  name: string;
  caption: string;
}) {
  return (
    <div
      className="rounded-lg border-2 px-4 pb-3 pt-14 text-center"
      style={{ borderColor: LINE }}
    >
      <div className="border-t-2 pt-2" style={{ borderColor: BLUE }}>
        <p className="text-[13px] font-bold" style={{ color: BLUE }}>
          {name}
        </p>
        <p className="text-[11px]" style={{ color: "#666" }}>
          {caption}
        </p>
      </div>
    </div>
  );
}

/* ------------------------------------------------------------------ */
/* Ticket                                                              */
/* ------------------------------------------------------------------ */

export function ReceptionTicket({
  data,
  generatedAt = new Date(),
}: {
  data: ReceptionTicketData;
  generatedAt?: Date;
}) {
  const { client, device } = data;

  return (
    <div
      className="mx-auto w-full max-w-[820px] bg-white font-[Arial,Helvetica,sans-serif] text-black"
      style={{ colorAdjust: "exact", WebkitPrintColorAdjust: "exact" }}
    >
      {/* Encabezado */}
      <header
        className="grid grid-cols-[1fr_250px] overflow-hidden rounded-lg border"
        style={{ borderColor: BLUE }}
      >
        <div className="px-6 py-5">
          <h1
            className="text-[34px] font-black leading-none tracking-[0.3em]"
            style={{ color: BLUE }}
          >
            DELUX
          </h1>
          <p
            className="mt-2 text-[17px] font-bold uppercase tracking-[0.1em]"
            style={{ color: BLUE_SOFT }}
          >
            Tecnología y Soluciones
          </p>
          <p className="mt-3 text-[11px] uppercase tracking-[0.15em]">
            Servicio técnico especializado
          </p>
        </div>

        <div className="border-l px-5 py-4" style={{ borderColor: BLUE }}>
          <p
            className="border-b-[3px] pb-1 text-[14px] font-bold uppercase tracking-[0.12em]"
            style={{ color: BLUE, borderColor: BLUE }}
          >
            Recepción de equipo
          </p>
          <dl className="mt-3 space-y-1.5 text-[12px]">
            <div className="flex justify-between gap-2">
              <dt style={{ color: "#666" }}>No. Orden:</dt>
              <dd className="font-bold">{data.orderNumber}</dd>
            </div>
            <div className="flex justify-between gap-2">
              <dt style={{ color: "#666" }}>ID interno:</dt>
              <dd className="font-bold">#{data.internalId}</dd>
            </div>
            <div className="flex justify-between gap-2">
              <dt style={{ color: "#666" }}>Fecha:</dt>
              <dd className="font-bold">{formatReceptionDate(data.createdAt)}</dd>
            </div>
          </dl>
        </div>
      </header>

      {/* Cliente y dispositivo */}
      <section className="mt-4 grid grid-cols-2 items-start gap-x-3">
        <div>
          <SectionTitle>Datos del cliente</SectionTitle>
          <InfoTable
            rows={[
              ["Nombre", client.name],
              ["Teléfono", client.phone],
              ["Correo", client.email],
            ]}
          />
        </div>
        <div>
          <SectionTitle>Datos del dispositivo</SectionTitle>
          <InfoTable
            rows={[
              ["Tipo", device.type],
              ["Marca", device.brand],
              ["Modelo", device.model],
              ["No. Serie", device.serialNumber],
              ["Accesorios", device.accessories],
            ]}
          />
        </div>
      </section>

      {/* Estado físico y servicio */}
      <section className="mt-5 grid grid-cols-2 items-stretch gap-x-3">
        <div className="flex flex-col">
          <SectionTitle>Estado físico del equipo</SectionTitle>
          <div className="flex-1">
            <TextBox>{data.physicalCondition || "—"}</TextBox>
          </div>
        </div>
        <div className="flex flex-col">
          <SectionTitle>Servicio solicitado</SectionTitle>
          <div className="flex-1">
            <div
              className="h-full min-h-[56px] border-2 border-t-0 px-3 py-3 text-[13px]"
              style={{ borderColor: LINE }}
            >
              {data.serviceType && (
                <span
                  className="mb-4 ml-5 inline-block rounded-full border-[1.5px] px-3 py-0.5 text-[11px] font-bold uppercase tracking-[0.1em]"
                  style={{ color: BLUE, borderColor: BLUE }}
                >
                  {data.serviceType}
                </span>
              )}
              <p className="whitespace-pre-line text-black">
                {data.serviceDescription || "—"}
              </p>
            </div>
          </div>
        </div>
      </section>

      {/* Aviso: servicio sin garantía */}
            {data.noWarrantyText && (
        <section
          className="mt-5 break-inside-avoid rounded-lg border-2 px-4 py-3"
          style={{ borderColor: BLUE }}
        >
          <p
            className="text-[13px] font-black uppercase tracking-[0.12em]"
            style={{ color: BLUE }}
          >
            Servicio sin garantía
          </p>
          <p className="mt-1 text-[12px] text-black">{data.noWarrantyText}</p>
        </section>
      )}

      {/* Términos */}
      <section className="mt-5 break-inside-avoid">
        <SectionTitle>Términos y condiciones</SectionTitle>
        <ol className="border-2" style={{ borderColor: LINE }}>
          {TERMS.map((term, i) => (
            <li
              key={i}
              className="grid grid-cols-[26px_1fr] items-center"
              style={{ borderTop: i === 0 ? undefined : `2px solid ${LINE}` }}
            >
              <span
                className="px-2 py-1 text-center text-[11px] font-bold"
                style={{ color: BLUE, borderRight: `2px solid ${LINE}` }}
              >
                {i + 1}
              </span>
              <span
                className={`px-3 py-1 text-[11.5px] ${term.strong ? "font-bold" : ""}`}
              >
                {term.text}
              </span>
            </li>
          ))}
        </ol>
      </section>

      {/* Firmas */}
      <section className="mt-4 grid grid-cols-2 gap-x-3 break-inside-avoid">
        <SignatureBox
          name={client.name}
          caption="Firma del cliente — Entrega el equipo"
        />
        <SignatureBox
          name="Técnico responsable"
          caption="Firma Delux — Recibe el equipo"
        />
      </section>

      {/* Pie */}
      <footer
        className="mt-3 border-t-4 pt-2 text-center text-[11px]"
        style={{ borderColor: "#e6e9ff" }}
      >
        Delux Tecnología y Soluciones — Documento generado el{" "}
        {formatGeneratedDate(generatedAt)}
      </footer>
    </div>
  );
}

/* ------------------------------------------------------------------ */
/* Impresión / guardar como PDF                                        */
/* ------------------------------------------------------------------ */

/**
 * Botón que monta el ticket en un portal y abre el diálogo de impresión.
 * En el diálogo, elige "Guardar como PDF". Oculta todo lo demás de la app.
 */
export function PrintTicketButton({
  data,
  label = "Imprimir ticket",
  className = "rounded-md bg-blue-800 px-4 py-2 text-sm font-semibold text-white hover:bg-blue-900",
}: {
  data: ReceptionTicketData;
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

    // Espera a que el portal pinte antes de abrir el diálogo.
    requestAnimationFrame(() => requestAnimationFrame(() => window.print()));
  };

  return (
    <>
      <button type="button" onClick={handlePrint} className={className}>
        {label}
      </button>

      {printing &&
        createPortal(
          <div id="print-root">
            <style>{`
              #print-root { display: none; }
              @media print {
                @page { size: letter; margin: 0.45in; }
                body > *:not(#print-root) { display: none !important; }
                #print-root { display: block !important; }
                html, body { background: #fff !important; }
                * { -webkit-print-color-adjust: exact; print-color-adjust: exact; }
              }
            `}</style>
            <ReceptionTicket data={data} generatedAt={new Date()} />
          </div>,
          document.body,
        )}
    </>
  );
}

export default ReceptionTicket;