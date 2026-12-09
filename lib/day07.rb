# frozen_string_literal: true

# Day 7: Lava Flows
module Day07
  # A spot on the map. Midpoints can land on halves, so coordinates may be Rational.
  Point = Data.define(:x, :y) do
    def self.parse(across, down) = new(Integer(across), Integer(down))

    def +(other) = with(x: x + other.x, y: y + other.y)
    def midpoint(other) = with(x: Rational(x + other.x, 2), y: Rational(y + other.y, 2))
    def to_s = [x, y].map { |axis| axis.denominator == 1 ? axis.numerator : axis.to_f }.join(',')
  end

  # "X is at 123,456"
  Fixed = Data.define(:point) do
    def needs = []
    def place(_spots) = point
  end

  # "Y is -2,+8 from X"
  Offset = Data.define(:from, :by) do
    def needs = [from]
    def place(spots) = spots.fetch(from) + by
  end

  # "Z is between X and Y"
  Between = Data.define(:first, :second) do
    def needs = [first, second]
    def place(spots) = spots.fetch(first).midpoint(spots.fetch(second))
  end

  LINE = /
    \A(?<name>[A-Z]+)\ is\ (?:
      at\ (?<x>-?\d+),(?<y>-?\d+)
    | (?<dx>[+-]\d+),(?<dy>[+-]\d+)\ from\ (?<from>[A-Z]+)
    | between\ (?<first>[A-Z]+)\ and\ (?<second>[A-Z]+)
    )\z
  /x

  class << self
    # Coordinates of the SHOVEL.
    def part1(input) = location(input, 'SHOVEL').to_s

    # Where `name` is, found by following the instructions it depends on.
    def location(input, name)
      routes = parse(input)
      spots = {}
      spots.merge!(next_spots(routes, spots)) until spots.key?(name)
      spots.fetch(name)
    end

    private

    # { name => [rules] }. A location can have several instructions, each a different
    # way to find the same spot, and they are not listed in any helpful order.
    def parse(input)
      named_rules = input.lines(chomp: true).reject(&:empty?).map { |line| rule(line) }
      named_rules.group_by(&:first).transform_values { |pairs| pairs.map(&:last) }
    end

    def rule(line)
      parts = LINE.match(line)&.named_captures(symbolize_names: true)&.compact
      raise ArgumentError, "unreadable instruction: #{line}" unless parts

      [parts.delete(:name), build(parts)]
    end

    def build(parts)
      case parts
      in { x:, y: } then Fixed.new(Point.parse(x, y))
      in { dx:, dy:, from: } then Offset.new(from, Point.parse(dx, dy))
      in { first:, second: } then Between.new(first, second)
      end
    end

    # Every unplaced location that has an instruction whose inputs are all placed already.
    def next_spots(routes, spots)
      placed = routes.except(*spots.keys).filter_map do |name, rules|
        rule = rules.find { |candidate| candidate.needs.all? { spots.key?(it) } }
        [name, rule.place(spots)] if rule
      end.to_h
      raise ArgumentError, 'the remaining locations depend on unknown or circular instructions' if placed.empty?

      placed
    end
  end
end
