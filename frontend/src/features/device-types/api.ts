import { api } from "@/lib/api";
import type { DeviceType, DeviceTypePayload } from "./types";

export async function getDeviceTypes(): Promise<DeviceType[]> {
  const { data } = await api.get<DeviceType[]>("/device-types");
  return data;
}

export async function createDeviceType(payload: DeviceTypePayload): Promise<DeviceType> {
  const { data } = await api.post<DeviceType>("/device-types", payload);
  return data;
}

export async function updateDeviceType(
  id: number,
  payload: DeviceTypePayload,
): Promise<DeviceType> {
  const { data } = await api.put<DeviceType>(`/device-types/${id}`, payload);
  return data;
}

export async function deleteDeviceType(id: number): Promise<void> {
  await api.delete(`/device-types/${id}`);
}