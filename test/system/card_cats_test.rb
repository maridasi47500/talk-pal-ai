require "application_system_test_case"

class CardCatsTest < ApplicationSystemTestCase
  setup do
    @card_cat = card_cats(:one)
  end

  test "visiting the index" do
    visit card_cats_url
    assert_selector "h1", text: "Card cats"
  end

  test "should create card cat" do
    visit card_cats_url
    click_on "New card cat"

    fill_in "Name", with: @card_cat.name
    fill_in "Pic", with: @card_cat.pic
    click_on "Create Card cat"

    assert_text "Card cat was successfully created"
    click_on "Back"
  end

  test "should update Card cat" do
    visit card_cat_url(@card_cat)
    click_on "Edit this card cat", match: :first

    fill_in "Name", with: @card_cat.name
    fill_in "Pic", with: @card_cat.pic
    click_on "Update Card cat"

    assert_text "Card cat was successfully updated"
    click_on "Back"
  end

  test "should destroy Card cat" do
    visit card_cat_url(@card_cat)
    click_on "Destroy this card cat", match: :first

    assert_text "Card cat was successfully destroyed"
  end
end
