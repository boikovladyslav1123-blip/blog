Rails.application.routes.draw do
  mount RailsAdmin::Engine => "/admin", as: "rails_admin"
  devise_for :users
  root "articles#index"

  resources :articles do
    resources :comments, only: [ :create, :destroy ]
  end

  get "up" => "rails/health#show", as: :rails_health_check
end
