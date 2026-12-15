# Load the normal Redmine test helper
require File.expand_path('../../../../test/test_helper', __dir__)

# Load the plugin's own fixtures (Redmine core only loads test/fixtures of the core)
module GemavatarTestHelper
  PLUGIN_FIXTURE_PATH = File.expand_path('fixtures', __dir__)

  def self.load_fixtures(*names)
    ActiveRecord::FixtureSet.create_fixtures(PLUGIN_FIXTURE_PATH, names.map(&:to_s))
  end
end
