require_relative '../test_helper'

class PictureTest < ActiveSupport::TestCase
  fixtures :users

  setup do
    GemavatarTestHelper.load_fixtures(:pictures)
  end

  def test_old_picture
    Setting.plugin_redmine_gemavatar = { 'refresh_days' => '2' }
    assert Picture.find(1).old?
  end
end
