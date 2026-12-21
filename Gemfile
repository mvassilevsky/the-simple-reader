source 'https://rubygems.org'

ruby file: '.ruby-version'

gem 'rails', '~> 8.1.0'
# Use postgresql as the database for Active Record
gem 'pg', '~> 1.1'
# Use Puma as the app server
gem 'puma', '>= 5.0'
# Classic asset pipeline: serves app/assets (SCSS via Dart Sass, plus JavaScript)
gem 'sprockets-rails'
gem 'dartsass-sprockets'
# jQuery for the asset pipeline (rails-ujs ships with Rails itself)
gem 'jquery-rails'
# Build JSON APIs with ease. Read more: https://github.com/rails/jbuilder
gem 'jbuilder'

# Reduces boot times through caching; required in config/boot.rb
gem 'bootsnap', require: false

gem 'devise'
gem 'feedjira'
gem 'httparty'
gem 'sidekiq'
gem 'sidekiq-scheduler'
# Windows does not include zoneinfo files, so bundle the tzinfo-data gem
gem 'tzinfo-data', platforms: %i[windows jruby]
# Ruby's own Windows registry code loads fiddle, which leaves the default gems in Ruby 3.5
gem 'fiddle', platforms: :windows
# Pagy 5+ changed its API; the views and initializer use the 4.x API
gem 'pagy', '~> 4.10'

group :development, :test do
  # Call 'debugger' anywhere in the code to stop execution and get a debugger console
  gem 'debug', platforms: %i[mri windows], require: 'debug/prelude'
end

group :development do
  # Access an interactive console on exception pages or by calling 'console' anywhere in the code.
  gem 'web-console'
  # Annotates models, tests and fixtures with the schema (successor to the annotate gem)
  gem 'annotaterb'
end

group :test do
  # Adds support for Capybara system testing and selenium driver
  gem 'capybara'
  gem 'selenium-webdriver'
end
