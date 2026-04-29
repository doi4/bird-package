# Duck.rb — Defines the Duck subclass of Bird for Lab 10.
#
# Begun by: Prof. Adams, for CS 214 at Calvin University.
# Updated by: Prof. Araújo in Spring 2026
# Completed by:
# Date:

require_relative 'FlyingBird.rb'

class Duck < FlyingBird

  def call
    'Quack!'
  end

end