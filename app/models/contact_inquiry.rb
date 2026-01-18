class ContactInquiry < ApplicationRecord
  validates :name, presence: true
  validates :email, presence: true, format: { with: URI::MailTo::EMAIL_REGEXP }
  validates :phone, presence: true
  validates :message, presence: true, length: { minimum: 10 }
  
  SERVICE_TYPES = [
    "Exterior Painting",
    "Interior Painting",
    "Color Consultation",
    "Cabinet Refinishing",
    "Other"
  ].freeze
  
  scope :recent, -> { order(created_at: :desc) }
  scope :by_service, ->(service_type) { where(service_type: service_type) }
end
