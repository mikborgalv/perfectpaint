// Entry point for the build script in your package.json
import "@hotwired/turbo-rails"
import "./controllers"
import { gsap } from "gsap"
import { ScrollTrigger } from "gsap/ScrollTrigger"

// Register GSAP plugins globally
gsap.registerPlugin(ScrollTrigger)

// Make GSAP available globally for debugging (optional)
window.gsap = gsap
window.ScrollTrigger = ScrollTrigger

// Refresh ScrollTrigger on Turbo navigation
document.addEventListener("turbo:load", () => {
  ScrollTrigger.refresh()
})

document.addEventListener("turbo:before-cache", () => {
  ScrollTrigger.getAll().forEach(trigger => trigger.kill())
})
