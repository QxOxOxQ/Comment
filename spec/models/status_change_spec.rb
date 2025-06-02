require 'rails_helper'

RSpec.describe StatusChange, type: :model do
  describe 'associations' do
    it 'has one event as eventable' do
      association = described_class.reflect_on_association(:event)
      expect(association.macro).to eq :has_one
      expect(association.options[:as]).to eq :eventable
    end
  end

  describe 'enums' do
    it 'defines old_status enum' do
      expect(described_class.defined_enums['old_status']).to include(
        'draft' => 0,
        'in_progress' => 1,
        'completed' => 2
      )
    end

    it 'defines new_status enum' do
      expect(described_class.defined_enums['new_status']).to include(
        'draft' => 0,
        'in_progress' => 1,
        'completed' => 2
      )
    end
  end

  describe 'instance methods' do
    it 'can be created with valid attributes' do
      status_change = StatusChange.new(old_status: :draft, new_status: :in_progress)
      expect(status_change).to be_valid
    end
  end
end
