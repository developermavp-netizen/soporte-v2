import { useState, type FormEvent, type ReactNode } from "react";
import { Eye, EyeOff } from "lucide-react";
import { Button } from "@/components/ui/button";
import { Input } from "@/components/ui/input";
import { Label } from "@/components/ui/label";
import type { Role } from "@/features/roles/type";
import type { User, UserPayload } from "../../users/type";
import { suggestUsername } from "../utils";

interface Props {
  user?: User;
  roles: Role[];
  isSelf: boolean;
  submitting: boolean;
  onSubmit: (payload: UserPayload) => void;
  onCancel: () => void;
}

type Errors = Partial<Record<"name" | "username" | "email" | "role" | "password" | "confirm", string>>;

const SELECT_CLASS =
  "h-10 w-full rounded-md border border-input bg-background px-3 text-sm outline-none focus-visible:ring-2 focus-visible:ring-brand-600/40 disabled:cursor-not-allowed disabled:opacity-60";

function Field({
  label,
  htmlFor,
  error,
  hint,
  children,
}: {
  label: string;
  htmlFor: string;
  error?: string;
  hint?: string;
  children: ReactNode;
}) {
  return (
    <div className="space-y-1.5">
      <Label htmlFor={htmlFor}>{label}</Label>
      {children}
      {error ? (
        <p className="text-xs text-red-600">{error}</p>
      ) : hint ? (
        <p className="text-xs text-slate-400">{hint}</p>
      ) : null}
    </div>
  );
}

