class CollisionHandler
  def initialize
  
  end
  def get_rows_position(enemies)
    rows = []

    puts enemies[1][1].x == enemies[2][1].x

    enemies[1].length.times {|i| rows << enemies[i][1].x}

    rows
  end
  def intersects_row(bullet,enemies)
    ## Get rows positions
    rows = get_rows_position(enemies)
    p rows

  end
end

