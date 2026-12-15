require "test_helper"

class OpinionCommentsControllerTest < ActionDispatch::IntegrationTest
  setup do
    @opinion_comment = opinion_comments(:one)
  end

  test "should get index" do
    get opinion_comments_url
    assert_response :success
  end

  test "should get new" do
    get new_opinion_comment_url
    assert_response :success
  end

  test "should create opinion_comment" do
    assert_difference("OpinionComment.count") do
      post opinion_comments_url, params: { opinion_comment: { content: @opinion_comment.content, opinion_id: @opinion_comment.opinion_id } }
    end

    assert_redirected_to opinion_comment_url(OpinionComment.last)
  end

  test "should show opinion_comment" do
    get opinion_comment_url(@opinion_comment)
    assert_response :success
  end

  test "should get edit" do
    get edit_opinion_comment_url(@opinion_comment)
    assert_response :success
  end

  test "should update opinion_comment" do
    patch opinion_comment_url(@opinion_comment), params: { opinion_comment: { content: @opinion_comment.content, opinion_id: @opinion_comment.opinion_id } }
    assert_redirected_to opinion_comment_url(@opinion_comment)
  end

  test "should destroy opinion_comment" do
    assert_difference("OpinionComment.count", -1) do
      delete opinion_comment_url(@opinion_comment)
    end

    assert_redirected_to opinion_comments_url
  end
end
