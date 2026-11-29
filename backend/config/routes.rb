Rails.application.routes.draw do
  get "/up", to: proc { [200, { "Content-Type" => "application/json" }, ['{"status":"ok"}']] }

  get "/db-check", to: proc {
    connection = ActiveRecord::Base.connection
    body = {
      connected: connection.active?,
      artists_table: connection.data_source_exists?("artists"),
      paintings_table: connection.data_source_exists?("paintings"),
      schema_migrations_table: connection.data_source_exists?("schema_migrations")
    }
    [200, { "Content-Type" => "application/json" }, [body.to_json]]
  rescue => error
    body = { connected: false, error_class: error.class.name }
    [503, { "Content-Type" => "application/json" }, [body.to_json]]
  }

  namespace :api do
    namespace :v1 do
      resources :paintings
      resources :artists
    end
  end
end
