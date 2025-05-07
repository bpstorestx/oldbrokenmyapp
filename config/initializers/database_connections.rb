# This initializer ensures Rails uses the primary database connection
# for all databases in production (cable, queue, cache, etc.)
#
# Since Heroku only provides a single PostgreSQL database, we need to
# ensure that all Rails components use this database instead of trying
# to connect to separate databases.

if Rails.env.production?
  Rails.application.config.to_prepare do
    # Ensure database configuration happens before application initialization
    ActiveRecord::Base.establish_connection(
      ActiveRecord::Base.configurations.configs_for(env_name: Rails.env, name: :primary).configuration_hash
    )
    
    # Make sure all connection specifications use the primary connection
    ActiveRecord::Base.connection_handler.establish_connection(
      ActiveRecord::Base.configurations.configs_for(env_name: Rails.env, name: :primary).configuration_hash,
      role: 'writing'
    )
  end
end 