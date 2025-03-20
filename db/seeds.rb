# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).

Airport.destroy_all
Flight.destroy_all

sfo = Airport.create!(code: 'SFO')
jfk = Airport.create!(code: 'JFK')
lax = Airport.create!(code: 'LAX')
ord = Airport.create!(code: 'ORD')

Flight.create!(departure_airport: sfo, arrival_airport: jfk, start: DateTime.parse('2025-04-01 08:00:00 UTC'), duration: 360) # 6 hours
Flight.create!(departure_airport: jfk, arrival_airport: lax, start: DateTime.parse('2025-04-01 12:00:00 UTC'), duration: 300) # 5 hours
Flight.create!(departure_airport: lax, arrival_airport: ord, start: DateTime.parse('2025-04-02 10:00:00 UTC'), duration: 240) # 4 hours
Flight.create!(departure_airport: ord, arrival_airport: sfo, start: DateTime.parse('2025-04-02 14:00:00 UTC'), duration: 270) # 4.5 hours

puts "Seeded #{Airport.count} airports and #{Flight.count} flights."