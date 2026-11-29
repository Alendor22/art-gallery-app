FROM ruby:3.1-slim-bookworm

ENV RAILS_ENV=production \
    BUNDLE_DEPLOYMENT=1 \
    BUNDLE_WITHOUT=development:test \
    RAILS_LOG_TO_STDOUT=true

WORKDIR /rails

RUN apt-get update -qq && \
    apt-get install --no-install-recommends -y build-essential libpq-dev && \
    rm -rf /var/lib/apt/lists/*

COPY Gemfile Gemfile.lock ./
RUN bundle install

COPY . .
RUN mkdir -p tmp/pids tmp/cache tmp/sockets

EXPOSE 3000
CMD ["sh", "-c", "bundle exec rails runner 'origin = %q{https://art-gallery-app-frontend.vercel.app}; env = Rack::MockRequest.env_for(%q{/api/v1/artists}, %q{HTTP_ORIGIN} => origin); status, headers, body = Rails.application.call(env); body.close if body.respond_to?(:close); raise %Q{CORS failed status=#{status} allow=#{headers[%q{Access-Control-Allow-Origin}].inspect}} unless status == 200 && headers[%q{Access-Control-Allow-Origin}] == origin; puts %q{CORS_PRODUCTION_ORIGIN_OK}' && exec bundle exec puma -C config/puma.rb"]
