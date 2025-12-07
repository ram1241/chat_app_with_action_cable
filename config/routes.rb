Rails.application.routes.draw do

  mount ActionCable.server => '/cable'

  # devise_for :users
  # devise_scope :user do
  #   get '/users/sign_out' => 'devise/sessions#destroy'
  # end
  devise_for :users, controllers: {
    registrations: 'users',
    sessions: 'users/sessions'
  }
  devise_scope :user do
    get 'users/:id', to: 'users#show', as: :user, constraints: { id: /\d+/ }
  end
  # resources :users, only: [:show]

  resources :rooms do
    resources :messages
  end
  root 'rooms#index'



  # For details on the DSL available within this file, see https://guides.rubyonrails.org/routing.html
end
