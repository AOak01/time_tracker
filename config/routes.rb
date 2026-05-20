Rails.application.routes.draw do
  root "projects#index"

  resources :projects do
    resources :time_entries, only: [ :new, :create ]
  end

  resources :time_entries, only: [ :index, :destroy ]
end
