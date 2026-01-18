class Service < ApplicationRecord
  validates :title, presence: true
  validates :description, presence: true
  validates :icon, presence: true
  validates :order, presence: true, numericality: { only_integer: true }
  
  default_scope { order(:order) }
  
  ICONS = %w[home paintbrush palette sparkles wrench ruler].freeze
end