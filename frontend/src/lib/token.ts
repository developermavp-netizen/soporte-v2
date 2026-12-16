const KEY = "token"

export const getToken = () =>
  localStorage.getItem(KEY) ?? sessionStorage.getItem(KEY)

export const clearToken = () => {
  localStorage.removeItem(KEY)
  sessionStorage.removeItem(KEY)
}

// remember = true: sobrevive al cerrar el navegador. false: solo esta pestaña.
export const setToken = (token: string, remember: boolean) => {
  clearToken()
  ;(remember ? localStorage : sessionStorage).setItem(KEY, token)
}