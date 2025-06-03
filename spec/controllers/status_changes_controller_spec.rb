require 'rails_helper'

RSpec.describe StatusChangesController, type: :controller do
  let(:user) { create(:user) }
  let(:project) { create(:project, status: 'draft') }
  let(:valid_attributes) {
    { status: 'in_progress' }
  }

  before do
    allow(controller).to receive(:current_user).and_return(user)
    allow(controller).to receive(:require_authentication).and_return(true)
  end

  describe "POST #create" do
    context "with valid params" do
      it "calls the Projects::ChangeStatus service" do
        service_instance = instance_double(Projects::ChangeStatus)
        service_result = double(success?: true)
        
        expect(Projects::ChangeStatus).to receive(:new).with(
          project: project,
          user: user,
          new_status: 'in_progress'
        ).and_return(service_instance)
        
        expect(service_instance).to receive(:call).and_return(service_result)
        
        post :create, params: { project_id: project.to_param, project: valid_attributes }
      end

      it "redirects to the project with success notice when service succeeds" do
        service_instance = instance_double(Projects::ChangeStatus)
        service_result = double(success?: true)
        
        allow(Projects::ChangeStatus).to receive(:new).and_return(service_instance)
        allow(service_instance).to receive(:call).and_return(service_result)
        
        post :create, params: { project_id: project.to_param, project: valid_attributes }
        
        expect(response).to redirect_to(project)
        expect(flash[:notice]).to eq('Project status was successfully updated.')
      end
    end

    context "with service failure" do
      it "redirects to the project with error alert when service fails" do
        service_instance = instance_double(Projects::ChangeStatus)
        service_result = double(success?: false, errors: ['Error message'])
        
        allow(Projects::ChangeStatus).to receive(:new).and_return(service_instance)
        allow(service_instance).to receive(:call).and_return(service_result)
        
        post :create, params: { project_id: project.to_param, project: valid_attributes }
        
        expect(response).to redirect_to(project)
        expect(flash[:alert]).to eq('Error message')
      end
    end
  end
end