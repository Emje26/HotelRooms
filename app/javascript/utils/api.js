// API utility for AJAX requests
export async function fetchJSON(url, options = {}) {
  const defaultOptions = {
    headers: {
      'Content-Type': 'application/json',
      'Accept': 'application/json',
      'X-CSRF-Token': getCSRFToken()
    }
  }

  const response = await fetch(url, { ...defaultOptions, ...options })

  if (!response.ok) {
    throw new Error(`HTTP error! status: ${response.status}`)
  }

  return response.json()
}

export function getCSRFToken() {
  const meta = document.querySelector('meta[name="csrf-token"]')
  return meta ? meta.content : ''
}

export async function get(url) {
  return fetchJSON(url, { method: 'GET' })
}

export async function post(url, data) {
  return fetchJSON(url, {
    method: 'POST',
    body: JSON.stringify(data)
  })
}

export async function patch(url, data) {
  return fetchJSON(url, {
    method: 'PATCH',
    body: JSON.stringify(data)
  })
}

export async function destroy(url) {
  return fetchJSON(url, { method: 'DELETE' })
}
