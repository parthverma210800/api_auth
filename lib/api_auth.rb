require "rails"
require "active_record"

require "api_auth/version"
require "api_auth/engine"
require "api_auth/api_token"
require "api_auth/token_authentication"
require "api_auth/user_extension"

module ApiAuth
  mattr_accessor :token_expiry
  self.token_expiry = 7.days

  def self.configure
    yield self
  end
end
