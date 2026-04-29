# Bird.rb — Defines the Bird superclass for Lab 10.
#
# Begun by: Prof. Adams, for CS 214 at Calvin University.
# Updated by: Prof. Araújo in Spring 2026
# Completed by:
# Date:

class Bird

  attr_reader :name

  def initialize(name)
    @name = name
  end

  def call
    'Squaaaaaaawk!'
  end

  def className
    self.class.to_s
  end

  def movement
    raise NotImplementedError, "#{self.class} must implement movement"
  end

  def print
    puts name + " " + className + " just " + movement + " and said, \"" + call + "\""
  end

end