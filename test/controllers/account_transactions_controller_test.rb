require "test_helper"

class AccountTransactionsControllerTest < ActionDispatch::IntegrationTest
  test "should get index" do
    get account_transactions_index_url
    assert_response :success
  end

  test "should get create" do
    get account_transactions_create_url
    assert_response :success
  end

  test "should get edit" do
    get account_transactions_edit_url
    assert_response :success
  end

  test "should get update" do
    get account_transactions_update_url
    assert_response :success
  end

  test "should get destroy" do
    get account_transactions_destroy_url
    assert_response :success
  end
end
