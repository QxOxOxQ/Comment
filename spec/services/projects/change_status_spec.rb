require 'rails_helper'

RSpec.describe Projects::ChangeStatus do
  let(:user) { create(:user) }
  let(:project) { create(:project, status: :draft) }

  context 'when changing to a valid status' do
    it 'changes the project status' do
      service = described_class.new(project: project, user: user, new_status: :in_progress)
      result = service.call

      expect(result).to be_success
      expect(project.reload.status).to eq('in_progress')
    end

    it 'creates a status change event' do
      service = described_class.new(project: project, user: user, new_status: :in_progress)

      expect { service.call }.to change { Event.count }.by(1)

      event = Event.last
      expect(event.user).to eq(user)
      expect(event.project).to eq(project)
      expect(event.eventable).to be_a(StatusChange)

      status_change = event.eventable
      expect(status_change.old_status).to eq('draft')
      expect(status_change.new_status).to eq('in_progress')
    end
  end

  context 'when the new status is invalid' do
    it 'returns a failure response' do
      service = described_class.new(project: project, user: user, new_status: :invalid_status)
      result = service.call

      expect(result).not_to be_success
      expect(project.reload.status).to eq('draft')
    end
  end

  context 'when the new status is the same as the current status' do
    it 'returns a failure response without changing anything' do
      service = described_class.new(project: project, user: user, new_status: :draft)
      result = service.call

      expect(result).not_to be_success
      expect(project.reload.status).to eq('draft')
      expect(Event.count).to eq(0)
    end
  end

  context 'when there is a database error' do
    it 'returns a failure response when StatusChange fails to save' do
      service = described_class.new(project: project, user: user, new_status: :in_progress)

      allow_any_instance_of(StatusChange).to receive(:save!).and_raise(ActiveRecord::RecordInvalid.new(StatusChange.new))

      result = service.call

      expect(result).not_to be_success
      expect(project.reload.status).to eq('draft')
    end

    it 'returns a failure response when Project fails to save and rolls back transaction' do
      service = described_class.new(project: project, user: user, new_status: :in_progress)

      status_change_count = StatusChange.count

      allow(project).to receive(:update!).and_raise(ActiveRecord::RecordInvalid.new(project))

      result = service.call

      expect(result).not_to be_success
      expect(project.reload.status).to eq('draft')

      expect(StatusChange.count).to eq(status_change_count)
    end
  end
end
