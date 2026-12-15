require "application_system_test_case"

class PodcastCatsTest < ApplicationSystemTestCase
  setup do
    @podcast_cat = podcast_cats(:one)
  end

  test "visiting the index" do
    visit podcast_cats_url
    assert_selector "h1", text: "Podcast cats"
  end

  test "should create podcast cat" do
    visit podcast_cats_url
    click_on "New podcast cat"

    fill_in "Name", with: @podcast_cat.name
    click_on "Create Podcast cat"

    assert_text "Podcast cat was successfully created"
    click_on "Back"
  end

  test "should update Podcast cat" do
    visit podcast_cat_url(@podcast_cat)
    click_on "Edit this podcast cat", match: :first

    fill_in "Name", with: @podcast_cat.name
    click_on "Update Podcast cat"

    assert_text "Podcast cat was successfully updated"
    click_on "Back"
  end

  test "should destroy Podcast cat" do
    visit podcast_cat_url(@podcast_cat)
    click_on "Destroy this podcast cat", match: :first

    assert_text "Podcast cat was successfully destroyed"
  end
end
