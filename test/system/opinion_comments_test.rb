require "application_system_test_case"

class OpinionCommentsTest < ApplicationSystemTestCase
  setup do
    @opinion_comment = opinion_comments(:one)
  end

  test "visiting the index" do
    visit opinion_comments_url
    assert_selector "h1", text: "Opinion comments"
  end

  test "should create opinion comment" do
    visit opinion_comments_url
    click_on "New opinion comment"

    fill_in "Content", with: @opinion_comment.content
    fill_in "Opinion", with: @opinion_comment.opinion_id
    click_on "Create Opinion comment"

    assert_text "Opinion comment was successfully created"
    click_on "Back"
  end

  test "should update Opinion comment" do
    visit opinion_comment_url(@opinion_comment)
    click_on "Edit this opinion comment", match: :first

    fill_in "Content", with: @opinion_comment.content
    fill_in "Opinion", with: @opinion_comment.opinion_id
    click_on "Update Opinion comment"

    assert_text "Opinion comment was successfully updated"
    click_on "Back"
  end

  test "should destroy Opinion comment" do
    visit opinion_comment_url(@opinion_comment)
    click_on "Destroy this opinion comment", match: :first

    assert_text "Opinion comment was successfully destroyed"
  end
end
