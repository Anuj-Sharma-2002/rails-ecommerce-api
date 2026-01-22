Rails.application.routes.draw do
  devise_for :users,
    path: '',
    path_names: {
      sign_in: 'login',
      sign_out: 'logout',
      registration: 'signup'
    },
    controllers: {
      sessions: 'users/sessions',
      registrations: 'users/registrations'
    }


  namespace :api do
    namespace :v1 do
      get 'dashboard', to: 'dashboard#index'
    end
  end

  namespace :api do
    namespace :v1 do
      resources :products
      resources :orders, only: [:create, :index]
    end
  end
end
