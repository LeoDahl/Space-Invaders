  require_relative "playerbullet.rb"
  
  class Player

  attr_reader :bullets, :x, :y

  def initialize
    @image = Gosu::Image.new("misc/images/Ship.png", :retro => true)
  
    @x = 0
    @y = 350
    @velocity = 5
    @squash = 2.5
    @bullets = []

    @lastshot = Gosu.milliseconds

  end
  def draw
    @image.draw(@x,@y, 1, @squash*0.5, @squash)
  end
  def move_left
    @x -= @velocity
  end
  def move_right
    @x += @velocity
  end
  def shoot
    if (Gosu.milliseconds - @lastshot) > 500
      puts "shoot"

      bullet = PlayerBullet.new(@x, @y) ## 47 för centrering
      @bullets.push(bullet)
      @lastshot = Gosu.milliseconds
    end
  end

end