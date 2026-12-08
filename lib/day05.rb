# frozen_string_literal: true

# Day 5: Rhythmic Factory
module Day05
  MAX_PRESSES = 3

  # One button label such as `9`, `*9`, `/2`, `1->9`, `oct` or `bksp`.
  BUTTON = %r{
    \A(?:
      (?<append>\d+)
    | \*(?<factor>\d+)
    | /(?<divisor>\d+)
    | (?<from>\d+)->(?<to>\d+)
    | (?<name>oct|bksp)
    )\z
  }x

  class << self
    # Sum of every number the microwave can show within three button presses.
    def part1(input) = reachable(input).sum

    # Every number reachable from 0 in at most three presses, each listed once.
    def reachable(input)
      buttons = input.scan(/\[([^\]]+)\]/).flatten
      Enumerator.produce([0]) { |values| next_values(values, buttons) }.take(MAX_PRESSES + 1).flatten.uniq
    end

    # The number on the screen after pressing one button.
    def press(button, value)
      case parse(button)
      in { append: } then "#{value}#{append}".to_i
      in { factor: } then value * factor.to_i
      in { divisor: } then value / divisor.to_i
      in { from:, to: } then value.to_s.gsub(from, to).to_i
      in { name: 'oct' } then value.to_s(8).to_i
      in { name: 'bksp' } then value / 10
      end
    end

    private

    # The named parts of a button label, e.g. { from: '1', to: '9' } for `1->9`.
    def parse(button)
      match = BUTTON.match(button) || raise(ArgumentError, "unknown button: [#{button}]")
      match.named_captures(symbolize_names: true).compact
    end

    def next_values(values, buttons) = values.product(buttons).map { |value, button| press(button, value) }.uniq
  end
end
