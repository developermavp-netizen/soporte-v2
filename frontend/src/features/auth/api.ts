import { api } from "@/lib/api"
import type { LoginResponse, User } from "./types"

export const loginRequest = (email: string, password: string) =>
  api.post<LoginResponse>("/auth/login", { email, password }).then((r) => r.data)

export const fetchMe = () =>
  api.get<{ user: User }>("/auth/me").then((r) => r.data.user)

export const logoutRequest = () => api.post("/auth/logout")