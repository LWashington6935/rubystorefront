# config/puma.rb

threads_count = Integer(ENV.fetch("RAILS_MAX_THREADS", 5))
threads threads_count, threads_count

port        ENV.fetch("PORT", 3000)
environment ENV.fetch("RAILS_ENV", "development")
pidfile     ENV.fetch("PIDFILE", "tmp/pids/server.pid")

# ---- Windows fix: tell Puma how to restart (and we disable the tmp_restart plugin) ----
restart_command "ruby bin/rails"
# plugin :tmp_restart   # <-- DISABLED on Windows to avoid immediate restart loops
# ---------------------------------------------------------------------------------------

if ENV["WEB_CONCURRENCY"]
  workers Integer(ENV["WEB_CONCURRENCY"])
  preload_app!
end
