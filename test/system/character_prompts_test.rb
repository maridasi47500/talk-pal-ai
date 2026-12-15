require "application_system_test_case"

class CharacterPromptsTest < ApplicationSystemTestCase
  setup do
    @character_prompt = character_prompts(:one)
  end

  test "visiting the index" do
    visit character_prompts_url
    assert_selector "h1", text: "Character prompts"
  end

  test "should create character prompt" do
    visit character_prompts_url
    click_on "New character prompt"

    fill_in "Character", with: @character_prompt.character_id
    fill_in "Content", with: @character_prompt.content
    fill_in "User", with: @character_prompt.user_id
    click_on "Create Character prompt"

    assert_text "Character prompt was successfully created"
    click_on "Back"
  end

  test "should update Character prompt" do
    visit character_prompt_url(@character_prompt)
    click_on "Edit this character prompt", match: :first

    fill_in "Character", with: @character_prompt.character_id
    fill_in "Content", with: @character_prompt.content
    fill_in "User", with: @character_prompt.user_id
    click_on "Update Character prompt"

    assert_text "Character prompt was successfully updated"
    click_on "Back"
  end

  test "should destroy Character prompt" do
    visit character_prompt_url(@character_prompt)
    click_on "Destroy this character prompt", match: :first

    assert_text "Character prompt was successfully destroyed"
  end
end
