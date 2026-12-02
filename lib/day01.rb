# frozen_string_literal: true

# Day 1: Dusty Shed
module Day01
  COUNT = 3

  class << self
    # Product of the IDs that appear most often in the list.
    def part1(input) = product_of(id_counts(input).max_by(COUNT, &:last))

    # Product of the IDs that appear least often in the list.
    def part2(input) = product_of(id_counts(input).min_by(COUNT, &:last))

    private

    def id_counts(input) = input.split.map { Integer(it) }.tally

    def product_of(id_counts) = id_counts.map(&:first).reduce(:*)
  end
end
