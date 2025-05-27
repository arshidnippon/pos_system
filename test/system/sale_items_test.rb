require "application_system_test_case"

class SaleItemsTest < ApplicationSystemTestCase
  setup do
    @sale_item = sale_items(:one)
  end

  test "visiting the index" do
    visit sale_items_url
    assert_selector "h1", text: "Sale items"
  end

  test "should create sale item" do
    visit sale_items_url
    click_on "New sale item"

    fill_in "Product", with: @sale_item.product_id
    fill_in "Quantity", with: @sale_item.quantity
    fill_in "Sale", with: @sale_item.sale_id
    fill_in "Unit price", with: @sale_item.unit_price
    click_on "Create Sale item"

    assert_text "Sale item was successfully created"
    click_on "Back"
  end

  test "should update Sale item" do
    visit sale_item_url(@sale_item)
    click_on "Edit this sale item", match: :first

    fill_in "Product", with: @sale_item.product_id
    fill_in "Quantity", with: @sale_item.quantity
    fill_in "Sale", with: @sale_item.sale_id
    fill_in "Unit price", with: @sale_item.unit_price
    click_on "Update Sale item"

    assert_text "Sale item was successfully updated"
    click_on "Back"
  end

  test "should destroy Sale item" do
    visit sale_item_url(@sale_item)
    click_on "Destroy this sale item", match: :first

    assert_text "Sale item was successfully destroyed"
  end
end
