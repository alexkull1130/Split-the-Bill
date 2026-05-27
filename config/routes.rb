Rails.application.routes.draw do
  get "expenses/index"
  get "expenses/show"
  get "expenses/new"
  get "expenses/create"
  get "expenses/edit"
  get "expenses/update"
  get "expenses/destroy"
  root "static_pages#home"
  get 'admin', to: 'admin#index'
  get  'help',  to: 'static_pages#help'
  get  'about', to: 'static_pages#about'
  get  'link',  to: 'static_pages#link'


  #------------------------------------------------------
  get    'signup', to: 'users#new'
  get    'login',  to: 'sessions#new'
  post   'login',  to: 'sessions#create'
  get    'logout', to: 'sessions#destroy'
  
  #------------------------------------------------------
  get    'users',          to: 'users#index'
  get    'users/new',      to: 'users#new',    as: 'new_user'
  get    'users/:id',      to: 'users#show',   as: 'user'
  post   'users',          to: 'users#create'
  delete 'users/:id',      to: 'users#destroy'
  get    'users/:id/edit', to: 'users#edit',   as: 'edit_user'
  patch  'users/:id',      to: 'users#update'

  #------------------------------------------------------
  get    'trips',          to: 'trips#index'
  get    'trips/new',      to: 'trips#new',    as: 'new_trip'
  get    'trips/:id',      to: 'trips#show',   as: 'trip'
  post   'trips',          to: 'trips#create'
  delete 'trips/:id',      to: 'trips#destroy'
  get    'trips/:id/edit', to: 'trips#edit',   as: 'edit_trip'
  patch  'trips/:id',      to: 'trips#update'
  get 'trips/:trip_id/expenses', to: 'expenses#index', as: 'trip_expenses'
  get 'trips/:trip_id/expenses/new', to: 'expenses#new', as: 'new_trip_expense'
  post 'trips/:trip_id/expenses', to: 'expenses#create'
end
