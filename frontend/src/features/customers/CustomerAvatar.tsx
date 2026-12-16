import { cn } from "@/lib/utils"
import type { Customer } from "../../../src/features/customers/types"
import { avatarColor, initials } from "..//customers/utils"

export default function CustomerAvatar({
  customer,
  className,
}: {
  customer: Pick<Customer, "id" | "first_name" | "last_name">
  className?: string
}) {
  return (
    <span
      className={cn(
        "flex size-10 shrink-0 items-center justify-center rounded-full text-sm font-bold text-white",
        avatarColor(customer.id),
        className
      )}
      aria-hidden
    >
      {initials(customer)}
    </span>
  )
}