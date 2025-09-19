require_relative "playerbullet.rb"

class Enemy
  def initialize(id, row)
    @id = id
    @row = row

    @image = Gosu::Image.new("misc/images/Enemy.png")
    @x = 20
    @y = 100
    @newx = nil
    @newy = nil
    @velocity = 5
    @squash = 0.2
    @dead = false
  end
  def draw(timedrop, turn)
    
    @newx = @x+70 * @id + turn*1
    @newy = @y+60 * @row+(timedrop*70)
    @image.draw(@newx,@newy, 1, @squash, @squash)
  end
  def getX
    @newx
  end
  def setX(x)
    @newx = x
  end
  def boundaries
    xbounds = [@newx, @newx+305*0.2]
    ybounds = [@newy, @newy+240*0.2]
    return [xbounds, ybounds]
  end

  def dead?
    @dead
  end

  def die
    @dead = true
  end
end