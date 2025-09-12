# config/initializers/shopify_csp_middleware.rb

class ShopifyCSPMiddleware
  def initialize(app)
    @app = app
  end

  def call(env)
    status, headers, response = @app.call(env)
    
    # Configurar CSP manualmente para evitar el bug de Rails 7.2.x con frame_ancestors
    csp_directives = [
      "default-src 'self' https:",
      "font-src 'self' https: data:",
      "img-src 'self' https: data:",
      "object-src 'none'",
      "script-src 'self' https:",
      "style-src 'self' https: 'unsafe-inline'",
      "frame-ancestors https://*.myshopify.com https://admin.shopify.com http://127.0.0.1:3000 http://localhost:3000",
      "connect-src 'self' https: https://*.myshopify.com https://admin.shopify.com"
    ]
    
    headers["Content-Security-Policy"] = csp_directives.join("; ")
    
    [status, headers, response]
  end
end

# Registrar el middleware
Rails.application.config.middleware.use ShopifyCSPMiddleware