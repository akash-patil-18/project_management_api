class ProjectsController < ApplicationController
  def index
    projects = policy_scope(Project)
                .includes(:manager, tasks: :assignee)
                .page(params[:page])

    render json: projects.as_json(
      only: [:id, :name, :description, :status],
      include: {
        manager: {
          only: [:id, :name, :email]
        },
        tasks: {
          only: [:id, :title, :status],
          include: {
            assignee: {
              only: [:id, :name, :email]
            }
          }
        }
      }
    )
  end
end
