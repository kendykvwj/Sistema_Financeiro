require "test_helper"

class AccountCategoriesControllerTest < ActionDispatch::IntegrationTest
  test "should get index" do
    get account_categories_index_url
    assert_response :success
  end

  test "should get create" do
    get account_categories_create_url
    assert_response :success
  end

  test "should get edit" do
    get account_categories_edit_url
    assert_response :success
  end

  test "should get update" do
    get account_categories_update_url
    assert_response :success
  end

  test "should get destroy" do
    get account_categories_destroy_url
    assert_response :success
  end
end
