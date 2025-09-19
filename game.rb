require "gosu"
require_relative "classes/player"
require_relative "classes/enemy"

class Game < Gosu::Window
  def initialize
    super 900,1000
    self.caption = "Space Invaders"
    @velocity = 1
    @player = Player.new()
    @enemies = []

    @timedrop = 0
    @timetilldrop = 10000
    @turn = 1
    @direction = 1

    @haschanged = false
    @lastmovetime = 0
    createEnemyLine()

  end
  def createEnemyLine
    line = []
    i = -1
    row = 0
    5.times do
      row += 1
      10.times do 
        i += 1
        @enemy = Enemy.new(i, row)
        @enemies.push(@enemy)
      end
      i = -1
    end
  
  end

  def update()
    @player.move_left if Gosu.button_down? Gosu::KB_LEFT
    @player.move_right if Gosu.button_down? Gosu::KB_RIGHT
    @player.shoot if Gosu.button_down? Gosu::KbSpace
    @enemies.reject! {|enemy| enemy.dead?}
  end

  def draw()
    ## Draw enemies
    @enemies.each do |enemy|
      enemyx = enemy.getX.to_i
      ## Check if bullet is in boundary
      @bullets = @player.getBullets()
      @bullets.each do |bullet|
        pos = bullet.getPos
        boundaries = enemy.boundaries
        ybounds = boundaries[1]
        xbounds = boundaries[0] 
        if ybounds[1] > pos[1] && pos[1] > ybounds[0]
          if xbounds[1] > pos[0] && pos[0] > xbounds[0] 
            @enemies.delete(enemy)
            @bullets.delete(bullet)
            enemy.die
          end
        end
      end

      
      if (enemyx > 845)
        @direction = -1
        if @haschanged == false then
          @timedrop += 1
          @haschanged = true
        end
      elsif (enemyx < 0)
        @direction = 1
        @haschanged = false
      end

      @bullets = @player.getBullets()
      @bullets.each do |bullet|
        if bullet.getY() < -1000 
            puts "destroying"
            y = bullet.getY
            bullet.close
            @bullets.delete(bullet)
        else
          bullet.draw()
        end
      end

      if (Gosu.milliseconds - @lastmovetime) > 500 
        @turn = @turn + 20 * @direction
        @lastmovetime = Gosu.milliseconds
      end
      enemy.draw(@timedrop, @turn)
    end
    @player.draw
  end
end

Game.new.show
