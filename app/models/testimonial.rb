class Testimonial < ApplicationRecord
  validates :name, presence: true
  validates :location, presence: true
  validates :content, presence: true
  validates :rating, presence: true, inclusion: { in: 1..5 }
  
  scope :top_rated, -> { where("rating >= ?", 4) }
  scope :random_selection, ->(limit = 3) { order("RANDOM()").limit(limit) }
end