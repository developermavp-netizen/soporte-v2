import { cn } from "@/lib/utils";
import { roleStyle } from "../utils";

export function RoleBadge({ name, className }: { name: string; className?: string }) {
  const style = roleStyle(name);
  return (
    <span
      className={cn(
        "inline-flex items-center gap-1.5 rounded-full border px-3 py-1 text-xs font-semibold",
        style.badge,
        className,
      )}
    >
      <span className={cn("size-1.5 rounded-full", style.dot)} />
      {name}
    </span>
  );
}

export function RoleAvatar({ name }: { name: string }) {
  return (
    <div
      className={cn(
        "flex size-10 shrink-0 items-center justify-center rounded-xl text-sm font-bold text-white",
        roleStyle(name).avatar,
      )}
    >
      {name.trim().charAt(0).toUpperCase() || "?"}
    </div>
  );
}