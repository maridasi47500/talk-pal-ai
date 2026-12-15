require "application_system_test_case"

class MasterpiecesTest < ApplicationSystemTestCase
  setup do
    @masterpiece = masterpieces(:one)
  end

  test "visiting the index" do
    visit masterpieces_url
    assert_selector "h1", text: "Masterpieces"
  end

  test "should create masterpiece" do
    visit masterpieces_url
    click_on "New masterpiece"

    fill_in "Character", with: @masterpiece.character_id
    fill_in "Pic", with: @masterpiece.pic
    fill_in "Piece type", with: @masterpiece.piece_type
    fill_in "Title", with: @masterpiece.title
    fill_in "Url", with: @masterpiece.url
    click_on "Create Masterpiece"

    assert_text "Masterpiece was successfully created"
    click_on "Back"
  end

  test "should update Masterpiece" do
    visit masterpiece_url(@masterpiece)
    click_on "Edit this masterpiece", match: :first

    fill_in "Character", with: @masterpiece.character_id
    fill_in "Pic", with: @masterpiece.pic
    fill_in "Piece type", with: @masterpiece.piece_type
    fill_in "Title", with: @masterpiece.title
    fill_in "Url", with: @masterpiece.url
    click_on "Update Masterpiece"

    assert_text "Masterpiece was successfully updated"
    click_on "Back"
  end

  test "should destroy Masterpiece" do
    visit masterpiece_url(@masterpiece)
    click_on "Destroy this masterpiece", match: :first

    assert_text "Masterpiece was successfully destroyed"
  end
end
