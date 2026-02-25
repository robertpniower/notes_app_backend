Rails.application.routes.draw do


  resources :projects, only: [:index, :show, :create, :update, :destroy] do
    resources :notes, only: [:index, :show, :create, :update, :destroy] do
      resources :note_versions, only: [:index, :show, :create, :update, :destroy]
    end
  end

  resources :categories, only: [:index, :create, :update, :destroy]

end
