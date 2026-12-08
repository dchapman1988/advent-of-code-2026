# frozen_string_literal: true

# Day 5: Rhythmic Factory
module Day05
  MAX_PRESSES = 3
  MAX_SCREEN_VALUE = 9999 # the screen shows at most four digits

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

    # Sum of every number the screen can show after any number of presses.
    def part2(input) = screen_values(input).sum

    # Every number reachable from 0 in at most three presses, each listed once.
    def reachable(input)
      buttons = parse_buttons(input)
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

    def parse_buttons(input) = input.scan(/\[([^\]]+)\]/).flatten

    # The named parts of a button label, e.g. { from: '1', to: '9' } for `1->9`.
    def parse(button)
      match = BUTTON.match(button) || raise(ArgumentError, "unknown button: [#{button}]")
      match.named_captures(symbolize_names: true).compact
    end

    def next_values(values, buttons) = values.product(buttons).map { |value, button| press(button, value) }.uniq

    # Every number the screen can reach. A press that would pass four digits does
    # nothing, so it leads to no new number.
    def screen_values(input)
      buttons = parse_buttons(input)
      seen = Set[0]
      frontier = [0]
      frontier = unseen_values(frontier, buttons, seen) until frontier.empty?
      seen
    end

    # Numbers one press from `values` that fit on the screen; adds them to `seen`.
    def unseen_values(values, buttons, seen)
      values.product(buttons).filter_map do |value, button|
        shown = press(button, value)
        shown if shown <= MAX_SCREEN_VALUE && seen.add?(shown)
      end
    end
  end
end
