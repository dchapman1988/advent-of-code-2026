# frozen_string_literal: true

# Day 7: Lava Flows
module Day07
  # A spot on the map. Midpoints can land on halves, so coordinates may be Rational.
  Point = Data.define(:x, :y) do
    def self.parse(across, down) = new(Integer(across), Integer(down))

    def -(other) = with(x: x - other.x, y: y - other.y)
    def scale(factor) = with(x: x * factor, y: y * factor)
    def zero? = x.zero? && y.zero?
    def to_s = [x, y].map { |axis| axis.denominator == 1 ? axis.numerator : axis.to_f }.join(',')
  end

  ORIGIN = Point.new(0, 0)

  # One linear equation over locations: the sum of `coefficient * location` for each of
  # the `terms` ({ name => coefficient }) equals the point `total`.
  Equation = Data.define(:terms, :total) do
    # Builds from [name, coefficient] pairs, adding up the coefficients of a name used twice.
    def self.build(pairs, total)
      sums = pairs.each_with_object(Hash.new(0)) { |(name, coefficient), acc| acc[name] += coefficient }
      new(sums.reject { |_, coefficient| coefficient.zero? }, total)
    end

    # This equation less `factor` times `other`.
    def minus(other, factor)
      shifted = other.terms.map { |name, coefficient| [name, -factor * coefficient] }
      self.class.build(terms.to_a + shifted, total - other.total.scale(factor))
    end

    # This equation with `name` eliminated, using `pivot`, a row that has coefficient 1 on `name`.
    def without(name, pivot) = terms.key?(name) ? minus(pivot, terms[name]) : self

    # This equation divided through so that `name` has coefficient 1.
    def solved_for(name)
      pivot = terms.fetch(name)
      self.class.build(terms.map { |other, coefficient| [other, coefficient.quo(pivot)] }, total.scale(1.quo(pivot)))
    end
  end

  # Each instruction is an equation between locations, so it can be followed in either direction.

  # "X is at 123,456"
  Fixed = Data.define(:name, :point) do
    def equation = Equation.build([[name, 1]], point)
  end

  # "Y is -2,+8 from X"
  Offset = Data.define(:name, :from, :by) do
    def equation = Equation.build([[name, 1], [from, -1]], by)
  end

  # "Z is between X and Y": twice Z is X plus Y.
  Between = Data.define(:name, :first, :second) do
    def equation = Equation.build([[name, 2], [first, -1], [second, -1]], ORIGIN)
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

    # Coordinates of the X the barrel is buried under, which no instruction gives directly.
    def part2(input) = location(input, 'X').to_s

    # Where `name` is. Instructions can be run backwards, a location can have several of them, and
    # matching ones show that two locations coincide, so solve all of them together, exactly. The
    # answer stands only if the instructions pin `name` down to a single spot.
    def location(input, name)
      row = reduce(parse(input).map(&:equation))[name]
      return row.total if row&.terms&.size == 1

      raise ArgumentError, "the instructions do not pin down #{name}"
    end

    private

    def parse(input) = input.lines(chomp: true).reject(&:empty?).map { |line| rule(line) }

    def rule(line)
      parts = LINE.match(line)&.named_captures(symbolize_names: true)&.compact
      raise ArgumentError, "unreadable instruction: #{line}" unless parts

      case parts
      in { name:, x:, y: } then Fixed.new(name, Point.parse(x, y))
      in { name:, dx:, dy:, from: } then Offset.new(name, from, Point.parse(dx, dy))
      in { name:, first:, second: } then Between.new(name, first, second)
      end
    end

    # Gauss-Jordan elimination: { name => row } where each row has coefficient 1 on its own name and
    # none on the other rows' names, so a row with only its own name gives that location exactly.
    def reduce(equations) = equations.each_with_object({}) { |equation, rows| add_row(rows, equation) }

    def add_row(rows, equation)
      row = rows.reduce(equation) { |left, (name, pivot)| left.without(name, pivot) }
      return check_consistent(row) if row.terms.empty?

      name = row.terms.each_key.first
      row = row.solved_for(name)
      rows.transform_values! { |other| other.without(name, row) }
      rows[name] = row
    end

    def check_consistent(row)
      raise ArgumentError, 'the instructions contradict each other' unless row.total.zero?
    end
  end
end
