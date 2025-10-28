Rails.application.routes.draw do
  get "pages/home"
  resources :posts

  # Hotwire Native
  resources :configurations, only: [] do
    get :ios, on: :collection
  end

  get "up" => "rails/health#show", as: :rails_health_check
  root "posts#index"
end
