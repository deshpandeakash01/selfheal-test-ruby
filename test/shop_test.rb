require "minitest/autorun"
require "shop"

class ShopTest < Minitest::Test
  def test_add_tax_default_rate
    assert_equal 11_800, Shop.add_tax(10_000)
  end

  def test_add_tax_given_rate
    assert_equal 10_500, Shop.add_tax(10_000, 5)
  end

  def test_apply_discount
    assert_equal 9_000, Shop.apply_discount(10_000, 10)
    assert_equal 10_000, Shop.apply_discount(10_000, 0)
  end
end
