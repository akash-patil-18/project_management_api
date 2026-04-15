class TasksController < ApplicationController
  def create
    task = Task.new(task_params)
    authorize task

    if task.save
      render json: task.as_json(
        include: {
          project: { only: [:id, :name] },
          assignee: { only: [:id, :name] }
        }
      )
    else
      render json: { errors: task.errors.full_messages }, status: :unprocessable_entity
    end
  end

  def index
    tasks = Task.includes(:project, :assignee)
                .yield_self { |t| apply_filters(t) }
                .page(params[:page])

    render json: tasks
  end

  private

  def task_params
    params.require(:task).permit(:title, :project_id, :assignee_id, :status, :due_date, :priority)
  end

  def apply_filters(tasks)
    tasks = tasks.where(status: params[:status]) if params[:status]
    tasks = tasks.where(assignee_id: params[:assignee_id]) if params[:assignee_id]
    tasks = tasks.where(project_id: params[:project_id]) if params[:project_id]
    tasks
  end
end
