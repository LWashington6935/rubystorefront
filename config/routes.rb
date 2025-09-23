# config/routes.rb
Rails.application.routes.draw do
  # Home → Shopify product grid
  root "products#index"

  # Webhooks endpoint (optional; configure in Shopify admin)
  post "/webhooks/:topic", to: "webhooks#receive"

  # Health check (optional)
  get "/up", to: proc { [200, { "Content-Type" => "text/plain" }, ["ok"]] }
end
