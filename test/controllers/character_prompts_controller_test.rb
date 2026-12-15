require "test_helper"

class CharacterPromptsControllerTest < ActionDispatch::IntegrationTest
  setup do
    @character_prompt = character_prompts(:one)
  end

  test "should get index" do
    get character_prompts_url
    assert_response :success
  end

  test "should get new" do
    get new_character_prompt_url
    assert_response :success
  end

  test "should create character_prompt" do
    assert_difference("CharacterPrompt.count") do
      post character_prompts_url, params: { character_prompt: { character_id: @character_prompt.character_id, content: @character_prompt.content, user_id: @character_prompt.user_id } }
    end

    assert_redirected_to character_prompt_url(CharacterPrompt.last)
  end

  test "should show character_prompt" do
    get character_prompt_url(@character_prompt)
    assert_response :success
  end

  test "should get edit" do
    get edit_character_prompt_url(@character_prompt)
    assert_response :success
  end

  test "should update character_prompt" do
    patch character_prompt_url(@character_prompt), params: { character_prompt: { character_id: @character_prompt.character_id, content: @character_prompt.content, user_id: @character_prompt.user_id } }
    assert_redirected_to character_prompt_url(@character_prompt)
  end

  test "should destroy character_prompt" do
    assert_difference("CharacterPrompt.count", -1) do
      delete character_prompt_url(@character_prompt)
    end

    assert_redirected_to character_prompts_url
  end
end
