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
CMD ["sh", "-c", "bundle exec rails runner 'name = %q{Vercel Neon Validation}; artist = Artist.create!(name: name, age: 30, gender: %q{Test}); raise %q{readback failed} unless Artist.find(artist.id).name == name; id = artist.id; artist.destroy!; raise %q{cleanup failed} if Artist.exists?(id); puts %q{NEON_WRITE_READ_DELETE_OK}' && exec bundle exec puma -C config/puma.rb"]
