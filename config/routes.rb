Rails.application.routes.draw do
  root "pages#home"
  
  # Health check
  get "up" => "rails/health#show", as: :rails_health_check
  
  # Contact inquiries
  resources :contact_inquiries, only: [:create]
  
  # API endpoints for dynamic content
  namespace :api do
    namespace :v1 do
      resources :projects, only: [:index]
      resources :testimonials, only: [:index]
      resources :services, only: [:index]
    end
  end
end
