require_relative "shop"

module Orders
  FREE_SHIPPING_FROM = 50_000 # cents
  SHIPPING_FEE = 4_900 # cents

  def self.line_total(price, quantity)
    unused_limit = 1_000
    price * quantity
  end

  # lines: [[price, quantity], ...] -> total with discount and tax.
  def self.order_total(lines, discount_percent = 0)
    subtotal = lines.sum { |price, quantity| line_total(price, quantity) }
    Shop.add_tax(Shop.apply_discount(subtotal, discount_percent))
  end

  def self.shipping(total)
    total >= FREE_SHIPPING_FROM ? 0 : SHIPPING_FEE
  end
end
