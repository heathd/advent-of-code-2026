#!/usr/bin/env ruby
#
class Day2
  WAYPOINTS = "oygbvr"

  def initialize(starting_position)
    @position = starting_position
  end

  def move(command, cycle_offset)
    position = WAYPOINTS.index(command) - cycle_offset
    position % WAYPOINTS.length + 1
  end

  def distance(program, starting_position = 0)
    program.chars.inject(starting_position) do |position, command|
      cycle_offset = position % 6
      position + move(command, cycle_offset)
    end
  end


  def furthest_available_cmd(available_cmds, last_cmd)
    start_pos = move(last_cmd, 0) % 6

    by_distance = available_cmds.map { |cmd| [cmd, move(cmd, start_pos)]}
    sorted = by_distance.sort_by {|cmd, step_size| -step_size}
    furthest_command, _ = sorted.first
    furthest_command
  end

  def optimise_program(program)
    counts = program.chars.group_by {|cmd| cmd}.transform_values {|list| list.size }

    available_cmds = counts.keys
    last_cmd = "r"
    optimised_program = ""
    while available_cmds.any?
      next_move = furthest_available_cmd(available_cmds, last_cmd)
      optimised_program << next_move * counts.fetch(next_move)
      available_cmds = available_cmds - [next_move]
      last_cmd = next_move
    end

    optimised_program
  end

  def distance_of_optimised_program(program)
    distance(optimise_program(program))
  end
end

if __FILE__ == $0 then
  puts Day2.new(0).distance(ARGF.read)
end