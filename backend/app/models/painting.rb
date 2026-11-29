class Painting < ApplicationRecord
  belongs_to :artist

  validates :title, :style, :price, :url, presence: true
  validates :price, numericality: { greater_than_or_equal_to: 0 }
end
