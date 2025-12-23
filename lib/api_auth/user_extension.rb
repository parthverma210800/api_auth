module ApiAuth
  module UserExtension
    extend ActiveSupport::Concern

    included do
      has_many :api_tokens, class_name: "ApiAuth::ApiToken", dependent: :destroy
    end

    def generate_api_token
      api_tokens.create!(
        token: SecureRandom.hex(32),
        expires_at: Time.current + ApiAuth.token_expiry
      )
    end
  end
end

