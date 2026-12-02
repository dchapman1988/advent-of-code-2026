# frozen_string_literal: true

# Day 1: Dusty Shed
module Day01
  MOST_COMMON = 3

  module_function

  # Product of the IDs that appear most often in the list.
  def part1(input)
    input.split
         .map { Integer(it) }
         .tally
         .max_by(MOST_COMMON) { |_id, count| count }
         .map(&:first)
         .reduce(:*)
  end
end
