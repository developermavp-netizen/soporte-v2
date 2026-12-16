export function tint(color?: string | null) {
  const c = color && CSS.supports("color", color) ? color : "#64748b"
  return {
    base: c,
    text: { color: c },
    soft: {
      color: c,
      backgroundColor: `color-mix(in srgb, ${c} 12%, white)`,
      borderColor: `color-mix(in srgb, ${c} 30%, white)`,
    },
  }
}