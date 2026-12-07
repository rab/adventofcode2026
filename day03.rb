# --- Day 3: Foggy Forest ---

# The train comes to a stop in a large, misty forest. The Elves are here for petrichor, and they
# need the highest quality petrichor possible. The best petrichor comes from natural forests, but
# the Elves are having trouble remembering whether this part of the forest is natural or
# artificial.
#
# The local afforestation protocols call for trees in artificial forests to be somewhat evenly
# spaced, causing them to sometimes appear in predictable arrangements. Even if the forest has
# been left unattended for a while, these predictable arrangements can sometimes still be
# detected.
#
# That's where you come in. The Elves hand you a map of all of the trees in the area (your puzzle
# input).
#
# The map is a grid where each position either contains a tree (#) or just ground (.). Your job is
# to count the number of times that four trees occur exactly at the four corners of a grid-aligned
# square.
#
# For example, each of these small maps contains one square:
#
# #...#
# .....
# .....
# .....
# #...#
#
# .#..#
# .....
# .....
# .#..#
# .....
#
# .....
# .....
# .##..
# .##..
# .....
#
# #.###
# .##.#
# ##.##
# .#.#.
# .##.#
#
# These maps each contain two squares:
#
# #..#
# .##.
# .##.
# #..#
#
# #...#
# .....
# ..#.#
# .....
# #.#.#
#
# #...#..
# .......
# ..#...#
# .......
# #...#..
# .......
# ..#...#
#
# .##..
# .##.#
# .....
# #.##.
# ..##.
#
# This map contains 5 squares (four small and one large):
#
# #.#.#
# .....
# #.#.#
# .....
# #.#.#
#
# This map contains 30 squares:
#
# #####
# #####
# #####
# #####
# #####
#
# Analyze your map of all the trees in the area. How many squares does the map contain?
#

# --- Part Two ---

# As you're finishing your analysis, one of the Elves points out that the local afforestation
# protocols don't actually require that the trees be planted in a grid-aligned way. The resulting
# squares might be rotated!

# Your job is once again to count squares, but now, you'll need to include squares at any
# rotation. For example, these maps each contain one square:

# #...#
# .....
# .....
# .....
# #...#

# .#...
# ....#
# .....
# #....
# ...#.

# ..#..
# .....
# #...#
# .....
# ..#..

# ....#..
# .......
# #......
# .......
# ......#
# .......
# ..#....

# These maps each contain 6 squares (four small squares, a medium square, and a large square):

# #..#..#
# .......
# .......
# #..#..#
# .......
# .......
# #..#..#

# ..#....
# ....#..
# .#....#
# ...#...
# #....#.
# ..#....
# ....#..

# This map contains 5 squares:

# #.###
# .##.#
# ##.##
# .#.#.
# .##.#

# This map contains 196 squares:

# #######
# #######
# #######
# #######
# #######
# #######
# #######

# Analyze your map again. Allowing for rotated squares, how many squares does the map contain?

require_relative 'input'

day = __FILE__[/\d+/].to_i(10)
input = Input.for_day(day, 2026)

while ARGV[0]
  case ARGV.shift
  when 'test'
    testing = true
  when 'debug'
    debugging = true
  end
end

expected = nil
expected2 = nil

if testing
  # input = <<~END
  # .##..
  # .##.#
  # .....
  # #.##.
  # ..##.
  # END
  # expected = 2
  # input = <<~END
  # #.#.#
  # .....
  # #.#.#
  # .....
  # #.#.#
  # END
  # expected = 5
  # input = <<~END
  # #######
  # #######
  # #######
  # #######
  # #######
  # #######
  # #######
  # END
  # expected = 196

  # expected2 = nil

  input = <<~END
  #...#
  .....
  .....
  .....
  #...#
  END

  input = <<~END
  .#...
  ....#
  .....
  #....
  ...#.
  END

  input = <<~END
  ..#..
  .....
  #...#
  .....
  ..#..
  END

  input = <<~END
  ....#..
  .......
  #......
  .......
  ......#
  .......
  ..#....
  END
  expected2 = 1

  # input = <<~END
  # #.###
  # .##.#
  # ##.##
  # .#.#.
  # .##.#
  # END
  # expected2 = 5

  input = <<~END
    ..#....
    ....#..
    .#....#
    ...#...
    #....#.
    ..#....
    ....#..
    END
  expected2 = 6

  # input = <<~END
  # #######
  # #######
  # #######
  # #######
  # #######
  # #######
  # #######
  # END
  # expected2 = nil
else
  puts "solving day #{day} from input"
end

forrest = []

part1 = 0
input.each_line(chomp: true) do |line|
  puts line if debugging
  forrest << line.chars
end

if debugging
  puts "\nFinal:", forrest.map(&:join)
end

side = forrest.length

unless side == forrest.first.length
  warn "there are #{side} rows, but #{forrest.first.length} columns"
end

unless forrest.map(&:length).uniq.size == 1
  warn "forrest rows are not uniform"
end

squares = Hash.new(0)
(1 .. (side - 1)).each do |s|
  puts "s=#{s}" if debugging
  (0 ... (side - s)).each do |row|
    puts " row=#{row}" if debugging
    (0 ... (side - s)).each do |col|
      puts "  col=#{col}" if debugging
      next unless forrest[row][col] == '#' # UL
      if forrest[row  ][col+s] == '#' &&   # UR
         forrest[row+s][col  ] == '#' &&   # LL
         forrest[row+s][col+s] == '#'      # LR
        puts "   add square #{s} at [#{row}][#{col}]" if debugging
        squares[s] += 1
      end
    end
  end
end

if debugging
  puts "Squares:", squares.inspect
end

part1 = squares.values.sum

puts "Part 1: ", part1
if testing && expected
  if expected == part1
    puts "GOOD"
  else
    puts "Expected #{expected}"
    exit 1
  end
end

skews = Hash.new {|h,sk| h[sk] = Hash.new(0) }
(1 .. (side - 1)).each do |s|
  puts "s=#{s}" if debugging
  (0 ... (side - s)).each do |row|
    puts " row=#{row}" if debugging
    (0 ... (side - s)).each do |col|
      puts "  col=#{col}" if debugging
      next unless forrest[row  ][col  ] == '#' # UL or just U (skewed)

      # 0 is just squares, that's easy (Part 1, obvs)
      if forrest[row  ][col+s] == '#' && # UR
         forrest[row+s][col  ] == '#' && # LL
         forrest[row+s][col+s] == '#'    # LR
        puts "   add square #{s} at [#{row}][#{col}]" if debugging
        skews[s][0] += 1
      end

      (1 ... side).each do |skew|
        # skew is the row offset the UR point (i.e., R)

        if [[row +0,       col +0],
            [row    +skew, col +s],
            [row +s +skew, col +s -skew],
            [row +s      , col    -skew]].all? {|r,c|
             (0...side).cover?(r) &&
               (0...side).cover?(c) &&
               forrest[r][c] == '#'
           }
        puts "   add square #{s} skew #{skew} at [#{row}][#{col}]" if debugging
        skews[s][skew] += 1
        end
      end

    end
  end
end

if debugging
  puts "Skews:", skews.inspect
end

part2 = skews.values.flat_map(&:values).sum

puts "Part 2: ", part2
if testing && expected2
  if expected2 == part2
    puts "GOOD"
  else
    puts "Expected #{expected2}"
    exit 1
  end
end
