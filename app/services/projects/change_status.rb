
module Projects
  class ChangeStatus < BaseService
    attr_reader :project, :user, :new_status, :errors

    def initialize(project:, user:, new_status:)
      @project = project
      @user = user
      @new_status = new_status
      @errors = []
    end

    def call
      validate_status_change
      return failure(@errors) if @errors.any?

      perform_status_change
      success
    rescue ActiveRecord::RecordInvalid => e
      @errors << e.message
      failure(@errors)
    end

    private

    def validate_status_change
      unless valid_status?
        @errors << "Invalid status: #{new_status}"
        return
      end

      if same_status?
        @errors << "New status is the same as current status"
      end
    end

    def valid_status?
      Project.statuses.key?(new_status.to_s)
    end

    def same_status?
      project.status == new_status.to_s
    end

    def perform_status_change
      ActiveRecord::Base.transaction do
        create_status_change_event
        project.update!(status: new_status)
      end
    end

    def create_status_change_event
      status_change = StatusChange.new(old_status: project.status, new_status: new_status)
      status_change.save!
      Event.create!(
        eventable: status_change,
        user: user,
        project: project
      )
    end
  end
end
