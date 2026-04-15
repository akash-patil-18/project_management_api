# db/seeds.rb

admin = User.create!(
  name: "Admin",
  email: "admin@test.com",
  password: "password",
  role: :admin
)

manager = User.create!(
  name: "Manager",
  email: "manager@test.com",
  password: "password",
  role: :manager
)

employee = User.create!(
  name: "Employee",
  email: "employee@test.com",
  password: "password",
  role: :employee
)

project = Project.create!(
  name: "Project Alpha",
  manager: manager
)

Task.create!(
  title: "Task 1",
  project: project,
  assignee: employee,
  status: "pending"
)

Task.create!(
  title: "Task 2",
  project: project,
  assignee: employee,
  status: "completed"
)
