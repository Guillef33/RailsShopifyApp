Rails.application.routes.draw do
  mount ShopifyApp::Engine, at: '/'
  
  # Rutas de tu aplicación
  get '/products', to: 'products#index'
  
  # Health check y PWA
  get "up" => "rails/health#show", as: :rails_health_check
  get "service-worker" => "rails/pwa#service_worker", as: :pwa_service_worker
  get "manifest" => "rails/pwa#manifest", as: :pwa_manifest
  
  # Una sola ruta root
  root 'home#index'
end