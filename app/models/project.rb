class Project < ApplicationRecord
  enum :status, { draft: 0, in_progress: 1, completed: 2 }

  validates :name, presence: true

  has_many :events, -> { order(created_at: :asc) }, dependent: :destroy
end
