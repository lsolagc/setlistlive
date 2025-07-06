require "test_helper"

class UserSongsControllerTest < ActionDispatch::IntegrationTest
  test "should get index" do
    get user_songs_index_url
    assert_response :success
  end

  test "should get new" do
    get user_songs_new_url
    assert_response :success
  end

  test "should get destroy" do
    get user_songs_destroy_url
    assert_response :success
  end
end
