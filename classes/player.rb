  require_relative "playerbullet.rb"
  
  class Player
  def initialize
    @image = Gosu::Image.new("misc/images/Ship.png")
  
    @x = 100
    @y = 900
    @velocity = 5
    @squash = 0.2
    @bullets = []

    @lastshot = Gosu.milliseconds

  end
  def draw
    @image.draw(@x,@y, 1, @squash, @squash)
  end
  def move_left
    @x -= @velocity
  end
  def move_right
    @x += @velocity
  end
  def shoot()
    if (Gosu.milliseconds - @lastshot) > 500
      bullet = PlayerBullet.new(@x+47, @y+10) ## 47 för centrering
      @bullets.push(bullet)
      @lastshot = Gosu.milliseconds
      
    end
  end
  def getBullets()
    @bullets
  end
end