import { Controller } from "@hotwired/stimulus"

// Connects to data-controller="search"
export default class extends Controller {
  static targets = ["city", "checkIn", "checkOut", "guests"]

  connect() {
    this.updateCheckOutMin()
  }

  updateCheckOutMin() {
    if (this.hasCheckInTarget && this.hasCheckOutTarget) {
      const checkIn = new Date(this.checkInTarget.value)
      const nextDay = new Date(checkIn)
      nextDay.setDate(nextDay.getDate() + 1)

      this.checkOutTarget.min = nextDay.toISOString().split('T')[0]

      // If checkout is before or same as checkin, update it
      if (new Date(this.checkOutTarget.value) <= checkIn) {
        this.checkOutTarget.value = nextDay.toISOString().split('T')[0]
      }
    }
  }

  checkInChanged() {
    this.updateCheckOutMin()
  }
}
