# frozen_string_literal: true

require 'minitest/autorun'
require 'day05'

class Day05Test < Minitest::Test
  BUTTONS = '[9] [*9] [/2] [1->9] [oct] [bksp]'
  REACHABLE = [0, 1, 2, 4, 5, 8, 9, 11, 13, 36, 40, 49, 81, 89, 99, 119, 121, 143, 729, 819, 891, 999].freeze

  PRESS_EXAMPLES = [
    ['3', 0, 3], ['3', 3, 33],
    ['*11', 0, 0], ['*11', 123, 1353],
    ['/7', 118, 16], ['/7', 16, 2],
    ['1->8', 101, 808], ['0->8', 0, 8],
    ['oct', 123, 173], ['oct', 173, 255],
    ['bksp', 26, 2], ['bksp', 2, 0], ['bksp', 0, 0]
  ].freeze

  PRESS_EXAMPLES.each_with_index do |(button, value, shown), index|
    define_method("test_press_example_#{index + 1}") do
      assert_equal shown, Day05.press(button, value), "[#{button}] on #{value}"
    end
  end

  def test_press_rejects_an_unknown_button
    assert_raises(ArgumentError) { Day05.press('sqrt', 4) }
  end

  def test_reachable_lists_every_number_within_three_presses
    assert_equal REACHABLE, Day05.reachable(BUTTONS).sort
  end

  def test_part1_sums_the_reachable_numbers
    assert_equal 4268, Day05.part1(BUTTONS)
  end

  def test_part1_reads_buttons_across_lines
    assert_equal 4268, Day05.part1(BUTTONS.tr(' ', "\n"))
  end

  def test_part2_sums_every_number_the_screen_can_show
    assert_equal 35_332_647, Day05.part2(BUTTONS)
  end

  def test_part2_stops_at_four_digits
    assert_equal 6170, Day05.part2('[5]') # 0 + 5 + 55 + 555 + 5555
  end
end
