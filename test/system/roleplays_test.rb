require "application_system_test_case"

class RoleplaysTest < ApplicationSystemTestCase
  setup do
    @roleplay = roleplays(:one)
  end

  test "visiting the index" do
    visit roleplays_url
    assert_selector "h1", text: "Roleplays"
  end

  test "should create roleplay" do
    visit roleplays_url
    click_on "New roleplay"

    fill_in "Pic", with: @roleplay.pic
    fill_in "Roleplay cat", with: @roleplay.roleplay_cat_id
    fill_in "Scenario", with: @roleplay.scenario
    fill_in "Title", with: @roleplay.title
    click_on "Create Roleplay"

    assert_text "Roleplay was successfully created"
    click_on "Back"
  end

  test "should update Roleplay" do
    visit roleplay_url(@roleplay)
    click_on "Edit this roleplay", match: :first

    fill_in "Pic", with: @roleplay.pic
    fill_in "Roleplay cat", with: @roleplay.roleplay_cat_id
    fill_in "Scenario", with: @roleplay.scenario
    fill_in "Title", with: @roleplay.title
    click_on "Update Roleplay"

    assert_text "Roleplay was successfully updated"
    click_on "Back"
  end

  test "should destroy Roleplay" do
    visit roleplay_url(@roleplay)
    click_on "Destroy this roleplay", match: :first

    assert_text "Roleplay was successfully destroyed"
  end
end
