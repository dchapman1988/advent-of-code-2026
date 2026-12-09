# frozen_string_literal: true

require 'minitest/autorun'
require 'day07'

class Day07Test < Minitest::Test
  EXAMPLE = <<~INSTRUCTIONS
    A is at 10606,13707
    B is +17,-161 from A
    C is -91,+60 from D
    E is at 10379,13888
    G is +0,-0 from H
    SHOVEL is between F and C
    F is at 9960,13817
    D is between E and B
  INSTRUCTIONS

  def test_part1_finds_the_shovel_in_the_example
    assert_equal '10185,13797', Day07.part1(EXAMPLE)
  end

  { 'B' => '10623,13546', 'D' => '10501,13717', 'C' => '10410,13777' }.each do |name, spot|
    define_method("test_location_of_#{name}_follows_the_pages_walkthrough") do
      assert_equal spot, Day07.location(EXAMPLE, name).to_s
    end
  end

  def test_location_keeps_half_coordinates_exact
    assert_equal '0.5,1', Day07.location("A is at 0,0\nB is at 1,2\nSHOVEL is between A and B", 'SHOVEL').to_s
  end

  def test_location_uses_whichever_instruction_can_be_followed
    assert_equal '5,5', Day07.part1("SHOVEL is at 5,5\nSHOVEL is +1,+1 from NOWHERE")
    assert_equal '5,5', Day07.part1("SHOVEL is +1,+1 from NOWHERE\nSHOVEL is at 5,5")
  end

  def test_part2_runs_an_offset_backwards
    assert_equal '10605,13706', Day07.part2("#{EXAMPLE}A is +1,+1 from X")
  end

  def test_part2_runs_a_midpoint_backwards
    assert_equal '2,8', Day07.part2("Z is at 5,5\nY is at 8,2\nZ is between X and Y")
  end

  def test_part2_chains_backwards_deductions
    manual = "P is at 0,0\nQ is +4,+4 from R\nR is between P and S\nS is at 6,0\nQ is +1,+1 from X"

    assert_equal '6,3', Day07.part2(manual) # R = 3,0; Q = 7,4; X = Q - 1,1
  end

  def test_part2_matching_offsets_put_two_locations_in_the_same_place
    assert_equal '7,9', Day07.part2("B is +1,+2 from X\nB is +1,+2 from T\nT is at 7,9")
  end

  def test_part2_matching_midpoints_put_two_locations_in_the_same_place
    assert_equal '3,3', Day07.part2("S is between X and R\nS is between T and R\nT is at 3,3")
  end

  def test_location_rejects_instructions_that_contradict_each_other
    assert_raises(ArgumentError) { Day07.location("A is at 1,1\nA is at 2,2", 'A') }
  end

  def test_location_rejects_a_location_the_instructions_leave_open
    assert_raises(ArgumentError) { Day07.location('SHOVEL is between A and B', 'SHOVEL') }
  end

  def test_part2_finds_a_forward_midpoint_with_halves
    assert_equal '10394.5,13832.5', Day07.part2("#{EXAMPLE}X is between C and E")
  end

  def test_part1_ignores_blank_lines
    assert_equal '10185,13797', Day07.part1("#{EXAMPLE}\n")
  end

  def test_location_rejects_circular_instructions
    assert_raises(ArgumentError) { Day07.location("A is +1,+1 from B\nB is +1,+1 from A", 'A') }
  end

  def test_location_rejects_a_location_with_no_instruction
    assert_raises(ArgumentError) { Day07.location('A is at 1,1', 'SHOVEL') }
  end

  def test_location_rejects_an_unreadable_instruction
    assert_raises(ArgumentError) { Day07.location("A is somewhere\nSHOVEL is at 1,1", 'SHOVEL') }
  end
end
