class Booking < ApplicationRecord
  belongs_to :flight
  has_many :passengers, dependent: :destroy

  validates :flight_id, :num_passengers, presence: true
  validates :num_passengers, numericality: { greater_than: 0, only_integer: true }

  accepts_nested_attributes_for :passengers, allow_destroy: true
end