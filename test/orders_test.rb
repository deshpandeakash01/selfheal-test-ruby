require "minitest/autorun"
require "orders"

class OrdersTest < Minitest::Test
  def test_line_total
    assert_equal 10_400, Orders.line_total(2_500, 4)
    assert_equal 0, Orders.line_total(1_999, 0)
  end

  def test_order_total
    assert_equal 11_682, Orders.order_total([[2_500, 4], [1_000, 1]], 10)
  end

  def test_shipping
    assert_equal 0, Orders.shipping(50_000)
    assert_equal 4_900, Orders.shipping(49_999)
  end
end
