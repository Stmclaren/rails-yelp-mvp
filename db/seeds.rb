# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end
# "chinese", "italian", "japanese", "french", "belgian"

Restaurant.destroy_all

Restaurant.create!(name: "The Boot", address: "Kenya", category: "belgian", phone_number: "+32499781572")
puts "created The Boot"
Restaurant.create!(name: "Allo Allo", address: "China", category: "french", phone_number: "+33496768579")
puts "created Allo Allo"
Restaurant.create!(name: "Ruby", address: "Norway", category: "italian", phone_number: "+51836769611")
puts "created Ruby"
Restaurant.create!(name: "Eastern Visions", address: "Canada", category: "chinese", phone_number: "+1836996227")
puts "created Eastern Visions"
Restaurant.create!(name: "The Old Oak", address: "England", category: "japanese", phone_number: "+44716998866")
puts "created The Old Oak"
puts "Created #{Restaurant.count} restaurants."
