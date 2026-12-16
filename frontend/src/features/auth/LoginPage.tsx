import { useState, type FormEvent, type KeyboardEvent } from "react"
import { Navigate } from "react-router-dom"
import { Eye, EyeOff, Lock, Mail, MessageCircle, TriangleAlert } from "lucide-react"
import { Input } from "@/components/ui/input"
import { Label } from "@/components/ui/label"
import { Button } from "@/components/ui/button"
import { getErrorMessage } from "@/lib/errors"
import { useAuth } from "./useAuth"
import logo from "@/assets/logo.jpeg"

export default function LoginPage() {
  const { user, login } = useAuth()
  const [email, setEmail] = useState("")
  const [password, setPassword] = useState("")
  const [showPassword, setShowPassword] = useState(false)
  const [remember, setRemember] = useState(true)
  const [caps, setCaps] = useState(false)
  const [error, setError] = useState("")
  const [submitting, setSubmitting] = useState(false)

  if (user) return <Navigate to="/" replace />

  const checkCaps = (e: KeyboardEvent<HTMLInputElement>) =>
    setCaps(e.getModifierState("CapsLock"))

  async function onSubmit(e: FormEvent) {
    e.preventDefault()
    setError("")
    setSubmitting(true)
    try {
      await login(email, password, remember)
    } catch (err) {
      setError(getErrorMessage(err))
    } finally {
      setSubmitting(false)
    }
  }

  return (
    <div className="flex min-h-screen">
      <aside className="hidden w-[45%] flex-col bg-linear-to-b from-[#1a3d9e] to-[#0b1a5c] p-14 text-white lg:flex">
        <img
          src={logo}
          alt="Delux Tecnología y Soluciones"
          className="size-[200px] rounded-2xl object-cover shadow-xl"
        />
        <div className="my-auto space-y-6">
          <h1 className="text-5xl font-bold leading-tight">
            Sistema de
            <br />
            <span className="text-sky-300">Soporte Técnico</span>
          </h1>
          <p className="max-w-sm text-lg text-white/70">
            Gestiona órdenes de servicio, clientes y dispositivos desde un solo
            lugar.
          </p>
        </div>
      </aside>

      <main className="flex flex-1 flex-col items-center justify-center bg-slate-100 p-6">
        <div className="w-full max-w-[525px] space-y-8">
          <img
            src={logo}
            alt="Delux Tecnología y Soluciones"
            className="size-20 rounded-xl object-cover shadow-md lg:hidden"
          />

          <div className="space-y-2">
            <h2 className="text-4xl font-bold text-slate-900">Bienvenido</h2>
            <p className="text-slate-500">Inicia sesión para acceder al sistema</p>
          </div>

          <form onSubmit={onSubmit} className="space-y-5">
            <div className="space-y-2">
              <Label htmlFor="email">Correo electrónico</Label>
              <div className="relative">
                <Mail className="absolute left-4 top-1/2 size-4 -translate-y-1/2 text-slate-400" />
                <Input
                  id="email"
                  type="email"
                  placeholder="usuario@delux.com"
                  value={email}
                  onChange={(e) => setEmail(e.target.value)}
                  required
                  autoFocus
                  className="h-14 rounded-xl bg-white pl-11"
                />
              </div>
            </div>

            <div className="space-y-2">
              <Label htmlFor="password">Contraseña</Label>
              <div className="relative">
                <Lock className="absolute left-4 top-1/2 size-4 -translate-y-1/2 text-slate-400" />
                <Input
                  id="password"
                  type={showPassword ? "text" : "password"}
                  value={password}
                  onChange={(e) => setPassword(e.target.value)}
                  onKeyDown={checkCaps}
                  onKeyUp={checkCaps}
                  onBlur={() => setCaps(false)}
                  required
                  className="h-14 rounded-xl bg-white pl-11 pr-12"
                />
                <button
                  type="button"
                  onClick={() => setShowPassword((v) => !v)}
                  className="absolute right-4 top-1/2 -translate-y-1/2 text-slate-400 hover:text-slate-600"
                  aria-label={showPassword ? "Ocultar contraseña" : "Mostrar contraseña"}
                >
                  {showPassword ? <EyeOff className="size-5" /> : <Eye className="size-5" />}
                </button>
              </div>
              {caps && (
                <p className="flex items-center gap-2 text-sm text-amber-600">
                  <TriangleAlert className="size-4" />
                  Bloq Mayús está activado
                </p>
              )}
            </div>

            <label className="flex select-none items-center gap-2 text-sm text-slate-600">
              <input
                type="checkbox"
                checked={remember}
                onChange={(e) => setRemember(e.target.checked)}
                className="size-4 accent-brand-700"
              />
              Mantener la sesión iniciada
            </label>

            {error && <p className="text-sm text-red-600">{error}</p>}

            <Button
              type="submit"
              disabled={submitting}
              className="h-14 w-full rounded-xl bg-linear-to-r from-brand-700 to-brand-900 text-base font-semibold shadow-lg hover:opacity-90"
            >
              {submitting ? "Entrando..." : "Iniciar sesión"}
            </Button>
          </form>

          <div className="flex items-center gap-4 rounded-xl border border-blue-100 bg-blue-50/60 p-5">
            <MessageCircle className="size-6 text-violet-400" />
            <div>
              <p className="font-medium text-brand-700">¿No tienes cuenta?</p>
              <p className="text-sm text-slate-500">
                Contacta al administrador para solicitar acceso
              </p>
            </div>
          </div>

          <p className="text-center text-sm text-slate-400">
            © {new Date().getFullYear()} Delux Tecnología &amp; Soluciones
          </p>
        </div>
      </main>
    </div>
  )
}