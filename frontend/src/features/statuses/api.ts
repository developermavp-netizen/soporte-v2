import { api } from "@/lib/api";
import type { Status, StatusPayload } from "./types";

export async function getStatuses(): Promise<Status[]> {
  const { data } = await api.get<Status[]>("/statuses");
  return data;
}

export async function createStatus(payload: StatusPayload): Promise<Status> {
  const { data } = await api.post<Status>("/statuses", payload);
  return data;
}

export async function updateStatus(id: number, payload: StatusPayload): Promise<Status> {
  const { data } = await api.put<Status>(`/statuses/${id}`, payload);
  return data;
}

export async function deleteStatus(id: number): Promise<void> {
  await api.delete(`/statuses/${id}`);
}