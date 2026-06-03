Rails.application.routes.draw do
  root "posts#index"

  get "/posts/new", to: "posts#new", as: :new_post
  get "/posts/:id", to: "posts#show", as: :post
  post "/posts", to: "posts#create", as: :posts
  get "/posts/:id/edit", to: "posts#edit", as: :edit_post
  patch "/posts/:id", to: "posts#update"

end
