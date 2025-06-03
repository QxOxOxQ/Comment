require 'rails_helper'

RSpec.describe User, type: :model do
  subject { User.new(email: 'test@example.com', password: 'password') }

  it { should validate_presence_of(:email) }
  it { should validate_uniqueness_of(:email) }
end
