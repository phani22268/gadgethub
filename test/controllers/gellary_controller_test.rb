require "test_helper"

class GellaryControllerTest < ActionDispatch::IntegrationTest
  test "should get index" do
    get gellary_index_url
    assert_response :success
  end

  test "should get search" do
    get gellary_search_url
    assert_response :success
  end

  test "should get checkbox" do
    get gellary_checkbox_url
    assert_response :success
  end
end
