class PlayerBullet
  def initialize(x,y)
    @image = Gosu::Image.new("misc/images/PlrBullet.png")
    @x = x
    @y = y
    
    
  end
  def update

  end
  def draw
    @y = @y - 2
    @image.draw(@x,@y)
  end
  def getY
    @y
  end
  def getPos
    [@x,@y]
  end
  def close
    @image = nil
  end
  
end