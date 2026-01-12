Rails.application.routes.draw do
  get 'users/new'
  get 'users/create'
  get    "/login",  to: "sessions#new"
  post   "/login",  to: "sessions#create"
  delete "/logout", to: "sessions#destroy"

  resources :blogs, except: [:show]
  resources :users, only: [:new, :create]
  resources :blogs do
    member do
      patch :pin
      patch :unpin
    end
  end  


  root "users#new"

end
