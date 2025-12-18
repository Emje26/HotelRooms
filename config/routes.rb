Rails.application.routes.draw do
  # Health check
  get "up" => "rails/health#show", as: :rails_health_check

  # Root
  root "pages#home"

  # Authentication
  resource :session, only: [:new, :create, :destroy]
  resource :registration, only: [:new, :create]
  get "login", to: "sessions#new", as: :login
  get "signup", to: "registrations#new", as: :signup
  delete "logout", to: "sessions#destroy", as: :logout

  # Password reset
  resources :password_resets, only: [:new, :create, :edit, :update], param: :token

  # Public resources
    resources :destinations, only: [:index, :show]

    resources :hotels, only: [:index, :show] do
    resources :rooms, only: [:index, :show], shallow: true
    resources :reviews, only: [:create, :destroy], shallow: true
  end

  # User bookings
  resources :bookings, only: [:index, :show, :new, :create] do
    member do
      patch :cancel
    end
  end

  # User profile
  resource :profile, only: [:show, :edit, :update]

  # Static pages
  get "about", to: "pages#about"
  get "contact", to: "pages#contact"
  get "terms", to: "pages#terms"
  get "privacy", to: "pages#privacy"

  # Admin namespace
  namespace :admin do
    root "dashboard#index"

    resources :dashboard, only: [:index]
    resources :hotels
    resources :rooms
    resources :bookings, only: [:index, :show, :update]
    resources :users, only: [:index, :show, :update, :destroy]
    resources :reviews, only: [:index, :destroy]
    resources :amenities
  end

  # API namespace (for future API)
  namespace :api do
    namespace :v1 do
      resources :hotels, only: [:index, :show] do
        resources :rooms, only: [:index, :show]
        get "availability", on: :member
      end
      resources :bookings, only: [:index, :show, :create]
    end
  end
end
