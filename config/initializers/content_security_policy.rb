# # config/initializers/content_security_policy.rb
# Rails.application.config.content_security_policy do |policy|
#   policy.default_src :self, :https
#   policy.font_src    :self, :https, :data
#   policy.img_src     :self, :https, :data
#   policy.object_src  :none
#   policy.script_src  :self, :https
#   policy.style_src   :self, :https, :unsafe_inline
  
#   # Agregar cada frame ancestor por separado
#   policy.frame_ancestors "https://*.myshopify.com"
#   policy.frame_ancestors "https://admin.shopify.com"  
#   policy.frame_ancestors "http://127.0.0.1:3000"
#   policy.frame_ancestors "http://localhost:3000"
  
#   policy.connect_src :self, :https, "https://*.myshopify.com", "https://admin.shopify.com"
# end

# Rails.application.config.content_security_policy_nonce_generator = ->(request) { request.session.id.to_s }
# Rails.application.config.content_security_policy_nonce_directives = %w(script-src style-src)