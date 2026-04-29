# birds_test.rb — Autograder for Lab 10: Inheritance and Polymorphism in Ruby.
#
# CS 214, Calvin University.
# Updated by: Prof. Araújo in Spring 2026

require_relative 'Duck.rb'
require_relative 'Goose.rb'
require_relative 'Owl.rb'
require_relative 'Penguin.rb'
require_relative 'Ostrich.rb'
require_relative 'Kiwi.rb'

passed = 0
failed = 0

check = lambda do |label, condition|
  if condition
    puts "  PASS: #{label}"
    passed += 1
  else
    puts "  FAIL: #{label}"
    failed += 1
  end
end

puts "=== Ruby Autograder: Lab 10 ===\n\n"

# Duck
puts "--- Duck ---"
d = Duck.new("Donald")
check.call("Duck inherits name",      d.name == "Donald")
check.call("Duck#call overridden",    d.call == 'Quack!')
check.call("Duck#className",          d.className == "Duck")
check.call("Duck#movement",           d.movement == "flew past")
bird_var = Duck.new("Daffy")
check.call("Duck#call via Bird var",  bird_var.call == 'Quack!')

# Goose
puts "\n--- Goose ---"
g = Goose.new("Mother")
check.call("Goose inherits name",     g.name == "Mother")
check.call("Goose#call overridden",   g.call == 'Honk!')
check.call("Goose#className",         g.className == "Goose")
check.call("Goose#movement",          g.movement == "flew past")
bird_var2 = Goose.new("Grey")
check.call("Goose#call via Bird var", bird_var2.call == 'Honk!')

# Owl
puts "\n--- Owl ---"
o = Owl.new("Woodsey")
check.call("Owl inherits name",       o.name == "Woodsey")
check.call("Owl#call overridden",     o.call == 'Whoo-hoo')
check.call("Owl#className",           o.className == "Owl")
check.call("Owl#movement",            o.movement == "flew past")
bird_var3 = Owl.new("Barney")
check.call("Owl#call via Bird var",   bird_var3.call == 'Whoo-hoo')

# Penguin
puts "\n--- Penguin ---"
p = Penguin.new("Peter")
check.call("Penguin inherits name",      p.name == "Peter")
check.call("Penguin#call overridden",    p.call == 'Huh-huh-huh-huuuuh')
check.call("Penguin#className",          p.className == "Penguin")
check.call("Penguin#movement",           p.movement == "walked past")
bird_var4 = Penguin.new("Pingu")
check.call("Penguin#call via Bird var",  bird_var4.call == 'Huh-huh-huh-huuuuh')

# Ostrich
puts "\n--- Ostrich ---"
os = Ostrich.new("Orville")
check.call("Ostrich inherits name",      os.name == "Orville")
check.call("Ostrich#call overridden",    os.call == 'Snork')
check.call("Ostrich#className",          os.className == "Ostrich")
check.call("Ostrich#movement",           os.movement == "walked past")
bird_var5 = Ostrich.new("Otto")
check.call("Ostrich#call via Bird var",  bird_var5.call == 'Snork')

# Kiwi
puts "\n--- Kiwi ---"
k = Kiwi.new("Kim")
check.call("Kiwi inherits name",         k.name == "Kim")
check.call("Kiwi#call overridden",       k.call == 'Eee-eee!')
check.call("Kiwi#className",             k.className == "Kiwi")
check.call("Kiwi#movement",              k.movement == "walked past")
bird_var6 = Kiwi.new("Kenny")
check.call("Kiwi#call via Bird var",     bird_var6.call == 'Eee-eee!')

# Summary
puts "\n=== Results: #{passed} passed, #{failed} failed ==="
exit(1) if failed > 0