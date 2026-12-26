# Preview all emails at http://localhost:3000/rails/mailers/product_mailer
class ProductMailerPreview < ActionMailer::Preview
  # Preview this email at http://localhost:3000/rails/mailers/product_mailer/in_stock
  def in_stock
    product = Product.first
    subscriber = product.subscribers.first || product.subscribers.new(id: 0, email: "subscriber@example.org")
    ProductMailer.with(product: product, subscriber: subscriber).in_stock
  end
end
