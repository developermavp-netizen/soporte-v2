export interface Status {
  id: number;
  code: string;
  name: string;
  color: string | null;
  sort_order: number | null;
  created_at?: string;
  updated_at?: string;
}

export interface StatusPayload {
  code: string;
  name: string;
  color: string | null;
  sort_order: number;
}