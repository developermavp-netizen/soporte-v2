export interface Role {
  id: number;
  name: string;
  description: string | null;
  created_at?: string;
  updated_at?: string;
}

export interface RolePayload {
  name: string;
  description?: string | null;
}