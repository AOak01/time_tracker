Rails.application.routes.draw do
  root "projects#index"

  resources :projects do
    resources :time_entries, only: [ :index, :new, :create, :destroy, :edit, :update ]
  end
end
