# frozen_string_literal: true

# Be sure to restart your server when you modify this file.

# Define an application-wide content security policy.
# See the Securing Rails Applications Guide for more information:
# https://guides.rubyonrails.org/security.html#content-security-policy-header

Rails.application.configure do
  # Shakapacker dev server (bin/shakapacker-dev-server)
  dev_server = Rails.env.development? ? ["http://localhost:3035"] : []
  dev_socket = Rails.env.development? ? ["ws://localhost:3035"] : []

  config.content_security_policy do |policy|
    policy.default_src(:none)
    policy.script_src(:self, *dev_server)
    policy.style_src(:self, *dev_server)
    policy.img_src(:self, :data, *dev_server)
    policy.font_src(:self, :data, *dev_server)
    policy.connect_src(:self, *dev_server, *dev_socket)
    policy.manifest_src(:self)
    policy.base_uri(:none)
    policy.form_action(:self)
    policy.frame_ancestors(:none)
  end

  # Per-request nonces, so the development tools that inject inline
  # scripts/styles (web-console, rack-mini-profiler) keep working. The app
  # itself has no inline scripts or styles.
  config.content_security_policy_nonce_generator = ->(_request) { SecureRandom.base64(16) }
  config.content_security_policy_nonce_directives = %w[script-src style-src]
end
