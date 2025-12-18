import { Controller } from "@hotwired/stimulus"

// Connects to data-controller="flash"
export default class extends Controller {
  static targets = ["message"]

  connect() {
    // Auto dismiss after 5 seconds
    this.messageTargets.forEach((message) => {
      setTimeout(() => {
        this.dismissMessage(message)
      }, 5000)
    })
  }

  dismiss(event) {
    const message = event.target.closest('.alert')
    this.dismissMessage(message)
  }

  dismissMessage(message) {
    message.classList.add('fade-out')
    setTimeout(() => {
      message.remove()
    }, 300)
  }
}
