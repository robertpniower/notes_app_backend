Rails.application.routes.draw do


  resources :projects, only: [:index, :show, :new, :create, :update, :destroy] do
    resources :notes, only: [:index, :show, :new, :create, :update, :destroy] do
      resources :note_versions, only: [:index, :show, :new, :create, :update, :destroy]
    end
  end

  resources :notes, only: [:index, :show] do
    resources :note_versions, only: [:index, :show]
  end

  resources :categories, only: [:index, :create, :update, :destroy]

end
