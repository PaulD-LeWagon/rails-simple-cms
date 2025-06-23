Rails.application.routes.draw do
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # # Can be used by load balancers and uptime monitors to verify that the app is live.
  # get "up" => "rails/health#show", as: :rails_health_check

  # # Render dynamic PWA files from app/views/pwa/*
  # get "service-worker" => "rails/pwa#service_worker", as: :pwa_service_worker
  # get "manifest" => "rails/pwa#manifest", as: :pwa_manifest

  # Defines the root path route ("/")
  root "pages#home", as: :home
  # Pages routes
  resources :pages, param: :slug

  # # Custom addition: Devise routes for user authentication
  # devise_for :users, controllers: {
  #   registrations: "users/registrations",
  #   sessions: "users/sessions",
  #   passwords: "users/passwords"
  # }

  # # Custom addition: Pundit routes for authorization
  # resources :pages, only: [:index, :show] do
  #   resources :content_blocks, only: [:edit, :update, :destroy]
  # end

  # # Catch-all route for unmatched paths
  # match "*path", to: "application#not_found", via: :all

  # # Custom addition: Static pages
  # get "about", to: "static#about", as: :about
  # get "contact", to: "static#contact", as: :contact
  # get "privacy", to: "static#privacy", as: :privacy
  # get "terms", to: "static#terms", as: :terms
  # get "sitemap", to: "static#sitemap", as: :sitemap

  # # Custom addition: API routes
  # namespace :api do
  #   namespace :v1 do
  #     resources :pages, only: [:index, :show]
  #     resources :content_blocks, only: [:index, :show]
  #   end
  # end

  # # Custom addition: Admin routes
  # namespace :admin do
  #   resources :users, only: [:index, :show, :edit, :update, :destroy] do
  #     member do
  #       post "toggle_admin", to: "users#toggle_admin", as: :toggle_admin
  #     end
  #   end
  # end
  # # Custom addition: Search routes
  # get "search", to: "search#show", as: :search
  # # Custom addition: Error handling
  # match "/404", to: "errors#not_found", via: :all
  # match "/500", to: "errors#internal_server_error", via: :all
  # # Custom addition: Health check route
  # get "health", to: "health#show", as: :health_check
  # # Custom addition: Sitemap route
  # get "sitemap.xml", to: "sitemap#index", as: :sitemap_index
  # # Custom addition: RSS feed route
  # get "feed", to: "feed#index", as: :rss_feed
  # # Custom addition: Admin dashboard route
  # namespace :admin do
  #   get "dashboard", to: "dashboard#index", as: :dashboard
  # end
  # # Custom addition: User profile route
  # resources :users, only: [:show, :edit, :update] do
  #   member do
  #     get "profile", to: "users#profile", as: :profile
  #     patch "update_profile", to: "users#update_profile", as: :update_profile
  #   end
  # end
end
