import { useMutation, useQuery, useQueryClient } from "@tanstack/react-query";
import { ArrowLeft } from "lucide-react";
import { useNavigate, useParams } from "react-router-dom";
import { toast } from "sonner";
import { Button } from "@/components/ui/button";
import { useAuth } from "@/features/auth/useAuth";
import { getRoles } from "@/features/roles/api";
import { getErrorMessage } from "@/lib/errors";
import { createUser, getUser, updateUser } from "./../api";
import { UserForm } from "./components/../UserForm";
import type { UserPayload } from "./../type";
import { translateUserError } from "./../utils";

export default function UserFormPage() {
  const { id } = useParams();
  const isEdit = Boolean(id);
  const userId = Number(id);

  const navigate = useNavigate();
  const queryClient = useQueryClient();
  const { user: me } = useAuth();

  const rolesQuery = useQuery({ queryKey: ["roles"], queryFn: getRoles });
  const userQuery = useQuery({
    queryKey: ["user", userId],
    queryFn: () => getUser(userId),
    enabled: isEdit,
  });

  const mutation = useMutation({
    mutationFn: (payload: UserPayload) =>
      isEdit ? updateUser(userId, payload) : createUser(payload),
    onSuccess: () => {
      queryClient.invalidateQueries({ queryKey: ["users"] });
      if (isEdit) queryClient.invalidateQueries({ queryKey: ["user", userId] });
      toast.success(isEdit ? "Usuario actualizado" : "Usuario creado");
      navigate("/users");
    },
    onError: (error) => toast.error(translateUserError(getErrorMessage(error))),
  });

  const loading = rolesQuery.isLoading || (isEdit && userQuery.isLoading);
  const failed = rolesQuery.isError || (isEdit && userQuery.isError);

  return (
    <div className="mx-auto w-full max-w-3xl space-y-6">
      <div className="flex items-start gap-4">
        <Button
          variant="outline"
          size="icon"
          onClick={() => navigate("/users")}
          aria-label="Volver"
          className="rounded-xl"
        >
          <ArrowLeft className="size-4" />
        </Button>
        <div>
          <h1 className="text-xl font-bold text-slate-900">
            {isEdit ? "Editar usuario" : "Nuevo usuario"}
          </h1>
          <p className="text-sm text-slate-500">
            {isEdit ? "Modifica los datos del usuario" : "Completa los datos para crear el usuario"}
          </p>
        </div>
      </div>

      <div className="rounded-2xl border bg-white p-6 shadow-sm sm:p-8">
        {loading && <p className="text-sm text-slate-500">Cargando...</p>}

        {failed && (
          <p className="text-sm text-red-600">
            {getErrorMessage(userQuery.error ?? rolesQuery.error)}
          </p>
        )}

        {!loading && !failed && rolesQuery.data && (!isEdit || userQuery.data) && (
          <UserForm
            key={userQuery.data?.id ?? "new"}
            user={userQuery.data}
            roles={rolesQuery.data}
            isSelf={isEdit && me?.id === userQuery.data?.id}
            submitting={mutation.isPending}
            onSubmit={(payload) => mutation.mutate(payload)}
            onCancel={() => navigate("/users")}
          />
        )}
      </div>
    </div>
  );
}