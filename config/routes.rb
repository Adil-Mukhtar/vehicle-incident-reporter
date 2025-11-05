Rails.application.routes.draw do
  # Root route (homepage)
  root "dashboard#index"
  
  # Dashboard
  get "dashboard", to: "dashboard#index"
  
  # Incidents routes (RESTful)
  resources :incidents do
    member do
      patch :acknowledge  # PATCH /incidents/:id/acknowledge
      patch :resolve      # PATCH /incidents/:id/resolve
    end
    collection do
      get :map           # GET /incidents/map
    end
  end
  
  # Health check (for monitoring)
  get "up" => "rails/health#show", as: :rails_health_check
end