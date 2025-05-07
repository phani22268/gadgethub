Rails.application.routes.draw do
  get "payments/new"
  get "payments/create"
  get "payments/thank_you"
  resources :line_items
  resources :carts

  # ✅ Corrected spelling from "gellary" to "gallery"
  get "gallery/index"
  get "gallery/search"
  get "gallery/checkbox"

  delete 'carts/:id/empty', to: 'carts#empty', as: :empty_cart

  resources :stores
  resources :carts, only: [:show]


  get "admin/login"
  post "admin/login"

  devise_for :users

  get "home/index"

  # Health check and PWA
  get "up" => "rails/health#show", as: :rails_health_check
  get "service-worker" => "rails/pwa#service_worker", as: :pwa_service_worker
  get "manifest" => "rails/pwa#manifest", as: :pwa_manifest

  resources :payments, only: [:new, :create] do
    collection do
      get 'thank_you'
    end
  end

  resources :line_items do
    collection do
      get :search
    end
  end
  
  
  # Root path
  root "gellary#index"
end
