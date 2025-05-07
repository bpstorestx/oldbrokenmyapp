# This initializer configures Rails to use the primary database connection
# for all databases in production (cable, queue, cache, etc.)
# Commenting out to avoid issues
# if Rails.env.production?
#   Rails.application.config.after_initialize do
#     # Override ActiveRecord connection handler to use the primary connection for all databases
#     ActiveRecord::Base.connects_to(
#       database: {
#         writing: :primary,
#         reading: :primary
#       }
#     )
#   end
# end 