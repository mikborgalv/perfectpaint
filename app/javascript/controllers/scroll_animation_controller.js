import { Controller } from "@hotwired/stimulus"
import { gsap } from "gsap"
import { ScrollTrigger } from "gsap/ScrollTrigger"

gsap.registerPlugin(ScrollTrigger)

export default class extends Controller {
  static targets = ["fadeIn", "slideIn"]

  connect() {
    this.setupAnimations()
  }

  setupAnimations() {
    // Fade in animations
    this.fadeInTargets.forEach((element, index) => {
      gsap.from(element, {
        opacity: 0,
        y: 30,
        duration: 0.8,
        delay: index * 0.1,
        ease: "power2.out",
        scrollTrigger: {
          trigger: element,
          start: "top 85%",
          toggleActions: "play none none reverse"
        }
      })
    })

    // Slide in animations
    this.slideInTargets.forEach((element, index) => {
      gsap.from(element, {
        x: -50,
        opacity: 0,
        duration: 0.8,
        delay: index * 0.1,
        ease: "power2.out",
        scrollTrigger: {
          trigger: element,
          start: "top 85%",
          toggleActions: "play none none reverse"
        }
      })
    })
  }

  disconnect() {
    ScrollTrigger.getAll().forEach(trigger => trigger.kill())
  }
}