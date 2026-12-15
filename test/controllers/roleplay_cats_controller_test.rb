require "test_helper"

class RoleplayCatsControllerTest < ActionDispatch::IntegrationTest
  setup do
    @roleplay_cat = roleplay_cats(:one)
  end

  test "should get index" do
    get roleplay_cats_url
    assert_response :success
  end

  test "should get new" do
    get new_roleplay_cat_url
    assert_response :success
  end

  test "should create roleplay_cat" do
    assert_difference("RoleplayCat.count") do
      post roleplay_cats_url, params: { roleplay_cat: { name: @roleplay_cat.name } }
    end

    assert_redirected_to roleplay_cat_url(RoleplayCat.last)
  end

  test "should show roleplay_cat" do
    get roleplay_cat_url(@roleplay_cat)
    assert_response :success
  end

  test "should get edit" do
    get edit_roleplay_cat_url(@roleplay_cat)
    assert_response :success
  end

  test "should update roleplay_cat" do
    patch roleplay_cat_url(@roleplay_cat), params: { roleplay_cat: { name: @roleplay_cat.name } }
    assert_redirected_to roleplay_cat_url(@roleplay_cat)
  end

  test "should destroy roleplay_cat" do
    assert_difference("RoleplayCat.count", -1) do
      delete roleplay_cat_url(@roleplay_cat)
    end

    assert_redirected_to roleplay_cats_url
  end
end
