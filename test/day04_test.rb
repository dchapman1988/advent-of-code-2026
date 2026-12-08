# frozen_string_literal: true

require 'minitest/autorun'
require 'day04'

class Day04Test < Minitest::Test
  EXAMPLES = {
    'rgbrgbrgbr' => 3,
    '?rv' => 2,
    'o??v???y' => 5,
    '??bg?v??' => 4,
    '??b?????' => 1,
    '???' => 1
  }.freeze

  DOCUMENT = %w[
    rro?? ?g ?g??? ??r????? ??g? ?? yy?v?o ???v b?g?? ?y??v?or ????r?o ?? ????? ?r??v?r
  ].join("\n").freeze

  EXAMPLES.each_with_index do |(barcode, instructions), index|
    define_method("test_part1_barcode_#{index + 1}_needs_#{instructions}_instructions") do
      assert_equal instructions, Day04.part1(barcode)
    end
  end

  def test_part1_totals_every_barcode
    assert_equal 16, Day04.part1(EXAMPLES.keys.join("\n"))
  end

  def test_part1_ignores_blank_lines
    assert_equal 4, Day04.part1("??bg?v??\n\n")
  end

  def test_part2_joins_every_line_into_one_barcode
    assert_equal 16, Day04.part2(DOCUMENT)
  end

  def test_part2_ignores_a_trailing_newline
    assert_equal 16, Day04.part2("#{DOCUMENT}\n")
  end
end
