import { cn } from "@/lib/utils"
import { WARRANTY_OPTIONS, type WarrantyInfo, type WarrantyMode } from "../serviceTypes"
import { fieldClass, labelClass } from "./formStyles"

export default function WarrantySelector({
  mode,
  other,
  onChange,
  disabled,
}: {
  mode: WarrantyMode
  other: string
  onChange: (next: WarrantyInfo) => void
  disabled?: boolean
}) {
  const none = mode !== "full"

  return (
    <div
      className={cn(
        "space-y-2 rounded-xl border px-3 py-3",
        none ? "border-amber-300 bg-amber-50" : "bg-slate-50",
        disabled && "opacity-60"
      )}
    >
      <label className={labelClass}>Garantía</label>
      <select
        value={mode}
        disabled={disabled}
        onChange={(e) => onChange({ mode: e.target.value as WarrantyMode, other })}
        className={cn(fieldClass, "h-10")}
      >
        {WARRANTY_OPTIONS.map((o) => (
          <option key={o.mode} value={o.mode}>
            {o.label}
          </option>
        ))}
      </select>

      {mode === "other" && (
        <input
          value={other}
          disabled={disabled}
          maxLength={120}
          onChange={(e) => onChange({ mode, other: e.target.value })}
          placeholder="Motivo (se imprimirá en los tickets)"
          className={cn(fieldClass, "h-10")}
        />
      )}

      <p className="text-xs text-slate-500">
        {disabled
          ? "Elige primero un tipo de servicio."
          : none
            ? "Se imprimirá en la recepción para que el cliente lo firme, y también en la entrega."
            : "Se aplicará la garantía estándar."}
      </p>
    </div>
  )
}