require_relative "playerbullet.rb"

class Enemy

  @@direction = 1

  attr_accessor(:x, :y, :dead, :column, :row) #getters
  def initialize(column, row)
    @column = column
    @row = row
    @image = Gosu::Image.new("misc/images/Enemy.png", :retro => true)
    @x = 30 * @row
    @y = 30 * @column
    @squash = 2.5
    @dead = false
  end
  def move
    @x += 10 * @@direction
  end
  def movedown
    @y += 10
  end

  def wall_collision?
    if (@x == 0 && @@direction == -1)
      @@direction *= -1 
      return true
    elsif (@x == 420 && @@direction == 1) 
      @@direction *= -1
      return true
    end
    return false
  end
  
  def change_direction
    @@direction = @@direction * -1
  end
  def draw
    @image.draw(@x,@y, 1, @squash, @squash)
  end
  def exists?
    return yes
  end 
  
  
end