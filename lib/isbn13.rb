# frozen_string_literal: true

module ISBN13
  class Error < StandardError; end

  def self.compute(first_12_digits, check_digit_only: false)
    digits = sanitize(first_12_digits)
    raise Error, "Expected 12 digits, got #{digits.length}" unless digits.length == 12

    weighted_sum = compute_weighted_sum(digits)
    mod_10 = weighted_sum % 10
    check_digit = (10 - mod_10) % 10

    return check_digit if check_digit_only

    digits.join + check_digit.to_s
  end

  private

  def self.sanitize(first_12_digits)
    first_12_digits.to_s.gsub(/\D/, '').chars.map(&:to_i)
  end

  def self.compute_weighted_sum(digits)
    digits.each_with_index.sum { |digit, i| digit * (i.even? ? 1 : 3) }
  end
end
