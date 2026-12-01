# --- Day 1: Dusty Shed ---

# "So, you know how we've been having such bad weather?" The Elf's hat is almost blown off her
# head as she leads you further into the outskirts of the North Pole complex. "The planes haven't
# been able to fly for a while, which means we're getting quite low on supplies. If we don't get
# new parts soon, we won't have time to make all the presents for Christmas!"
#
# She leads you around a corner and toward a building you've never been inside. "Of course, we
# haven't always used planes." You almost trip over a long piece of metal as she slowly pushes
# open a rusty door on the side of the building. It takes your vision a few moments to adjust to
# the darkness; at first, all you can make out is dust and cobwebs.
#
# "That brings us to our backup plan." You finally manage to resolve the large machine in the
# middle of the room: it's a giant Christmas train! Elves are hurriedly cleaning, organizing,
# loading, and otherwise preparing the train for immediate departure.
#
# The Elf carefully leads you through the chaos. "There's an old rail network that reaches enough
# of the important facilities near here to get us what we need, if you're quick." Clearly, the
# Elves have already decided that you will be going on this mission.
#
# To save Christmas, the Elves need you to return with the supplies they need by December 12th.
#
# Collect stars by solving puzzles.  Two puzzles will be made available on each day; the second
# puzzle is unlocked when you complete the first.  Each puzzle grants one star. Good luck!
#
# There are only six more types of things that the Elves need to find and load on the train before
# it can depart. All of the crates, tanks, boxes, and bins are labeled with the ID number of the
# type of thing they contain; the Elves have even found a list of each container's ID number (your
# puzzle input) for you to reference.
#
# Unfortunately, although there was clearly a careful inventory management system at work here
# once, those records seem to have been lost, and so nobody remembers what each ID actually means.
#
# You approach a group of Elves searching for the contraptions, gizmos, and apparatuses. They have
# had no luck searching through the hundreds of crates, but one of the Elves seems to recall that
# they used to have a lot of apparatuses and gizmos and contraptions.
#
# Maybe there's a faster way to find what they're looking for: identify the three most common IDs
# in the list. For example:
#
# 57
# 57
# 55
# 57
# 76
# 78
# 57
# 45
# 43
# 78
# 43
# 76
# 43
# 78
# 57
# 45
# 57
# 76
# 43
# 43
# 76
#
# In this list, the three most common IDs are 76, 57, and 43. Surely, these are the IDs for the
# gizmos, contraptions, and apparatuses! (Multiplying these IDs together gives 186276.)
#
# Analyze your list of IDs. What do you get if you multiply together the three IDs which appear most often?
#

# --- Part Two ---

# That worked perfectly! The Elves quickly locate all the contraptions, apparatuses, and gizmos
# they need.

# While they're loaded onto the train, you go to help the Elves looking for the remaining three
# types of things they need: thingamabobs, thingamajigs, and screws. One of the Elves vaguely
# recalls her grandfather complaining about how he had to walk all the way across the shed every
# time he needed a thingamajig, thingamabob, or a screw, since there were always so few containers
# of each.

# This time, you'll need to identify the three least common IDs in the list. In the example list
# above, the three least common IDs are 45, 78, and 55; these multiply together to produce 193050.

# Analyze your list of IDs again. What do you get if you multiply together the three IDs which
# appear least often?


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

if testing
  input = <<~END
  57
  57
  55
  57
  76
  78
  57
  45
  43
  78
  43
  76
  43
  78
  57
  45
  57
  76
  43
  43
  76
  END
  expected = 186276
  expected2 = 193050
else
  puts "solving day #{day} from input"
end

ids = Hash.new(0)
part1 = 0
part2 = nil
input.each_line(chomp: true) do |line|
  puts line if debugging
  ids[line.to_i] += 1
end

if debugging
  puts "raw", ids.inspect
  puts "sort_by", ids.sort_by {_2}.inspect
  puts "first", ids.sort_by {_2}.map(&:first).inspect
  puts "last(3)", ids.sort_by {_2}.map(&:first).last(3).inspect
end
sorted = ids.sort_by {_2}.map(&:first)
part1 = sorted.last(3).reduce(:*)
part2 = sorted.first(3).reduce(:*)

puts "Part 1: ", part1
if testing && expected
  if expected == part1
    puts "GOOD"
  else
    puts "Expected #{expected}"
    exit 1
  end
end

puts "Part 2: ", part2
if testing && expected2
  if expected2 == part2
    puts "GOOD"
  else
    puts "Expected #{expected2}"
    exit 1
  end
end
