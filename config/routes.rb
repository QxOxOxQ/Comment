Rails.application.routes.draw do
  get "up" => "rails/health#show", as: :rails_health_check

  get 'login', to: 'sessions#new'
  post 'login', to: 'sessions#create'
  delete 'logout', to: 'sessions#destroy'

  root "projects#index"

  resources :projects, except: [:edit, :update] do
    resources :comments, only: [:create]
    resources :status_changes, only: [:create]
  end
end
