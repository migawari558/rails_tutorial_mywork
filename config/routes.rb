Rails.application.routes.draw do
  get "password_resets/new"
  get "password_resets/edit"
  # static page routes
  root "static_pages#home"
  get "/help", to: "static_pages#help"
  get "/about", to: "static_pages#about"
  get "/contact", to: "static_pages#contact"

  # users routes
  get "/signup", to: "users#new"
  resources :users

  # session routes
  get "/login", to: "sessions#new"
  post "/login", to: "sessions#create"
  delete "/logout", to: "sessions#destroy"

  # account activations routes
  resources :account_activations, only: [:edit]

  # password reset routes
  resources :password_resets, only: [:new, :create, :edit, :update]

  # microposts routes
  resources :microposts, only: [:create, :destroy]
  get '/microposts', to: 'static_pages#home'

  # following/followers
  resources :users do
    member do
      get :following, :followers
    end
  end
  resources :relationships,       only: [:create, :destroy]

  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # Can be used by load balancers and uptime monitors to verify that the app is live.
  get "up" => "rails/health#show", as: :rails_health_check

  # Render dynamic PWA files from app/views/pwa/*
  get "service-worker" => "rails/pwa#service_worker", as: :pwa_service_worker
  get "manifest" => "rails/pwa#manifest", as: :pwa_manifest

  # Defines the root path route ("/")
  # root "posts#index"
end
