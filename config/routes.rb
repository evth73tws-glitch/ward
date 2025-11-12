Rails.application.routes.draw do
  devise_for :users

  resources :items do
    resources :likes, only: [:create, :destroy]
    resources :comments, only: [:create]
  end 

  
  resources :users, only: [:show]

  get "up" => "rails/health#show", as: :rails_health_check
  get "service-worker" => "rails/pwa#service_worker", as: :pwa_service_worker
  get "manifest" => "rails/pwa#manifest", as: :pwa_manifest
   root 'items#index'

end