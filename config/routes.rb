Rails.application.routes.draw do
  get "home/index"
  # Головна сторінка з нашим дизайном
  root 'home#index'

  # API для роботи з постами
  namespace :api do
    resources :posts, only: [:index, :create, :update, :destroy]
  end
end