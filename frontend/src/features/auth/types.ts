export type RoleName = "ADMIN" | "TECNICO" | "VENTAS"

export interface Role {
  id: number
  name: RoleName
}

export interface User {
  id: number
  name: string
  username: string
  email: string
  phone: string | null
  avatar: string | null
  role: Role | null
  is_active: boolean
  last_login: string | null
}

export interface LoginResponse {
  message: string
  user: User
  token: string
  token_type: string
}