# The Simple Reader

[www.thesimplereader.com](https://www.thesimplereader.com/)

A minimalistic RSS reader built on Ruby on Rails.

# Requirements
* Ruby 3.4
* Rails 8.1
* Postgres

No Node.js, Yarn or Redis is needed: JavaScript and SCSS go through the Rails asset
pipeline, and background jobs run on Solid Queue, which stores them in Postgres.

# Running locally
```
bundle install
bin/rails db:prepare
bin/rails server
```

To also run background jobs, start Solid Queue in another terminal with
`bin/jobs start --mode async` (fork mode isn't available on Windows). The hourly feed
refresh is scheduled in `config/recurring.yml` for production only.

# Deploying (Heroku)
The `release` phase in the `Procfile` runs migrations. Set `SOLID_QUEUE_IN_PUMA=1` so
Solid Queue's supervisor runs inside the web dyno (see `config/puma.rb`); no worker
dyno or Redis add-on is needed.
