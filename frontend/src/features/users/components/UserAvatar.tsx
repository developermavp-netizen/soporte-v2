import { cn } from "@/lib/utils";
import type { User } from "../../users/type";
import { avatarColor, initialOf } from "../utils";

interface Props {
  user: Pick<User, "id" | "name" | "avatar">;
  className?: string;
}

export function UserAvatar({ user, className }: Props) {
  if (user.avatar) {
    return (
      <img
        src={user.avatar}
        alt={user.name}
        className={cn("size-10 rounded-xl object-cover", className)}
      />
    );
  }
  return (
    <div
      className={cn(
        "flex size-10 shrink-0 items-center justify-center rounded-xl text-sm font-bold text-white",
        avatarColor(user.id),
        className,
      )}
    >
      {initialOf(user.name)}
    </div>
  );
}