# frozen_string_literal: true

# Day 6: Obscured Airfield
module Day06
  CORNER_WIRES = 2 # a light on a corner of the grid has just two wires

  # Where the manual says to put lights 1, 2 and 3, and the light to look up.
  ANCHORS = { 1 => [47, 30], 2 => [29, 59], 3 => [56, 35] }.freeze
  TARGET_LIGHT = 2026

  # The eight ways to rotate and flip a grid, as functions of an [x, y] point.
  ORIENTATIONS = [1, -1].product([1, -1], [true, false]).map do |sign_x, sign_y, swap|
    lambda do |(x, y)|
      x, y = y, x if swap
      [sign_x * x, sign_y * y]
    end
  end.freeze

  class << self
    # ID of the light in the middle of the grid: the one whose farthest corner is nearest.
    def part1(input)
      lights = wiring(input)
      distances = corners(lights).map { |corner| distances_from(lights, corner) }
      lights.keys.min_by { |light| distances.map { it[light] }.max }
    end

    # "x,y" of `light` once the grid is turned and shifted to put the anchor lights on their coordinates.
    def part2(input, anchors: ANCHORS, light: TARGET_LIGHT)
      lights = wiring(input)
      layout = layout(lights)
      placement(layout, anchors).call(layout.fetch(light)).join(',')
    end

    private

    def corners(lights) = lights.select { |_, wired| wired.size == CORNER_WIRES }.keys

    # { light => Set of the lights wired to it }. Wires work in both directions.
    def wiring(input)
      wires = input.split.flat_map { |line| line_wires(line) }
      wires.each_with_object(Hash.new { |hash, light| hash[light] = Set.new }) do |(first, second), lights|
        lights[first] << second
        lights[second] << first
      end
    end

    # "5-7,6,2" wires light 5 to 7, 6 and 2.
    def line_wires(line)
      light, others = line.split('-', 2)
      others.split(',').map { |other| [Integer(light), Integer(other)] }
    end

    # Number of wires between `start` and each light it can reach.
    def distances_from(lights, start)
      distances = { start => 0 }
      pending = [start]
      until pending.empty?
        light = pending.shift
        lights[light].reject { distances.key?(it) }.each do |neighbor|
          distances[neighbor] = distances[light] + 1
          pending << neighbor
        end
      end
      distances
    end

    # { light => [x, y] } with a corner at [0, 0], in whatever orientation the manual happens to unfold.
    def layout(lights)
      origin, *others = corners(lights)
      from_origin = distances_from(lights, origin)
      side = (from_origin.values.max / 2) + 1
      from_east = distances_from(lights, others.find { |corner| from_origin[corner] == side - 1 })
      lights.keys.to_h { |light| [light, spot(from_origin[light], from_east[light], side)] }
    end

    # A light at [x, y] is x + y wires from the origin corner and (side - 1 - x) + y from the next corner along.
    def spot(from_origin, from_east, side)
      x = (from_origin - from_east + side - 1) / 2
      [x, from_origin - x]
    end

    # The turn, flip and shift that puts every anchor light on its coordinates.
    def placement(layout, anchors)
      fits = ->(place) { anchors.all? { |light, spot| place.call(layout.fetch(light)) == spot } }
      placements(layout, anchors).find(&fits) || raise(ArgumentError, 'no rotation or flip fits the anchors')
    end

    # One candidate per orientation, shifted so the first anchor lands where it should.
    def placements(layout, anchors)
      light, spot = anchors.first
      ORIENTATIONS.map do |orient|
        shift = spot.zip(orient.call(layout.fetch(light))).map { |wanted, got| wanted - got }
        ->(point) { orient.call(point).zip(shift).map(&:sum) }
      end
    end
  end
end
