# frozen_string_literal: true

require 'minitest/autorun'
require 'day03'

class Day03Test < Minitest::Test
  PART1_EXAMPLES = [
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

  PART2_EXAMPLES = [
    [1, %w[#...# ..... ..... ..... #...#]],
    [1, %w[.#... ....# ..... #.... ...#.]],
    [1, %w[..#.. ..... #...# ..... ..#..]],
    [1, %w[....#.. ....... #...... ....... ......# ....... ..#....]],
    [6, %w[#..#..# ....... ....... #..#..# ....... ....... #..#..#]],
    [6, %w[..#.... ....#.. .#....# ...#... #....#. ..#.... ....#..]],
    [5, %w[#.### .##.# ##.## .#.#. .##.#]],
    [196, %w[####### ####### ####### ####### ####### ####### #######]]
  ].freeze

  { part1: PART1_EXAMPLES, part2: PART2_EXAMPLES }.each do |part, examples|
    examples.each_with_index do |(squares, rows), index|
      define_method("test_#{part}_example_#{index + 1}_has_#{squares}_squares") do
        assert_equal squares, Day03.public_send(part, rows.join("\n"))
      end
    end
  end

  def test_part1_ignores_rotated_squares
    assert_equal 0, Day03.part1(%w[.#... ....# ..... #.... ...#.].join("\n"))
  end

  def test_part1_ignores_a_trailing_newline
    assert_equal 1, Day03.part1("#.#\n...\n#.#\n")
  end

  def test_part1_counts_nothing_without_trees
    assert_equal 0, Day03.part1("...\n...\n")
  end
end
