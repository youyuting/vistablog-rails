require "test_helper"

class ContentsControllerTest < ActionDispatch::IntegrationTest
  setup do
    @content = contents(:one)
  end

  test "should get index" do
    get contents_url, as: :json
    assert_response :success
  end

  test "should create content" do
    assert_difference("Content.count") do
      post contents_url, params: { content: { order: 11, content_type: 1, body: "This is a new content body.", article_id: articles(:one).id } }, as: :json
    end

    assert_response :created
  end

  test "should show content" do
    get content_url(@content), as: :json
    assert_response :success
  end

  test "should update content" do
    patch content_url(@content), params: { content: { order: 12, content_type: 1, body: "This is an updated content body.", article_id: articles(:one).id } }, as: :json
    assert_response :success
  end

  test "should destroy content" do
    assert_difference("Content.count", -1) do
      delete content_url(@content), as: :json
    end

    assert_response :no_content
  end
end
