class Task < ApplicationRecord
  belongs_to :project
  belongs_to :assignee, class_name: 'User'

  validates :title, presence: true
  validates :title, uniqueness: { scope: :project_id }
end
