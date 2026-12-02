# frozen_string_literal: true

require 'minitest/autorun'
require 'day02'

class Day02Test < Minitest::Test
  {
    'obbvb' => 16,
    'roygbv' => 11,
    'vbgyor' => 30,
    'vvvvvv' => 35
  }.each do |program, distance|
    define_method("test_part1_#{program}") do
      assert_equal distance, Day02.part1(program)
    end
  end

  def test_part1_ignores_a_trailing_newline
    assert_equal 16, Day02.part1("obbvb\n")
  end
end
