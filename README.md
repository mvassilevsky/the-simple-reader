# The Simple Reader

[www.thesimplereader.com](https://www.thesimplereader.com/)

A minimalistic RSS reader built on Ruby on Rails.

# Requirements
* Ruby 3.4
* Rails 8.1
* Postgres
* Sidekiq (needs Redis; only for the hourly feed refresh)

No Node.js or Yarn is needed: JavaScript and SCSS go through the Rails asset pipeline.

# Running locally
```
bundle install
bin/rails db:prepare
bin/rails server
```
