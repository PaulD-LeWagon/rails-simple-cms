Rails.application.routes.draw do
  # Define your application routes per the DSL in https://guides.rubyonrails.org/routing.html

  # # Reveal health status on /up that returns 200 if the app boots with no exceptions, otherwise 500.
  # # Can be used by load balancers and uptime monitors to verify that the app is live.
  # get "up" => "rails/health#show", as: :rails_health_check

  # # Render dynamic PWA files from app/views/pwa/*
  # get "service-worker" => "rails/pwa#service_worker", as: :pwa_service_worker
  # get "manifest" => "rails/pwa#manifest", as: :pwa_manifest

  # Pages routes
  #resources :pages, param: :slug
  # Root path for your public facing site (optional) route ("/")
  # root "pages#index", as: :root
  root "pages#show", slug: "home", as: :home
  # Dynamic pages based on slug
  get "/:slug", to: "pages#show", as: :page,
                constraints: ->(request) {
                  !request.path.starts_with?("/admin") && Page.exists?(slug: request.params[:slug]) # , published: true
                }

  # Admin routes (keep these separate or namespaced)
  namespace :admin do
    resources :pages, param: :slug do
      # For separate creation if needed
      resources :content_blocks
    end
  end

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

  # # Custom addition: API routes
  # namespace :api do
  #   namespace :v1 do
  #     resources :pages, only: [:index, :show]
  #     resources :content_blocks, only: [:index, :show]
  #   end
  # end
end
