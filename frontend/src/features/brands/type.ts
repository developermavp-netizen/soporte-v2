import type { DeviceType } from "@/features/device-types/types";

export interface Brand {
  id: number;
  name: string;
  device_type_id: number;
  device_type: DeviceType | null;
  created_at?: string;
  updated_at?: string;
}

export interface BrandPayload {
  name: string;
  device_type_id: number;
}