class Project < ApplicationRecord
  validates :title, presence: true
  validates :category, presence: true
  validates :image_url, presence: true
  
  scope :featured, -> { where(featured: true) }
  scope :by_category, ->(category) { where(category: category) }
  
  CATEGORIES = %w[exterior interior cabinet commercial].freeze
  
  def self.categories
    CATEGORIES
  end
end