### Part 1 ###
p File.open('input.txt').map { |line| line[1..-1].to_i * (line[0] == 'R' ? 1 : -1) } .reduce([50]) { |sums, line| sums << (sums.last + line) % 100 } .sum { |elem| elem == 0 ? 1 : 0 }
### Part 2 ###
p File.open('input.txt').inject([]) { |arr, line| arr += [(line[0] == 'R' ? 1 : -1)] * line[1..-1].to_i } .reduce([50]) { |sums, line| sums << (sums.last + line) % 100 } .sum { |elem| elem == 0 ? 1 : 0 }
