# This file should contain all the record creation needed to seed the database with its default values.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Examples:
#
#   movies = Movie.create([{ name: "Star Wars" }, { name: "Lord of the Rings" }])
#   Character.create(name: "Luke", movie: movies.first)

puts 'Seeding...'

alice = User.find_or_create_by!(email: 'alice@example.com') do |u|
  u.password = 'password123'
end
bob   = User.find_or_create_by!(email: 'bob@example.com') do |u|
  u.password = 'password123'
end
cara  = User.find_or_create_by!(email: 'cara@example.com') do |u|
  u.password = 'password123'
end

Event.find_or_create_by!(name: 'Ruby Meetup') do |e|
  e.creator     = alice
  e.date        = 1.week.from_now
  e.location    = 'Online'
  e.description = 'Open chat about Ruby and Rails.'
  e.is_private  = false
end

Event.find_or_create_by!(name: 'Book Club') do |e|
  e.creator     = bob
  e.date        = 1.month.from_now
  e.location    = "Bob's house"
  e.description = 'Discussing "The Pragmatic Programmer".'
  e.is_private  = false
end

Event.find_or_create_by!(name: 'Surprise Birthday Party') do |e|
  e.creator     = alice
  e.date        = 2.weeks.from_now
  e.location    = "Alice's apartment"
  e.description = 'Shhh! Top secret.'
  e.is_private  = true
end

puts "Users: #{User.count}"
puts "Events: #{Event.count}"
puts "Done."
