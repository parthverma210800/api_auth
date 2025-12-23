require "rails/generators"
require "rails/generators/migration"

module ApiAuth
  module Generators
    class InstallGenerator < Rails::Generators::Base
      include Rails::Generators::Migration

      source_root File.expand_path("templates", __dir__)

      desc "Installs ApiAuth (creates api_tokens migration and initializer)"

      def create_migration_file
        migration_template "create_api_tokens.rb", "db/migrate/create_api_tokens.rb"
      end

      def create_initializer
        create_file "config/initializers/api_auth.rb", <<~RUBY
          ApiAuth.configure do |config|
            config.token_expiry = 7.days
          end
        RUBY
      end

      # Required for migration_template
      def self.next_migration_number(dirname)
        @migration_number ||= Time.now.utc.strftime("%Y%m%d%H%M%S")
      end
    end
  end
end
