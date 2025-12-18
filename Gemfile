source "https://rubygems.org"
git_source(:github) { |repo| "https://github.com/#{repo}.git" }

ruby "3.2.2"

# Rails framework
gem "rails", "~> 7.1"

# Database
gem "pg", "~> 1.5"

# Web server
gem "puma", "~> 6.0"

# Asset pipeline
gem "sprockets-rails"
gem "importmap-rails"
gem "turbo-rails"
gem "stimulus-rails"

# CSS
gem "sassc-rails"

# JSON
gem "jbuilder"

# Authentication
gem "bcrypt", "~> 3.1.7"

# Pagination
gem "pagy", "~> 6.0"

# Background jobs
gem "sidekiq", "~> 7.0"

# Environment variables
gem "dotenv-rails", groups: [:development, :test]

# Image processing
gem "image_processing", "~> 1.2"

# Reduces boot times through caching
gem "bootsnap", require: false

# Time zones
gem "tzinfo-data", platforms: %i[mingw mswin x64_mingw jruby]

group :development, :test do
  # Debugging
  gem "debug", platforms: %i[mri mingw x64_mingw]
  gem "pry-rails"

  # Testing
  gem "rspec-rails", "~> 6.0"
  gem "factory_bot_rails"
  gem "faker"

  # Code quality
  gem "rubocop", require: false
  gem "rubocop-rails", require: false
  gem "rubocop-rspec", require: false

  # N+1 query detection
  gem "bullet"
end

group :development do
  gem "web-console"
  gem "rack-mini-profiler"
  gem "spring"
  gem "annotate"
  gem "better_errors"
  gem "binding_of_caller"
  gem "brakeman", require: false
end

group :test do
  gem "capybara"
  gem "selenium-webdriver"
  gem "database_cleaner-active_record"
  gem "shoulda-matchers"
  gem "simplecov", require: false
end
gem 'slim-rails'
