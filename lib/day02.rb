# frozen_string_literal: true

# Day 2: Fulminating Farmland
module Day02
  # Waypoints repeat as r, o, y, g, b, v. Maps a color to its place in the cycle.
  COLOR_ORDER = 'roygbv'.each_char.with_index.to_h.freeze

  class << self
    # Total distance of a program that starts on the first (red) waypoint.
    def part1(input)
      stops = [0, *input.strip.each_char.map { COLOR_ORDER.fetch(it) }]
      stops.each_cons(2).sum { |from, to| distance(from, to) }
    end

    private

    # The robot always moves to the very next waypoint of that color,
    # so the same color costs a full cycle rather than zero.
    def distance(from, to) = ((to - from - 1) % COLOR_ORDER.size) + 1
  end
end
