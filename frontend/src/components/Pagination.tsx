import { ChevronLeft, ChevronRight, ChevronsLeft, ChevronsRight } from "lucide-react"
import { cn } from "@/lib/utils"

const base =
  "flex size-8 items-center justify-center rounded-lg border text-sm transition disabled:cursor-not-allowed disabled:opacity-40"

export default function Pagination({
  page,
  totalPages,
  onChange,
}: {
  page: number
  totalPages: number
  onChange: (page: number) => void
}) {
  const size = 5
  let from = Math.max(1, page - 2)
  const to = Math.min(totalPages, from + size - 1)
  from = Math.max(1, to - size + 1)
  const numbers = Array.from({ length: to - from + 1 }, (_, i) => from + i)

  return (
    <div className="flex items-center gap-1.5">
      <button className={cn(base, "text-slate-400")} disabled={page === 1} onClick={() => onChange(1)} aria-label="Primera página">
        <ChevronsLeft className="size-4" />
      </button>
      <button className={cn(base, "text-slate-400")} disabled={page === 1} onClick={() => onChange(page - 1)} aria-label="Página anterior">
        <ChevronLeft className="size-4" />
      </button>

      {numbers.map((n) => (
        <button
          key={n}
          onClick={() => onChange(n)}
          className={cn(
            base,
            n === page
              ? "border-brand-700 bg-brand-700 font-semibold text-white"
              : "text-slate-600 hover:bg-slate-50"
          )}
        >
          {n}
        </button>
      ))}

      <button className={cn(base, "text-slate-400")} disabled={page === totalPages} onClick={() => onChange(page + 1)} aria-label="Página siguiente">
        <ChevronRight className="size-4" />
      </button>
      <button className={cn(base, "text-slate-400")} disabled={page === totalPages} onClick={() => onChange(totalPages)} aria-label="Última página">
        <ChevronsRight className="size-4" />
      </button>
    </div>
  )
}