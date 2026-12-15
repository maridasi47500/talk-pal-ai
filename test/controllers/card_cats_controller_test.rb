require "test_helper"

class CardCatsControllerTest < ActionDispatch::IntegrationTest
  setup do
    @card_cat = card_cats(:one)
  end

  test "should get index" do
    get card_cats_url
    assert_response :success
  end

  test "should get new" do
    get new_card_cat_url
    assert_response :success
  end

  test "should create card_cat" do
    assert_difference("CardCat.count") do
      post card_cats_url, params: { card_cat: { name: @card_cat.name, pic: @card_cat.pic } }
    end

    assert_redirected_to card_cat_url(CardCat.last)
  end

  test "should show card_cat" do
    get card_cat_url(@card_cat)
    assert_response :success
  end

  test "should get edit" do
    get edit_card_cat_url(@card_cat)
    assert_response :success
  end

  test "should update card_cat" do
    patch card_cat_url(@card_cat), params: { card_cat: { name: @card_cat.name, pic: @card_cat.pic } }
    assert_redirected_to card_cat_url(@card_cat)
  end

  test "should destroy card_cat" do
    assert_difference("CardCat.count", -1) do
      delete card_cat_url(@card_cat)
    end

    assert_redirected_to card_cats_url
  end
end
