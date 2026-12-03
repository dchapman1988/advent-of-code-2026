# frozen_string_literal: true

# Day 3: Foggy Forest
module Day03
  TREE = '#'

  class << self
    # Number of axis-aligned squares with a tree on each of their four corners.
    def part1(input)
      grid = input.lines(chomp: true)
      tree_positions(grid).sum { |row, col| squares_from(grid, row, col) }
    end

    private

    def tree_positions(grid)
      grid.each_with_index.flat_map do |line, row|
        line.each_char.with_index.filter_map { |char, col| [row, col] if char == TREE }
      end
    end

    # Squares whose top-left corner is the tree at (row, col).
    def squares_from(grid, row, col)
      max_side = [grid.size - row, grid[row].size - col].min - 1
      (1..max_side).count do |side|
        tree?(grid, row, col + side) && tree?(grid, row + side, col) && tree?(grid, row + side, col + side)
      end
    end

    def tree?(grid, row, col) = grid[row][col] == TREE
  end
end
