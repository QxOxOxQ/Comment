class Comment < ApplicationRecord
  has_one :event, as: :eventable
  validates :content, presence: true
end
