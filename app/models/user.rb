class User < ApplicationRecord
  validates :email, presence: true, uniqueness: true
  has_secure_password validations: false
end
