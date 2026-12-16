import { Navigate, Route, Routes } from "react-router-dom"
import { Toaster } from "@/components/ui/sonner"
import AppLayout from "@/components/layout/AppLayout"
import LoginPage from "@/features/auth/LoginPage"
import ProtectedRoute from "@/features/auth/ProtectedRoute"
import BrandsPage from "@/features/brands/BrandsPage"
import CustomerFormPage from "@/features/customers/CustomerFormPage"
import CustomersPage from "@/features/customers/CustomersPage"
import HomeRoute from "@/features/dashboard/HomeRoute"
import DeviceTypesPage from "@/features/device-types/DeviceTypesPage"
import OrdersPage from "@/features/orders/OrdersPage"
import OrderDetailPage from "@/features/orders/OrderDetailPage"
import NewOrderPage from "@/features/orders/new/NewOrderPage"
import RolesPage from "@/features/roles/RolesPage"
import StatusesPage from "@/features/statuses/StatusesPage"
import UsersPage from "@/features/users/UsersPage"
import UserFormPage from "@/features/users/components/UserFormPage"

export default function App() {
  return (
    <>
      <Routes>
        <Route path="/login" element={<LoginPage />} />
        <Route element={<ProtectedRoute />}>
          <Route element={<AppLayout />}>
            <Route path="/" element={<HomeRoute />} />
            <Route path="/orders" element={<OrdersPage />} />
            <Route path="/orders/new" element={<NewOrderPage />} />
            <Route path="/orders/:id" element={<OrderDetailPage />} />
            <Route path="/customers" element={<CustomersPage />} />
            <Route path="/customers/new" element={<CustomerFormPage />} />
            <Route path="/customers/:id/edit" element={<CustomerFormPage />} />
            <Route element={<ProtectedRoute roles={["ADMIN"]} />}>
              <Route path="/users" element={<UsersPage />} />
              <Route path="/users/new" element={<UserFormPage />} />
              <Route path="/users/:id/edit" element={<UserFormPage />} />
              <Route path="/devices" element={<DeviceTypesPage />} />
              <Route path="/brands" element={<BrandsPage />} />
              <Route path="/roles" element={<RolesPage />} />
              <Route path="/statuses" element={<StatusesPage />} />
            </Route>
          </Route>
        </Route>
        <Route path="*" element={<Navigate to="/" replace />} />
      </Routes>
      <Toaster position="top-right" richColors />
    </>
  )
}