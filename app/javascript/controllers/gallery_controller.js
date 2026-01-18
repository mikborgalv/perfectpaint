import { Controller } from "@hotwired/stimulus"
import { gsap } from "gsap"

export default class extends Controller {
  static targets = ["modal", "modalImage"]

  open(event) {
    const imageUrl = event.params.image
    this.modalImageTarget.src = imageUrl
    this.modalTarget.classList.remove("hidden")
    
    // Animate modal entrance
    gsap.from(this.modalTarget, {
      opacity: 0,
      duration: 0.3,
      ease: "power2.out"
    })
    
    gsap.from(this.modalImageTarget, {
      scale: 0.9,
      opacity: 0,
      duration: 0.4,
      delay: 0.1,
      ease: "back.out(1.7)"
    })

    // Prevent body scroll
    document.body.style.overflow = "hidden"
  }

  close(event) {
    // Only close if clicking the backdrop, not the image
    if (event.target === this.modalTarget) {
      gsap.to(this.modalTarget, {
        opacity: 0,
        duration: 0.2,
        ease: "power2.in",
        onComplete: () => {
          this.modalTarget.classList.add("hidden")
          document.body.style.overflow = ""
        }
      })
    }
  }
}