# frozen_string_literal: true

# Day 4: Perilous Pier
module Day04
  UNKNOWN = '?'

  class << self
    # Total of the fewest instructions needed to print every barcode.
    def part1(input) = input.split.sum { |barcode| fewest_instructions(barcode) }

    private

    # The printer repeats its instructions up to the barcode's length, so the
    # fewest instructions is the shortest period that agrees with every readable color.
    def fewest_instructions(barcode) = (1..barcode.size).find { |period| fits_period?(barcode, period) }

    # Lines the barcode up in rows of `period`; each column may hold at most one color.
    def fits_period?(barcode, period)
      rows = barcode.chars.each_slice(period).map { |row| row + Array.new(period - row.size, UNKNOWN) }
      rows.transpose.all? { |column| (column - [UNKNOWN]).uniq.size <= 1 }
    end
  end
end
