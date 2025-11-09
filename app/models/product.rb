class Product < ApplicationRecord
  has_many :order_items
  has_many :orders, through: :order_items
  
  validates :name, presence: true
  validates :price, numericality: { greater_than: 0 }
  validates :stock, numericality: { greater_than_or_equal_to: 0 }
  validates :sku, uniqueness: true, allow_blank: true
  
  scope :available, -> { where(active: true).where('stock > 0') }
  scope :low_stock, -> { where('stock < 10 AND stock > 0') }
  scope :out_of_stock, -> { where(stock: 0) }
  
  def can_sell?(quantity = 1)
    stock >= quantity
  end
  
  def sell(quantity = 1)
    return false unless can_sell?(quantity)
    update(stock: stock - quantity)
  end
end