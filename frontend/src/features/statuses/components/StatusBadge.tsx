import { badgeStyle, codeLabel, safeColor } from "../utils";

interface Props {
  code: string;
  color: string | null | undefined;
}

export function StatusBadge({ code, color }: Props) {
  return (
    <span
      style={badgeStyle(color)}
      className="inline-flex items-center gap-1.5 rounded-full border px-3 py-1 text-xs font-semibold"
    >
      <span className="size-1.5 rounded-full" style={{ backgroundColor: safeColor(color) }} />
      {codeLabel(code)}
    </span>
  );
}