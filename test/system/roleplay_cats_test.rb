require "application_system_test_case"

class RoleplayCatsTest < ApplicationSystemTestCase
  setup do
    @roleplay_cat = roleplay_cats(:one)
  end

  test "visiting the index" do
    visit roleplay_cats_url
    assert_selector "h1", text: "Roleplay cats"
  end

  test "should create roleplay cat" do
    visit roleplay_cats_url
    click_on "New roleplay cat"

    fill_in "Name", with: @roleplay_cat.name
    click_on "Create Roleplay cat"

    assert_text "Roleplay cat was successfully created"
    click_on "Back"
  end

  test "should update Roleplay cat" do
    visit roleplay_cat_url(@roleplay_cat)
    click_on "Edit this roleplay cat", match: :first

    fill_in "Name", with: @roleplay_cat.name
    click_on "Update Roleplay cat"

    assert_text "Roleplay cat was successfully updated"
    click_on "Back"
  end

  test "should destroy Roleplay cat" do
    visit roleplay_cat_url(@roleplay_cat)
    click_on "Destroy this roleplay cat", match: :first

    assert_text "Roleplay cat was successfully destroyed"
  end
end
