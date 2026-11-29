class Artist < ApplicationRecord
  has_many :paintings, dependent: :destroy

  validates :name, :age, :gender, presence: true
  validates :age, numericality: { only_integer: true, greater_than: 0 }
end
