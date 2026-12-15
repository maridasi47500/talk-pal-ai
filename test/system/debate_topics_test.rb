require "application_system_test_case"

class DebateTopicsTest < ApplicationSystemTestCase
  setup do
    @debate_topic = debate_topics(:one)
  end

  test "visiting the index" do
    visit debate_topics_url
    assert_selector "h1", text: "Debate topics"
  end

  test "should create debate topic" do
    visit debate_topics_url
    click_on "New debate topic"

    fill_in "Pic", with: @debate_topic.pic
    fill_in "Title", with: @debate_topic.title
    click_on "Create Debate topic"

    assert_text "Debate topic was successfully created"
    click_on "Back"
  end

  test "should update Debate topic" do
    visit debate_topic_url(@debate_topic)
    click_on "Edit this debate topic", match: :first

    fill_in "Pic", with: @debate_topic.pic
    fill_in "Title", with: @debate_topic.title
    click_on "Update Debate topic"

    assert_text "Debate topic was successfully updated"
    click_on "Back"
  end

  test "should destroy Debate topic" do
    visit debate_topic_url(@debate_topic)
    click_on "Destroy this debate topic", match: :first

    assert_text "Debate topic was successfully destroyed"
  end
end
