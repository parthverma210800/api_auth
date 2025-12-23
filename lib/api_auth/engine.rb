require "rails/engine"

module ApiAuth
  class Engine < ::Rails::Engine
    initializer "api_auth.user_extension" do
      ActiveSupport.on_load(:active_record) do
        if defined?(User)
          User.include ApiAuth::UserExtension
        end
      end
    end
  end
end

