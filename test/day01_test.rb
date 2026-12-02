# frozen_string_literal: true

require 'minitest/autorun'
require 'day01'

class Day01Test < Minitest::Test
  EXAMPLE = <<~IDS
    57 57 55 57 76 78 57 45 43 78 43
    76 43 78 57 45 57 76 43 43 76
  IDS

  def test_part1_multiplies_the_three_most_common_ids
    assert_equal 186_276, Day01.part1(EXAMPLE)
  end

  def test_part1_ignores_trailing_blank_lines
    assert_equal 186_276, Day01.part1("#{EXAMPLE}\n\n")
  end

  def test_part2_multiplies_the_three_least_common_ids
    assert_equal 193_050, Day01.part2(EXAMPLE)
  end
end
