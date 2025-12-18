import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["toggle", "dropdown", "checkIn", "checkOut", "display"]

  connect() {
    this.updateDisplay()
    document.addEventListener("click", this.handleOutsideClick.bind(this))
  }

  disconnect() {
    document.removeEventListener("click", this.handleOutsideClick.bind(this))
  }

  toggle(event) {
    event.preventDefault()
    this.dropdownTarget.classList.toggle("open")
  }

  close() {
    this.dropdownTarget.classList.remove("open")
  }

  updateDisplay() {
    const checkIn = this.checkInTarget.value
    const checkOut = this.checkOutTarget.value

    if (checkIn && checkOut) {
      const checkInDate = new Date(checkIn)
      const checkOutDate = new Date(checkOut)

      const formatDate = (date) => {
        return date.toLocaleDateString('fr-FR', { day: 'numeric', month: 'short' })
      }

      this.displayTarget.textContent = `${formatDate(checkInDate)} → ${formatDate(checkOutDate)}`

      // Mettre à jour le min de check_out
      this.checkOutTarget.min = checkIn

      // Si check_out < check_in, corriger
      if (checkOutDate <= checkInDate) {
        const newCheckOut = new Date(checkInDate)
        newCheckOut.setDate(newCheckOut.getDate() + 1)
        this.checkOutTarget.value = newCheckOut.toISOString().split('T')[0]
        this.updateDisplay()
      }
    } else {
      this.displayTarget.textContent = "Sélectionner les dates"
    }
  }

  handleOutsideClick(event) {
    if (!this.element.contains(event.target)) {
      this.close()
    }
  }
}
