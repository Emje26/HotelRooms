// Date utilities

export function formatDate(date, locale = 'fr-FR') {
  return new Date(date).toLocaleDateString(locale, {
    day: 'numeric',
    month: 'long',
    year: 'numeric'
  })
}

export function formatShortDate(date, locale = 'fr-FR') {
  return new Date(date).toLocaleDateString(locale, {
    day: 'numeric',
    month: 'short'
  })
}

export function daysBetween(startDate, endDate) {
  const start = new Date(startDate)
  const end = new Date(endDate)
  const diffTime = Math.abs(end - start)
  return Math.ceil(diffTime / (1000 * 60 * 60 * 24))
}

export function addDays(date, days) {
  const result = new Date(date)
  result.setDate(result.getDate() + days)
  return result
}

export function isValidDateRange(startDate, endDate) {
  const start = new Date(startDate)
  const end = new Date(endDate)
  const today = new Date()
  today.setHours(0, 0, 0, 0)

  return start >= today && end > start
}

export function toISODateString(date) {
  return new Date(date).toISOString().split('T')[0]
}
