# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end

require 'faker'

# Clear all
Dogsitter.destroy_all
Dog.destroy_all
City.destroy_all
Stroll.destroy_all

# Create City

nantes = City.create!(city_name: "Nantes")
limoges = City.create!(city_name: "Limoges")

# Create Dogsitter

dogsitter1 = Dogsitter.create!(first_name: "Bruce", last_name: "Willis", city: nantes)
dogsitter2 = Dogsitter.create!(first_name: "Will", last_name: "Smith", city: limoges)

# Create Dog

dog1 = Dog.create!(pet_name: "Megatron", city: nantes)
dog2 = Dog.create!(pet_name: "Optimus Prime", city: nantes)
dog3 = Dog.create!(pet_name: "Ironhide", city: limoges)

# Create Stroll
Stroll.create!(dog: dog1, dogsitter: dogsitter1)
Stroll.create!(dog: dog2, dogsitter: dogsitter2)
Stroll.create!(dog: dog3, dogsitter: dogsitter2)