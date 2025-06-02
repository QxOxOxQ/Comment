require 'rails_helper'

RSpec.describe Project, type: :model do
  describe 'validations' do
    it { should validate_presence_of(:name) }
  end

  describe 'enums' do
    it { should define_enum_for(:status).with_values(draft: 0, in_progress: 1, completed: 2) }
  end

  describe 'default values' do
    it 'has a default status of draft' do
      project = Project.new
      expect(project.status).to eq('draft')
    end
  end
end