path = File.join(__dir__, 'input.txt')
# path = File.join(__dir__, 'input-example.txt')
lines = *File.readlines(path).to_a
content = File.read(path).strip
# content.scan(/\D\d{2}/) {|w| print "<<#{w}>> " }

sum = 50
counter = 0
counter2 = 0
lines.each do |line|
  dir, delta = line.match(/(\D)(\d{1,})/).captures
  delta = delta.to_i

  # if dir === 'L'
  #   sum -= delta
  # else
  #   sum += delta
  # end


  delta2 = delta.abs
  dir = dir === 'L' ? -1 : 1

  puts "start: #{sum}"
  puts "line #{line}"
  puts "delta: #{delta}"
  puts "dir: #{dir}"
  delta2.times do
    sum = (sum + dir)%100
    counter += 1 if(sum == 0)
  end

  puts "loc: #{sum}"
  # puts "counter: #{counter}"

end

puts "password is: #{counter}"