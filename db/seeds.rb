# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end

p1 = Project.create!(name: "Time Tracker", client: "ANA Software")
p2 = Project.create!(name: "Acme Website Redesign", client: "Acme Corp")
p3 = Project.create!(name: "Internal Dashboard", client: "JCG")
# Add time entries for project 1
p1.time_entries.create!(date: Date.today, hours: 2, description: "Database design")
p1.time_entries.create!(date: Date.today - 1, hours: 5.0, description: "Learning more about Ruby")
p1.time_entries.create!(date: Date.today - 8, hours: 1, description: "Getting started and first commit.")
p2.time_entries.create!(date: Date.today, hours: 3.5, description: "Homepage wireframes")
p2.time_entries.create!(date: Date.today - 1, hours: 2.0, description: "Client kickoff call")
p2.time_entries.create!(date: Date.today - 8, hours: 1.5, description: "Initial scoping")
# Add time entries for project 2
p3.time_entries.create!(date: Date.today, hours: 4.0, description: "Data pipeline setup")
p3.time_entries.create!(date: Date.today - 7, hours: 2.5, description: "Requirements meeting")
puts "Seeded #{Project.count} projects and #{TimeEntry.count} time entries."
