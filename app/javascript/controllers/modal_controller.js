import { Controller } from "@hotwired/stimulus"

// Connects to data-controller="modal"
export default class extends Controller {
  static targets = ["container"]

  connect() {
    document.addEventListener('keydown', this.closeOnEscape.bind(this))
  }

  disconnect() {
    document.removeEventListener('keydown', this.closeOnEscape.bind(this))
  }

  open() {
    this.containerTarget.classList.add('show')
    document.body.classList.add('modal-open')
  }

  close() {
    this.containerTarget.classList.remove('show')
    document.body.classList.remove('modal-open')
  }

  closeOnEscape(event) {
    if (event.key === 'Escape') {
      this.close()
    }
  }

  closeOnBackdrop(event) {
    if (event.target === this.containerTarget) {
      this.close()
    }
  }
}
