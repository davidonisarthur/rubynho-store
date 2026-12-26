require "test_helper"

class ProductsControllerTest < ActionDispatch::IntegrationTest
  test "guests can browse but not manage products" do
    get products_path
    assert_response :success

    get product_path(products(:tshirt))
    assert_response :success

    get new_product_path
    assert_redirected_to new_session_path
  end

  test "signed in users can create a product" do
    sign_in_as users(:one)

    assert_difference "Product.count" do
      post products_path, params: { product: { name: "Mug", description: "<strong>Big</strong>" } }
    end

    follow_redirect!
    assert_select "h1", "Mug"
    assert_select "strong", "Big"
  end
end
