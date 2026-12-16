import type { ReactNode } from "react"
import type { LucideIcon } from "lucide-react"

export default function SectionCard({
  icon: Icon,
  title,
  action,
  children,
}: {
  icon: LucideIcon
  title: string
  action?: ReactNode
  children: ReactNode
}) {
  return (
    <section className="overflow-hidden rounded-2xl border bg-white shadow-sm">
      <header className="flex items-center justify-between border-b px-5 py-3.5">
        <h3 className="flex items-center gap-2 text-sm font-semibold text-slate-800">
          <Icon className="size-4 text-brand-700" />
          {title}
        </h3>
        {action}
      </header>
      <div className="p-5">{children}</div>
    </section>
  )
}