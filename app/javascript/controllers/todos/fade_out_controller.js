import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  remove(event) {
    this.element.classList.add("opacity-0", "transition", "duration-300")
    setTimeout(() => this.element.remove(), 300)
  }
}
