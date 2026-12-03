# frozen_string_literal: true

require 'minitest/autorun'
require 'day03'

class Day03Test < Minitest::Test
  EXAMPLES = [
    [1, %w[#...# ..... ..... ..... #...#]],
    [1, %w[.#..# ..... ..... .#..# .....]],
    [1, %w[..... ..... .##.. .##.. .....]],
    [1, %w[#.### .##.# ##.## .#.#. .##.#]],
    [2, %w[#..# .##. .##. #..#]],
    [2, %w[#...# ..... ..#.# ..... #.#.#]],
    [2, %w[#...#.. ....... ..#...# ....... #...#.. ....... ..#...#]],
    [2, %w[.##.. .##.# ..... #.##. ..##.]],
    [5, %w[#.#.# ..... #.#.# ..... #.#.#]],
    [30, %w[##### ##### ##### ##### #####]]
  ].freeze

  EXAMPLES.each_with_index do |(squares, rows), index|
    define_method("test_part1_example_#{index + 1}_has_#{squares}_squares") do
      assert_equal squares, Day03.part1(rows.join("\n"))
    end
  end

  def test_part1_ignores_a_trailing_newline
    assert_equal 1, Day03.part1("#.#\n...\n#.#\n")
  end

  def test_part1_counts_nothing_without_trees
    assert_equal 0, Day03.part1("...\n...\n")
  end
end
