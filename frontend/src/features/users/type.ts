import type { Role } from "../roles/type";

export interface User {
  id: number;
  name: string;
  username: string;
  email: string;
  phone: string | null;
  avatar: string | null;
  role_id: number;
  role: Role | null;
  is_active: boolean;
  last_login: string | null;
  created_at: string;
  updated_at: string;
}

export interface UserPayload {
  name: string;
  username: string;
  email: string;
  phone: string | null;
  role_id: number;
  is_active: boolean;
  password?: string;
}