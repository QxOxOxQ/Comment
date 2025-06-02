require 'rails_helper'

RSpec.describe Comment, type: :model do
  describe 'associations' do
    it 'has one event as eventable' do
      association = described_class.reflect_on_association(:event)
      expect(association.macro).to eq :has_one
      expect(association.options[:as]).to eq :eventable
    end
  end

  describe 'validations' do
    it 'validates presence of content' do
      comment = Comment.new(content: nil)
      expect(comment).not_to be_valid
      expect(comment.errors[:content]).to include("can't be blank")
    end
  end

  describe 'instance methods' do
    it 'can be created with valid attributes' do
      comment = Comment.new(content: 'This is a test comment')
      expect(comment).to be_valid
    end
  end
end
