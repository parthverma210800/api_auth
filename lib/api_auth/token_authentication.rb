module ApiAuth
  module TokenAuthentication
    extend ActiveSupport::Concern

    included do
      before_action :authenticate_api_user!
    end

    private

    def authenticate_api_user!
      header = request.headers["Authorization"]
      token = header&.split(" ")&.last

      return render json: { error: "Token missing" }, status: :unauthorized if token.blank?

      api_token = ApiAuth::ApiToken.find_by(token: token)

      return render json: { error: "Invalid token" }, status: :unauthorized unless api_token
      return render json: { error: "Token expired" }, status: :unauthorized if api_token.expires_at && api_token.expires_at < Time.current

      @current_user = api_token.user
    end

    def current_user
      @current_user
    end
  end
end

