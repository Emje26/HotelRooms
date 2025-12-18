import { Controller } from "@hotwired/stimulus"

// Connects to data-controller="price-calculator"
export default class extends Controller {
  static targets = ["checkIn", "checkOut", "total", "summary"]
  static values = { pricePerNight: Number }

  connect() {
    this.calculate()
  }

  calculate() {
    if (!this.hasCheckInTarget || !this.hasCheckOutTarget) return

    const checkIn = new Date(this.checkInTarget.value)
    const checkOut = new Date(this.checkOutTarget.value)

    if (isNaN(checkIn) || isNaN(checkOut) || checkOut <= checkIn) {
      this.totalTarget.textContent = '-'
      return
    }

    const nights = Math.ceil((checkOut - checkIn) / (1000 * 60 * 60 * 24))
    const pricePerNight = this.getPricePerNight()
    const total = nights * pricePerNight

    this.totalTarget.textContent = this.formatPrice(total) + ` (${nights} nuit${nights > 1 ? 's' : ''})`
  }

  getPricePerNight() {
    // Try to get from data attribute or from the page
    if (this.hasPricePerNightValue) {
      return this.pricePerNightValue
    }

    // Fallback: try to parse from the page
    const priceElement = document.querySelector('.booking-card-price .price')
    if (priceElement) {
      return parseFloat(priceElement.textContent.replace(/[^0-9.,]/g, '').replace(',', '.'))
    }

    return 0
  }

  formatPrice(amount) {
    return new Intl.NumberFormat('fr-FR', {
      style: 'currency',
      currency: 'EUR'
    }).format(amount)
  }
}
