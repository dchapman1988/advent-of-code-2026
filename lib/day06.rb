# frozen_string_literal: true

# Day 6: Obscured Airfield
module Day06
  CORNER_WIRES = 2 # a light on a corner of the grid has just two wires

  class << self
    # ID of the light in the middle of the grid: the one whose farthest corner is nearest.
    def part1(input)
      lights = wiring(input)
      distances = corners(lights).map { |corner| distances_from(lights, corner) }
      lights.keys.min_by { |light| distances.map { it[light] }.max }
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
  end
end
