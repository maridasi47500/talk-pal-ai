require "test_helper"

class RoleplaysControllerTest < ActionDispatch::IntegrationTest
  setup do
    @roleplay = roleplays(:one)
  end

  test "should get index" do
    get roleplays_url
    assert_response :success
  end

  test "should get new" do
    get new_roleplay_url
    assert_response :success
  end

  test "should create roleplay" do
    assert_difference("Roleplay.count") do
      post roleplays_url, params: { roleplay: { pic: @roleplay.pic, roleplay_cat_id: @roleplay.roleplay_cat_id, scenario: @roleplay.scenario, title: @roleplay.title } }
    end

    assert_redirected_to roleplay_url(Roleplay.last)
  end

  test "should show roleplay" do
    get roleplay_url(@roleplay)
    assert_response :success
  end

  test "should get edit" do
    get edit_roleplay_url(@roleplay)
    assert_response :success
  end

  test "should update roleplay" do
    patch roleplay_url(@roleplay), params: { roleplay: { pic: @roleplay.pic, roleplay_cat_id: @roleplay.roleplay_cat_id, scenario: @roleplay.scenario, title: @roleplay.title } }
    assert_redirected_to roleplay_url(@roleplay)
  end

  test "should destroy roleplay" do
    assert_difference("Roleplay.count", -1) do
      delete roleplay_url(@roleplay)
    end

    assert_redirected_to roleplays_url
  end
end
