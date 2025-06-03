class StatusChangesController < ApplicationController
  before_action :require_authentication, only: [:create]

  def create
    @project = Project.find(params[:project_id])
    new_status = project_params[:status]

    result = Projects::ChangeStatus.new(
      project: @project,
      user: current_user,
      new_status: new_status
    ).call

    if result.success?
      redirect_to @project, notice: 'Project status was successfully updated.'
    else
      redirect_to @project, alert: result.errors.join(', ')
    end
  end

  private

  def project_params
    params.require(:project).permit(:status)
  end
end
