export const money = (n: number) =>
  new Intl.NumberFormat("es-MX", { style: "currency", currency: "MXN" }).format(n)

export const longDate = (d: Date) =>
  d.toLocaleDateString("es-MX", {
    weekday: "long",
    day: "numeric",
    month: "long",
    year: "numeric",
  })

export const capitalizeWords = (s: string) =>
  s
    .split(" ")
    .map((w) => w.charAt(0).toUpperCase() + w.slice(1))
    .join(" ")

const pad = (n: number) => String(n).padStart(2, "0")

export const toInputDate = (d: Date) =>
  `${d.getFullYear()}-${pad(d.getMonth() + 1)}-${pad(d.getDate())}`

export const fromInputDate = (s: string) => {
  const [y, m, d] = s.split("-").map(Number)
  return new Date(y, m - 1, d)
}
export const orderWhen = (s: string) => {
  const [date, time] = s.split(" ")
  const [y, m, d] = date.split("-").map(Number)
  const [h, min] = time.split(":").map(Number)
  const dt = new Date(y, m - 1, d, h, min)
  const hour = dt.toLocaleTimeString("es-MX", { hour: "2-digit", minute: "2-digit" })

  const now = new Date()
  const yesterday = new Date(now)
  yesterday.setDate(now.getDate() - 1)

  if (dt.toDateString() === now.toDateString()) return `Hoy ${hour}`
  if (dt.toDateString() === yesterday.toDateString()) return `Ayer ${hour}`
  return `${dt.toLocaleDateString("es-MX", { day: "numeric", month: "short" })} ${hour}`
}
export const shortDate = (iso: string) =>
  new Date(iso).toLocaleDateString("es-MX", {
    day: "2-digit",
    month: "short",
    year: "numeric",
  })
  export const dateTime = (iso: string) =>
  new Date(iso).toLocaleString("es-MX", {
    day: "2-digit",
    month: "short",
    year: "numeric",
    hour: "2-digit",
    minute: "2-digit",
  })