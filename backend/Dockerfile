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
CMD ["sh", "-c", "bundle exec rails runner '[[%q{Guernica},%q{Pablo Picaso}],[%q{The Starry Night},%q{Vincent Van Gogh}],[%q{Boxer},%q{Jean-Michel Basquiat}],[%q{The Marriage of Heaven and Hell},%q{Keith Harring}]].each { |title,name| artist=Artist.find_by!(name:name); rows=Painting.where(title:title,artist:artist).order(:id); rows.offset(1).delete_all }; puts %q{SEED_DUPLICATES_CLEANED}' && exec bundle exec puma -C config/puma.rb"]
