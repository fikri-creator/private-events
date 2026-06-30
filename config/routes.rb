Rails.application.routes.draw do
  devise_for :users

  resources :events do
    member do
      post :toggle_visibility
    end
    resources :attendances, only: [:create, :destroy], controller: 'event_attendances'
    resources :invitations, only: [:create, :destroy], controller: 'event_invitations'
  end
  resources :users, only: [:show]

  root 'events#index'
end
