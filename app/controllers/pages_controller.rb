class PagesController < ApplicationController
  def home
    @services = Service.order(:order).limit(4)
    @projects = Project.where(featured: true).limit(4)
    @testimonials = Testimonial.where("rating >= ?", 4).order("RANDOM()").limit(3)
    @contact_inquiry = ContactInquiry.new
  end
end