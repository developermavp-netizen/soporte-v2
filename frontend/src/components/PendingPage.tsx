import { Construction } from "lucide-react"
import { useLocation } from "react-router-dom"

export default function PendingPage() {
  const { pathname } = useLocation()
  return (
    <div className="flex flex-col items-center justify-center gap-3 py-24 text-center text-slate-500">
      <Construction className="size-10 text-slate-300" />
      <h2 className="text-xl font-semibold text-slate-700">En construcción</h2>
      <p className="text-sm">
        La pantalla <span className="font-mono">{pathname}</span> se está reconstruyendo.
      </p>
    </div>
  )
}