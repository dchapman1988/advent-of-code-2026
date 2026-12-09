# frozen_string_literal: true

require 'minitest/autorun'
require 'day06'

class Day06Test < Minitest::Test
  EXAMPLE = <<~MANUAL
    7-8
    6-9,8
    1-4,6
    5-7,6,2
    9-2,4
    3-1
    8-3
  MANUAL

  def test_part1_finds_the_middle_light_of_the_example
    assert_equal 6, Day06.part1(EXAMPLE)
  end

  def test_part1_ignores_a_trailing_blank_line
    assert_equal 6, Day06.part1("#{EXAMPLE}\n")
  end

  def test_part1_finds_the_middle_of_a_shuffled_grid
    grid = shuffled_grid

    assert_equal grid[3][3], Day06.part1(manual_for(grid))
  end

  def test_part2_places_the_example_light_where_the_page_says
    anchors = { 1 => [11, 20], 2 => [10, 22], 3 => [12, 20] }

    assert_equal '12,22', Day06.part2(EXAMPLE, anchors:, light: 7)
  end

  def test_part2_recovers_a_turned_flipped_and_shifted_grid
    grid = shuffled_grid
    placed = placed_spots(grid)

    assert_equal placed.fetch(49).join(','),
                 Day06.part2(manual_for(grid), anchors: placed.slice(1, 2, 3), light: 49)
  end

  private

  def shuffled_grid = (1..49).to_a.shuffle(random: Random.new(26)).each_slice(7).to_a

  # One "light-neighbor" line per wire, wiring each light to the ones right of and below it.
  def manual_for(grid)
    wires = grid.each_with_index.flat_map do |row, y|
      row.each_with_index.flat_map do |light, x|
        [row[x + 1], grid[y + 1]&.at(x)].compact.map { |other| "#{light}-#{other}" }
      end
    end
    wires.join("\n")
  end

  # Turns the grid a quarter, flips it and shifts it: [x, y] becomes [10 + y, 26 - x].
  def placed_spots(grid)
    grid.each_with_index.flat_map do |row, y|
      row.each_with_index.map { |light, x| [light, [10 + y, 26 - x]] }
    end.to_h
  end
end
