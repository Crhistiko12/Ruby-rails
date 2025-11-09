class Order < ApplicationRecord
  has_many :order_items, dependent: :destroy
  has_many :products, through: :order_items
  
  validates :customer_email, format: { with: URI::MailTo::EMAIL_REGEXP }
  
  def add_product(product, quantity = 1)
    order_items.create(
      product: product,
      quantity: quantity,
      unit_price: product.price
    )
    calculate_total
  end
  
  def complete_order
    transaction do
      order_items.each do |item|
        item.product.decrement_stock(item.quantity)
      end
      update!(status: 'completed')
    end
  end
  
  private
  
  def calculate_total
    update(total: order_items.sum { |item| item.quantity * item.unit_price })
  end
end