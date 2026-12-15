require "test_helper"

class PodcastCatsControllerTest < ActionDispatch::IntegrationTest
  setup do
    @podcast_cat = podcast_cats(:one)
  end

  test "should get index" do
    get podcast_cats_url
    assert_response :success
  end

  test "should get new" do
    get new_podcast_cat_url
    assert_response :success
  end

  test "should create podcast_cat" do
    assert_difference("PodcastCat.count") do
      post podcast_cats_url, params: { podcast_cat: { name: @podcast_cat.name } }
    end

    assert_redirected_to podcast_cat_url(PodcastCat.last)
  end

  test "should show podcast_cat" do
    get podcast_cat_url(@podcast_cat)
    assert_response :success
  end

  test "should get edit" do
    get edit_podcast_cat_url(@podcast_cat)
    assert_response :success
  end

  test "should update podcast_cat" do
    patch podcast_cat_url(@podcast_cat), params: { podcast_cat: { name: @podcast_cat.name } }
    assert_redirected_to podcast_cat_url(@podcast_cat)
  end

  test "should destroy podcast_cat" do
    assert_difference("PodcastCat.count", -1) do
      delete podcast_cat_url(@podcast_cat)
    end

    assert_redirected_to podcast_cats_url
  end
end
