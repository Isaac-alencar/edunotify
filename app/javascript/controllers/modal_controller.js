import { Controller } from "@hotwired/stimulus";

export default class extends Controller {
  static targets = [ "overlay" ];

  connect() {
    this.overlayTarget.addEventListener("click", (e) => {
      if (e.target === this.overlayTarget) {
        this.close(e);
      }
    });
  }

  open(event) {
    if (!this.overlayTarget.classList.contains("hidden")) {
      event.preventDefault();
    }
    this.overlayTarget.classList.remove("hidden");
    document.body.classList.add("overflow-hidden");
  }

  close(event) {
    event.preventDefault();
    this.overlayTarget.classList.add("hidden");
    document.body.classList.remove("overflow-hidden");

    this.overlayTarget.querySelector("turbo-frame").innerHTML = "";
  }

  closeWithKeyboard(e) {
    if (e.key === "Escape") {
      this.close(e);
    }
  }
}
