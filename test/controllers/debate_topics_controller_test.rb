require "test_helper"

class DebateTopicsControllerTest < ActionDispatch::IntegrationTest
  setup do
    @debate_topic = debate_topics(:one)
  end

  test "should get index" do
    get debate_topics_url
    assert_response :success
  end

  test "should get new" do
    get new_debate_topic_url
    assert_response :success
  end

  test "should create debate_topic" do
    assert_difference("DebateTopic.count") do
      post debate_topics_url, params: { debate_topic: { pic: @debate_topic.pic, title: @debate_topic.title } }
    end

    assert_redirected_to debate_topic_url(DebateTopic.last)
  end

  test "should show debate_topic" do
    get debate_topic_url(@debate_topic)
    assert_response :success
  end

  test "should get edit" do
    get edit_debate_topic_url(@debate_topic)
    assert_response :success
  end

  test "should update debate_topic" do
    patch debate_topic_url(@debate_topic), params: { debate_topic: { pic: @debate_topic.pic, title: @debate_topic.title } }
    assert_redirected_to debate_topic_url(@debate_topic)
  end

  test "should destroy debate_topic" do
    assert_difference("DebateTopic.count", -1) do
      delete debate_topic_url(@debate_topic)
    end

    assert_redirected_to debate_topics_url
  end
end
