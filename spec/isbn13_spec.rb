# frozen_string_literal: true
require_relative "../lib/isbn13"

RSpec.describe ISBN13 do
  describe ".compute" do
    context "check_digit_only: false (default)" do
      it "returns the full ISBN-13 string" do
        expect(ISBN13.compute("978014300723")).to eq("9780143007234")
      end

      it "strips non-digit characters" do
        expect(ISBN13.compute("978-0-14-300723")).to eq("9780143007234")
      end
    end

    context "check_digit_only: true" do
      it "returns only the check digit" do
        expect(ISBN13.compute("978014300723", check_digit_only: true)).to eq(4)
      end

      it "works with integer input" do
        expect(ISBN13.compute(978014300723, check_digit_only: true)).to eq(4)
      end
    end

    context "edge cases" do
      it "returns 0 when sum mod 10 is 0" do
        expect(ISBN13.compute("000000000000", check_digit_only: true)).to eq(0)
      end

      it "raises on invalid length" do
        expect { ISBN13.compute("123") }.to raise_error(ISBN13::Error)
        expect { ISBN13.compute("1234567890123") }.to raise_error(ISBN13::Error)
      end
    end
  end
end
