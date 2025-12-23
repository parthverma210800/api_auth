# 🔐 ApiAuth

ApiAuth is a lightweight, plug-and-play **token-based API authentication gem for Ruby on Rails**.
It is designed for **API-first applications** and works seamlessly with **Devise** as well as non-Devise setups.

No JWT. No heavy dependencies. Simple, secure, and extensible.

---

## ✨ Features

- Token-based API authentication
- Token expiration support
- Works with Devise and non-Devise apps
- Easy Rails generator setup
- Uses `Authorization: Bearer <token>` header
- Clean and extensible architecture

---

## 📦 Installation

Add to your Rails application's `Gemfile`:

```ruby
gem "api_auth"
bundle install
rails generate api_auth:install
rails db:migrate
```

Configure the gem in config/initializers/api_auth.rb(if required custom expiry time):
```
ApiAuth.configure do |config|
  config.token_expiry = 7.days
end
```

Protecting API Endpoints
```
Include the authentication concern:

class Api::V1::BaseController < ApplicationController
  include ApiAuth::TokenAuthentication
end
```

Example cURL Request
```
curl -X GET \
  -H "Authorization: Bearer YOUR_API_TOKEN" \
  http://localhost:3000/api/v1/profile
```
