# frozen_string_literal: true

# Day 3: Foggy Forest
module Day03
  TREE = '#'

  # The map of the forest: rows of trees (#) and ground (.).
  Forest = Data.define(:rows) do
    def self.parse(input) = new(input.lines(chomp: true))

    def width = rows.first.size
    def height = rows.size
    def tree?(col, row) = rows[row][col] == TREE

    # [col, row] of every tree.
    def trees
      rows.each_with_index.flat_map do |line, row|
        line.each_char.with_index.filter_map { |char, col| [col, row] if char == TREE }
      end
    end

    # Trees on all four corners of the square with a corner at (col, row), a
    # first edge of (run, rise) and the remaining edges turned 90 degrees from it.
    def square?(col, row, run, rise)
      tree?(col + run, row + rise) && tree?(col + run - rise, row + rise + run) && tree?(col - rise, row + run)
    end
  end

  class << self
    # Squares whose sides run along the rows and columns.
    def part1(input) = count_squares(Forest.parse(input), max_rise: 0)

    # Squares at any rotation.
    def part2(input) = count_squares(Forest.parse(input), max_rise: Float::INFINITY)

    private

    # Each square has exactly one edge that points right and not up (run > 0,
    # rise >= 0), so counting a corner tree plus such an edge counts it once.
    def count_squares(forest, max_rise:)
      forest.trees.sum { |col, row| squares_from(forest, col, row, max_rise) }
    end

    # The square's bounding box must fit in the map, which bounds rise and run.
    def squares_from(forest, col, row, max_rise)
      (0..[col, max_rise].min).sum do |rise|
        (1..[forest.width - 1 - col, forest.height - 1 - row - rise].min).count do |run|
          forest.square?(col, row, run, rise)
        end
      end
    end
  end
end
