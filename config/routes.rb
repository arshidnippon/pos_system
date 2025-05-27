# config/routes.rb
Rails.application.routes.draw do
  # Move this line before authenticated block
  devise_for :users, controllers: {
    sessions: 'users/sessions',
    passwords: 'users/passwords'
  }

  authenticated :user do
    root to: 'dashboards#index', as: :authenticated_root
  end
  
  unauthenticated do
    root to: 'devise/sessions#new'
  end

  # Products
  resources :products do
    member do
      get :qr_code
      post :scan # For processing QR scans
    end
    collection do
      get :bulk_edit
      patch :bulk_update
    end
  end

  # Inventory
  resources :inventories, only: [] do
    collection do
      get :check
      post :scan
      patch :update_stock
    end
  end

  # Sales
  resources :sales do
    collection do
      post :add_product
      get :cart
      delete :clear_cart
    end
    member do
      get :receipt
    end
  end

  # Reports
  resources :reports, only: [] do
    collection do
      get :sales
      get :inventory
      get :products
    end
  end

  # Notifications
  resources :notifications, only: [:index, :show] do
    collection do
      post :mark_all_as_read
    end
    member do
      post :mark_as_read
    end
  end

  # API Endpoints (for mobile scanning)
  namespace :api do
    namespace :v1 do
      post 'products/scan', to: 'products#scan'
      resources :products, only: [:index, :show]
    end
  end

  # Admin
  namespace :admin do
    resources :users
    resources :settings, only: [:index, :update]
  end

  namespace :api do
    namespace :v1 do
      post '/login', to: 'sessions#create'
      resources :products
    end
  end

  # Health check
  get 'up', to: 'health#show', as: :health_check

  # Error pages
  match '/404', to: 'errors#not_found', via: :all
  match '/500', to: 'errors#internal_server_error', via: :all

  # Catch-all for undefined routes (keep this last)
  match '*unmatched', to: 'errors#not_found', via: :all
end