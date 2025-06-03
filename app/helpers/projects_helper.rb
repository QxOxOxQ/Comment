module ProjectsHelper
  def status_badge_class(status)
    case status.to_s
    when 'draft'
      'bg-secondary'
    when 'in_progress'
      'bg-primary'
    when 'completed'
      'bg-success'
    else
      'bg-info'
    end
  end
end