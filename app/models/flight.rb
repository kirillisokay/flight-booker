class Flight < ApplicationRecord
  belongs_to :departure_airport, class_name: "Airport"
  belongs_to :arrival_airport, class_name: "Airport"
  has_many :bookings, dependent: :restrict_with_error

  validates :departure_airport_id, :arrival_airport_id, :start, :duration, presence: true
  validates :duration, numericality: { greater_than: 0 }
end
