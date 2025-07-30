import { Controller } from "@hotwired/stimulus";

export default class extends Controller {
  static targets = ["content", "buttonText"];
  static values = { expanded: Boolean };

  toggle() {
    this.expandedValue = !this.expandedValue;
    this.update();
  }

  update() {
    if (this.hasContentTarget) {
      if (this.expandedValue) {
        this.contentTarget.classList.remove("max-h-[8rem]", "overflow-hidden");
      } else {
        this.contentTarget.classList.add("max-h-[8rem]", "overflow-hidden");
      }
    }

    if (this.hasButtonTextTarget) {
      this.buttonTextTarget.textContent = this.expandedValue
        ? "See less"
        : "See more";
    }
  }

  connect() {
    this.update();
  }
}
