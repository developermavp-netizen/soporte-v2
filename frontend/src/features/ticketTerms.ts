// Términos y condiciones compartidos por la hoja de recepción y el ticket térmico.
// Están en un archivo aparte para que Fast Refresh funcione (un archivo de
// componentes no debe exportar constantes).

export const TERMS: { text: string; strong?: boolean }[] = [
  { text: "El cliente declara que el equipo es de su propiedad y autoriza a Delux a realizar el servicio indicado." },
  { text: "Delux no se hace responsable por pérdida de datos. Se recomienda realizar respaldo previo a la entrega del equipo." },
  { text: "El equipo será retenido hasta 30 días naturales tras notificarse la conclusión del servicio. Pasado este plazo, Delux no se responsabiliza por el equipo." },
  { text: "Si el diagnóstico revela fallas adicionales, se notificará al cliente antes de proceder con la reparación." },
  { text: "El pago se realiza al momento de la entrega del equipo. No se entrega equipo sin liquidar el servicio." },
  { text: "Es obligatorio presentar el comprobante (ticket) para recoger el equipo. Sin ticket: cargo adicional de $100.00 + identificación oficial.", strong: true },
  { text: "Al firmar este documento el cliente acepta los términos anteriores y Delux queda liberado de cualquier reclamación posterior.", strong: true },
];