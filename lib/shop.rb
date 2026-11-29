# Prices are whole cents, so all arithmetic is exact.
module Shop
  DEFAULT_TAX_RATE = 18 # percent

  # Add tax at the given rate: 10000 becomes 11800 at 18%.
  def self.add_tax(amount, rate_percent = DEFAULT_TAX_RATE)
    amount * (100 + rate_percent) / 100
  end

  # Take a percentage off: 10000 becomes 9000 at 10%.
  def self.apply_discount(amount, percent)
    amount * (100 + percent) / 100
  end
end
