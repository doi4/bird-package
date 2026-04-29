# birds.rb — Driver program for Lab 10: Inheritance and Polymorphism.
#
# Begun by: Prof. Adams, for CS 214 at Calvin University.
# Updated by: Prof. Araújo in Spring 2026
# Completed by:
# Date:

require_relative 'Duck.rb'
require_relative 'Goose.rb'
require_relative 'Owl.rb'
require_relative 'Penguin.rb'
require_relative 'Ostrich.rb'
require_relative 'Kiwi.rb'

puts "\nWelcome to the Bird Park!\n\n"

bird1 = Duck.new "Donald"
bird1.print

bird2 = Goose.new "Mother"
bird2.print

bird3 = Owl.new "Woodsey"
bird3.print

bird4 = Penguin.new "Peter"
bird4.print

bird5 = Ostrich.new "Orville"
bird5.print

bird6 = Kiwi.new "Kim"
bird6.print

puts "\n"