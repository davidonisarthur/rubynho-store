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
      post products_path, params: { product: { name: "Mug", description: "<strong>Big</strong>", inventory_count: 0 } }
    end

    follow_redirect!
    assert_select "h1", "Mug"
    assert_select "strong", "Big"
    assert_select "p", "Out of stock"
  end

  test "guests can subscribe and unsubscribe" do
    product = products(:tshirt)

    assert_difference "Subscriber.count" do
      post product_subscribers_path(product), params: { subscriber: { email: "new@example.org" } }
    end

    assert_difference "Subscriber.count", -1 do
      get unsubscribe_path(token: Subscriber.last.generate_token_for(:unsubscribe))
    end
    assert_redirected_to root_path
  end
end
