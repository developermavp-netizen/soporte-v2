import { api } from "@/lib/api";
import type { Role, RolePayload } from "./../roles/type";

export async function getRoles(): Promise<Role[]> {
  const { data } = await api.get<Role[]>("/roles");
  return data;
}

export async function getRole(id: number): Promise<Role> {
  const { data } = await api.get<Role>(`/roles/${id}`);
  return data;
}

export async function createRole(payload: RolePayload): Promise<Role> {
  const { data } = await api.post<Role>("/roles", payload);
  return data;
}

export async function updateRole(id: number, payload: RolePayload): Promise<Role> {
  const { data } = await api.put<Role>(`/roles/${id}`, payload);
  return data;
}

export async function deleteRole(id: number): Promise<void> {
  await api.delete(`/roles/${id}`);
}