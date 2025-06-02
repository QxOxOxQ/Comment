class Event < ApplicationRecord
  belongs_to :user
  belongs_to :project
  belongs_to :eventable, polymorphic: true
end
