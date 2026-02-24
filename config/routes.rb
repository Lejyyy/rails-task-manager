Rails.application.routes.draw do
  get "up" => "rails/health#show", as: :rails_health_check

  get "/tasks", to: "tasks#index"

  get "tasks/new", to: "tasks#new", as: :new_task

  get "tasks/:id", to: "tasks#show", as: :task

  post "tasks", to: "tasks#create", as: :task_create

  get "tasks/:id/edit", to: "tasks#edit", as: :task_edit

  patch "tasks/:id", to: "tasks#update", as: :task_update

  delete "tasks/:id", to: "tasks#destroy", as: :task_delete
end
