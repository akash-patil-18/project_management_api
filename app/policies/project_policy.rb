class ProjectPolicy < ApplicationPolicy
  class Scope < Scope
    def resolve
      return scope.all if user.admin?

      if user.manager?
        scope.where(manager_id: user.id)
      else
        scope.joins(:tasks)
             .where(tasks: { assignee_id: user.id })
             .distinct
      end
    end
  end
end
