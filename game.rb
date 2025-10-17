require "gosu"
require_relative "classes/player"
require_relative "classes/enemy"
require_relative "classes/collisionHandler"

class Game < Gosu::Window
  def initialize
    super 450, 450
    self.caption = "Space Invaders"
    @ColHandler = CollisionHandler.new()
    @player = Player.new()
    @enemies = []
    @enemyboundaries = [5,10]
    @enemyArray = Array.new(@enemyboundaries[1]) {Array.new(@enemyboundaries[0])}

    rows = @enemyArray[0]
    columns = @enemyArray[1]

    @ms_clock = 0
    @direction = 1
    createEnemyLine()
    
  end

  def createEnemyLine
    i = -1
    row = 0
    @enemyboundaries[0].times do
      row += 1
      @enemyboundaries[1].times do 
        i += 1
        @enemy = Enemy.new(i, row)
        @enemies.push(@enemy)
        @enemyArray[row][i] = @enemy
      end
      i = -1
    end 
  end


  def update  
    @player.move_left if Gosu.button_down? Gosu::KB_LEFT
    @player.move_right if Gosu.button_down? Gosu::KB_RIGHT
    @player.shoot if Gosu.button_down? Gosu::KbSpace
    @enemies.reject! {|enemy| enemy.dead}

    ## tick clock
    if (Gosu.milliseconds - @ms_clock) > 1000
      @ms_clock = Gosu.milliseconds
      if @enemies.first.wall_collision? || @enemies.last.wall_collision?
        @enemies.each {|enemy| enemy.movedown}
      end
      @enemies.each {|enemy| enemy.move}
    end
  end

  def draw
    @player.draw
    @player.bullets.each do |bullet|
      bullet.draw
    end
    @enemies.each do |enemy| 
      enemy.draw
    end
    @ColHandler.intersects_row(@player.bullets, @enemyArray)
  end

end

Game.new.show
