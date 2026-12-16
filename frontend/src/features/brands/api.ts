import { api } from "@/lib/api";
import type { Brand, BrandPayload } from "./../brands/type";

export async function getBrands(): Promise<Brand[]> {
  const { data } = await api.get<Brand[]>("/brands");
  return data;
}

export async function createBrand(payload: BrandPayload): Promise<Brand> {
  const { data } = await api.post<Brand>("/brands", payload);
  return data;
}

export async function updateBrand(id: number, payload: BrandPayload): Promise<Brand> {
  const { data } = await api.put<Brand>(`/brands/${id}`, payload);
  return data;
}

export async function deleteBrand(id: number): Promise<void> {
  await api.delete(`/brands/${id}`);
}