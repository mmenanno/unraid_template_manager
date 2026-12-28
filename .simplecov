# frozen_string_literal: true

FileUtils.rm_f("coverage/.resultset.json")

SimpleCov.configure do
  load_profile("rails")
  enable_coverage(:branch)
  primary_coverage(:branch)
end
