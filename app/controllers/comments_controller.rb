class CommentsController < ApplicationController
  before_action :require_authentication, only: [:create]

  def create
    @project = Project.find(params[:project_id])
    @comment = Comment.new(comment_params)

    if @comment.save
      Event.create!(
        user: current_user,
        project: @project,
        eventable: @comment
      )

      redirect_to @project, notice: 'Comment was successfully added.'
    else
      redirect_to @project, alert: 'Failed to add comment.'
    end
  end

  private

  def comment_params
    params.require(:comment).permit(:content)
  end
end
