require_relative "boot"

require "rails/all"

Bundler.require(*Rails.groups)

module HotelRooms
  class Application < Rails::Application
    config.load_defaults 7.1

    # Time zone
    config.time_zone = "Paris"
    config.active_record.default_timezone = :utc

    # Locales
    config.i18n.default_locale = :fr
    config.i18n.available_locales = [:fr, :en]
    config.i18n.load_path += Dir[Rails.root.join("config", "locales", "**", "*.{rb,yml}")]

    # Generators
    config.generators do |g|
      g.orm :active_record, primary_key_type: :uuid
      g.test_framework :rspec,
        fixtures: false,
        view_specs: false,
        helper_specs: false,
        routing_specs: false
      g.factory_bot suffix: "factory"
      g.stylesheets false
      g.javascripts false
      g.helper false
    end

    # Active Job
    config.active_job.queue_adapter = :sidekiq

    # Autoload paths
    config.autoload_paths += %W[#{config.root}/app/services]
    config.autoload_paths += %W[#{config.root}/lib]
  end
end
