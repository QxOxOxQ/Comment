# This file creates seed data for the application including users, projects, status changes, and comments.
# The data can be loaded with bin/rails db:seed command.

# Clear existing data
puts "Clearing existing data..."
Event.destroy_all
Comment.destroy_all
StatusChange.destroy_all
Project.destroy_all
User.destroy_all

# Create users
puts "Creating users..."
users = [
  { email: "admin@example.com" },
  { email: "john@example.com" },
  { email: "jane@example.com" },
  { email: "bob@example.com" },
  { email: "alice@example.com" }
]

created_users = users.map do |user_data|
  user = User.new(email: user_data[:email])
  user.password = 'password'
  user.save!
  user
end

# Create projects
puts "Creating projects..."
projects = [
  { name: "Website Redesign", status: "draft" },
  { name: "Mobile App Development", status: "in_progress" },
  { name: "Database Migration", status: "completed" },
  { name: "API Integration", status: "in_progress" },
  { name: "Security Audit", status: "draft" },
  { name: "Content Creation", status: "in_progress" },
  { name: "User Research", status: "completed" }
]

created_projects = projects.map do |project_attributes|
  Project.create!(project_attributes)
end

# Create status changes and comments for each project
puts "Creating status changes and comments..."

created_projects.each do |project|
  # Create 2-4 status changes for each project
  rand(2..4).times do
    old_status = Project.statuses.keys.sample
    new_status = (Project.statuses.keys - [old_status]).sample

    status_change = StatusChange.create!(
      old_status: old_status,
      new_status: new_status
    )

    user = created_users.sample
    Event.create!(
      user: user,
      project: project,
      eventable: status_change,
      created_at: rand(1..30).hours.ago
    )
  end

  # Create 3-6 comments for each project
  rand(3..6).times do
    comment = Comment.create!(
      content: [
        "This is looking great! Keep up the good work.",
        "I have some concerns about the timeline. Can we discuss?",
        "Just completed the first phase of this project.",
        "We need to allocate more resources to this project.",
        "The client is very happy with our progress so far.",
        "I've updated the documentation with the latest changes.",
        "Let's schedule a meeting to discuss next steps.",
        "I found a bug that needs to be fixed before we proceed.",
        "Great job everyone! This project is coming along nicely."
      ].sample
    )

    user = created_users.sample
    Event.create!(
      user: user,
      project: project,
      eventable: comment,
      created_at: rand(1..30).hours.ago
    )
  end
end

puts "Seed data created successfully!"
puts "Created #{User.count} users"
puts "Created #{Project.count} projects"
puts "Created #{StatusChange.count} status changes"
puts "Created #{Comment.count} comments"
puts "Created #{Event.count} events"
