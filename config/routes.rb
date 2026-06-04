Rails.application.routes.draw do
  root "posts#index"

  resources :posts do
    resource :cover_image, only: [ :destroy ], module: :posts
  end
  devise_for :users
end
