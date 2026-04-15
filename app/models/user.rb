class User < ApplicationRecord
  # Include default devise modules. Others available are:
  # :confirmable, :lockable, :timeoutable, :trackable and :omniauthable
  devise :database_authenticatable,
         :jwt_authenticatable,
         jwt_revocation_strategy: Devise::JWT::RevocationStrategies::Null

  enum :role, { admin: 0, manager: 1, employee: 2 }

  has_many :managed_projects, class_name: 'Project', foreign_key: 'manager_id'
  has_many :assigned_tasks, class_name: 'Task', foreign_key: 'assignee_id'

  validates :name, presence: true
end