export function UserForm({ user, roles, isSelf, submitting, onSubmit, onCancel }: Props) {
  const isEdit = Boolean(user);

  const [name, setName] = useState(user?.name ?? "");
  const [username, setUsername] = useState(user?.username ?? "");
  const [usernameTouched, setUsernameTouched] = useState(isEdit);
  const [email, setEmail] = useState(user?.email ?? "");
  const [phone, setPhone] = useState(user?.phone ?? "");
  const [roleId, setRoleId] = useState(user ? String(user.role_id ?? user.role?.id ?? "") : "");
  const [active, setActive] = useState(user ? (user.is_active ? "1" : "0") : "1");
  const [password, setPassword] = useState("");
  const [confirm, setConfirm] = useState("");
  const [showPassword, setShowPassword] = useState(false);
  const [errors, setErrors] = useState<Errors>({});

  function handleNameChange(value: string) {
    setName(value);
    if (!usernameTouched) setUsername(suggestUsername(value));
  }

  function validate(): Errors {
    const next: Errors = {};
    if (!name.trim()) next.name = "El nombre es obligatorio.";
    if (!username.trim()) next.username = "El usuario es obligatorio.";
    else if (!/^[A-Za-z0-9_-]+$/.test(username.trim())) {
      next.username = "Solo letras, números, guion y guion bajo.";
    }
    if (!email.trim()) next.email = "El correo es obligatorio.";
    else if (!/^\S+@\S+\.\S+$/.test(email.trim())) next.email = "Correo no válido.";
    if (!roleId) next.role = "Selecciona un rol.";

    const needsPassword = !isEdit || password.length > 0 || confirm.length > 0;
    if (needsPassword) {
      if (password.length < 8) next.password = "Mínimo 8 caracteres.";
      if (confirm !== password) next.confirm = "Las contraseñas no coinciden.";
    }
    return next;
  }

  function handleSubmit(event: FormEvent) {
    event.preventDefault();
    const found = validate();
    setErrors(found);
    if (Object.keys(found).length > 0) return;

    const payload: UserPayload = {
      name: name.trim(),
      username: username.trim(),
      email: email.trim(),
      phone: phone.trim() || null,
      role_id: Number(roleId),
      is_active: active === "1",
    };
    if (password) payload.password = password;
    onSubmit(payload);
  }

  const passwordType = showPassword ? "text" : "password";

  return (
    <form onSubmit={handleSubmit} className="space-y-6" noValidate>
      <div className="grid gap-5 sm:grid-cols-2">
        <Field label="Nombre completo" htmlFor="name" error={errors.name}>
          <Input
            id="name"
            value={name}
            placeholder="Juan Pérez"
            onChange={(e) => handleNameChange(e.target.value)}
          />
        </Field>

        <Field
          label="Usuario"
          htmlFor="username"
          error={errors.username}
          hint={isEdit ? undefined : "Se genera automáticamente desde el nombre"}
        >
          <Input
            id="username"
            value={username}
            placeholder="juan_perez"
            autoComplete="off"
            onChange={(e) => {
              setUsernameTouched(true);
              setUsername(e.target.value);
            }}
          />
        </Field>

        <Field label="Correo electrónico" htmlFor="email" error={errors.email}>
          <Input
            id="email"
            type="email"
            value={email}
            placeholder="usuario@delux.com"
            autoComplete="off"
            onChange={(e) => setEmail(e.target.value)}
          />
        </Field>

        <Field label="Teléfono" htmlFor="phone">
          <Input
            id="phone"
            value={phone}
            placeholder="55 1234 5678"
            onChange={(e) => setPhone(e.target.value)}
          />
        </Field>

        <Field
          label="Rol"
          htmlFor="role"
          error={errors.role}
          hint={isSelf ? "No puedes cambiar tu propio rol." : undefined}
        >
          <select
            id="role"
            className={SELECT_CLASS}
            value={roleId}
            disabled={isSelf}
            onChange={(e) => setRoleId(e.target.value)}
          >
            <option value="">Selecciona un rol</option>
            {roles.map((role) => (
              <option key={role.id} value={role.id}>
                {role.name}
              </option>
            ))}
          </select>
        </Field>

        <Field
          label="Estado"
          htmlFor="active"
          hint={isSelf ? "No puedes desactivarte a ti mismo." : undefined}
        >
          <select
            id="active"
            className={SELECT_CLASS}
            value={active}
            disabled={isSelf}
            onChange={(e) => setActive(e.target.value)}
          >
            <option value="1">Activo</option>
            <option value="0">Inactivo</option>
          </select>
        </Field>
      </div>

      <div className="space-y-4 border-t pt-5">
        <p className="text-sm font-medium text-slate-700">
          {isEdit ? "Cambiar contraseña (opcional)" : "Contraseña"}
        </p>
        <div className="grid gap-5 sm:grid-cols-2">
          <Field
            label={isEdit ? "Nueva contraseña" : "Contraseña"}
            htmlFor="password"
            error={errors.password}
          >
            <div className="relative">
              <Input
                id="password"
                type={passwordType}
                value={password}
                autoComplete="new-password"
                className="pr-10"
                onChange={(e) => setPassword(e.target.value)}
              />
              <button
                type="button"
                onClick={() => setShowPassword((v) => !v)}
                className="absolute inset-y-0 right-3 flex items-center text-slate-400 hover:text-slate-600"
                aria-label={showPassword ? "Ocultar contraseña" : "Mostrar contraseña"}
              >
                {showPassword ? <EyeOff className="size-4" /> : <Eye className="size-4" />}
              </button>
            </div>
          </Field>

          <Field label="Confirmar contraseña" htmlFor="confirm" error={errors.confirm}>
            <Input
              id="confirm"
              type={passwordType}
              value={confirm}
              autoComplete="new-password"
              onChange={(e) => setConfirm(e.target.value)}
            />
          </Field>
        </div>
      </div>

      <div className="flex justify-end gap-3">
        <Button type="button" variant="outline" onClick={onCancel} disabled={submitting}>
          Cancelar
        </Button>
        <Button
          type="submit"
          disabled={submitting}
          className="bg-brand-700 text-white shadow-md hover:bg-brand-900"
        >
          {submitting ? "Guardando..." : isEdit ? "Guardar cambios" : "Crear usuario"}
        </Button>
      </div>
    </form>
  );
}