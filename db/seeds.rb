# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end
# Clear existing data
puts "Clearing existing data..."
ContactInquiry.destroy_all
Testimonial.destroy_all
Project.destroy_all
Service.destroy_all

puts "Creating services..."
services_data = [
  {
    title: "Exterior Painting",
    icon: "home",
    description: "Protect and beautify your home's exterior with weather-resistant paints and expert application techniques.",
    order: 1
  },
  {
    title: "Interior Painting",
    icon: "paintbrush",
    description: "Transform your living spaces with flawless wall finishes, custom colors, and attention to detail.",
    order: 2
  },
  {
    title: "Color Consultation",
    icon: "palette",
    description: "Get expert advice on color schemes that complement your home's style and enhance its appeal.",
    order: 3
  },
  {
    title: "Cabinet Refinishing",
    icon: "sparkles",
    description: "Give your kitchen or bathroom a fresh new look with professional cabinet painting and refinishing.",
    order: 4
  }
]

services_data.each do |service_data|
  Service.create!(service_data)
end

puts "Created #{Service.count} services"

puts "Creating projects..."
projects_data = [
  {
    title: "Modern Exterior",
    category: "exterior",
    description: "Complete exterior transformation with premium weather-resistant paint",
    image_url: "https://images.unsplash.com/photo-1759406066673-f76869a4e6db?w=1080&h=720&fit=crop",
    featured: true
  },
  {
    title: "Living Room Refresh",
    category: "interior",
    description: "Beautiful interior painting with custom color selection",
    image_url: "https://images.unsplash.com/photo-1670217471430-5e82b8578a9c?w=1080&h=720&fit=crop",
    featured: true
  },
  {
    title: "Professional Work",
    category: "interior",
    description: "Expert craftsmanship on interior walls and trim",
    image_url: "https://images.unsplash.com/photo-1693985120993-e9b203ce7631?w=1080&h=720&fit=crop",
    featured: true
  },
  {
    title: "Complete Transformation",
    category: "exterior",
    description: "Full exterior painting including siding and trim",
    image_url: "https://images.unsplash.com/photo-1600596542815-ffad4c1539a9?w=1080&h=720&fit=crop",
    featured: true
  }
]

projects_data.each do |project_data|
  Project.create!(project_data)
end

puts "Created #{Project.count} projects"

puts "Creating testimonials..."
testimonials_data = [
  {
    name: "Sarah Johnson",
    location: "Springfield",
    rating: 5,
    content: "Absolutely fantastic work! The team was professional, punctual, and the results exceeded our expectations. Our home looks brand new!"
  },
  {
    name: "Michael Chen",
    location: "Riverside",
    rating: 5,
    content: "Best painting service in town. They helped us choose the perfect colors and completed the job ahead of schedule. Highly recommend!"
  },
  {
    name: "Emily Rodriguez",
    location: "Lakeside",
    rating: 5,
    content: "From start to finish, the experience was seamless. Great communication, quality work, and fair pricing. Will definitely use them again!"
  },
  {
    name: "David Thompson",
    location: "Oakwood",
    rating: 5,
    content: "Exceptional attention to detail. They took great care to protect our furniture and cleaned up perfectly. The paint job is flawless."
  },
  {
    name: "Lisa Anderson",
    location: "Maple Grove",
    rating: 4,
    content: "Very pleased with the results. The team was friendly and efficient. Our exterior looks amazing after 15 years of weathering."
  }
]

testimonials_data.each do |testimonial_data|
  Testimonial.create!(testimonial_data)
end

puts "Created #{Testimonial.count} testimonials"

puts "✅ Database seeded successfully!"