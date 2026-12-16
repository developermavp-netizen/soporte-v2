import { useEffect, useState, type ReactNode } from "react"
import { toast } from "sonner"
import { AuthContext } from "./useAuth"
import { fetchMe, loginRequest, logoutRequest } from "./api"
import { clearToken, getToken, setToken } from "@/lib/token"
import type { User } from "./types"

export function AuthProvider({ children }: { children: ReactNode }) {
  const [user, setUser] = useState<User | null>(null)
  const [loading, setLoading] = useState(() => !!getToken())

  useEffect(() => {
    if (!getToken()) return
    fetchMe()
      .then(setUser)
      .catch(() => clearToken())
      .finally(() => setLoading(false))
  }, [])

  async function login(email: string, password: string, remember: boolean) {
    const data = await loginRequest(email, password)
    setToken(data.token, remember)
    setUser(data.user)
    toast.success("Bienvenido de vuelta")
  }

  async function logout() {
    try {
      await logoutRequest()
    } catch {
      // si el token ya no sirve, igual cerramos la sesión local
    }
    clearToken()
    setUser(null)
    toast.success("Sesión cerrada")
  }

  return (
    <AuthContext.Provider value={{ user, loading, login, logout }}>
      {children}
    </AuthContext.Provider>
  )
}