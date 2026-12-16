export interface DeviceType {
  id: number;
  name: string;
  requires_password: boolean;
  created_at?: string;
  updated_at?: string;
}

export interface DeviceTypePayload {
  name: string;
  requires_password: boolean;
}