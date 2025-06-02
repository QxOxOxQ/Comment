class StatusChange < ApplicationRecord
  has_one :event, as: :eventable
  enum :old_status, Project.statuses, prefix: :old
  enum :new_status, Project.statuses, prefix: :new
end
