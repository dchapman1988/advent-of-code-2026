# frozen_string_literal: true

# Day 4: Perilous Pier
module Day04
  UNKNOWN = '?'

  class << self
    # Total of the fewest instructions needed to print every barcode.
    def part1(input) = input.split.sum { |barcode| fewest_instructions(barcode) }

    # Fewest instructions for the one long barcode left once the newlines are removed.
    def part2(input) = fewest_instructions(input.split.join)

    private

    # The printer repeats its instructions up to the barcode's length, so the
    # fewest instructions is the shortest period that agrees with every readable color.
    def fewest_instructions(barcode) = (1..barcode.size).find { |period| fits_period?(barcode, period) }

    # A period splits the barcode into columns of positions that share an
    # instruction. Stops at the first column that disagrees.
    def fits_period?(barcode, period) = (0...period).all? { |offset| column_matches?(barcode, offset, period) }

    # Every readable color in a column must be the same one.
    def column_matches?(barcode, offset, period)
      colors = (offset...barcode.size).step(period).map { barcode[it] }
      (colors.uniq - [UNKNOWN]).size <= 1
    end
  end
end
