allowed_origins = ENV.fetch("FRONTEND_ORIGIN", Rails.env.production? ? "" : "http://localhost:5173").split(",").map(&:strip).reject(&:empty?)

Rails.application.config.middleware.insert_before 0, Rack::Cors do
  unless allowed_origins.empty?
    allow do
      origins(*allowed_origins)
      resource "/api/*", headers: :any, methods: %i[get post put patch delete options head]
    end
  end
end
