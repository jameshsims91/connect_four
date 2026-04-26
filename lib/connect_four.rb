class Connect_Four
  attr_reader :board

  def initialize
    @board = Array.new(6) { Array.new(7) }
  end

  def piece1
    "\u2649" # ♉
  end

  def piece2
    "\u264E" # ♎
  end

  # Logic for the coin flip test
  def determine_first_player
    rand(2).zero? ? 'piece1' : 'piece2'
  end

  def drop_piece(column, piece)
    5.downto(0) do |row|
      if @board[row][column].nil?
        @board[row][column] = piece
        return true
      end
    end
    false
  end

  def display_board
    @board.each do |row|
      formatted = row.map { |cell| cell.nil? ? ' ' : cell }.join(' | ')
      puts "| #{formatted} |"
    end
  end

  def play
    current_player = (determine_first_player == 'piece1' ? piece1 : piece2)
    until game_over?
      display_board
      puts "Current Player: #{current_player}"
      print 'Enter column (0-6) to drop your piece: '

      column = gets.chomp.to_i

      if drop_piece(column, current_player)
        if game_over?
          display_board
          if check_winner(current_player)
            puts "Congratulations! Player #{current_player} wins!"
          else
            puts "It's a draw!"
          end
          break
        end
        current_player = (current_player == piece1 ? piece2 : piece1)
      else
        puts 'Column full! Try again.'
      end
    end
  end

  def game_over?
    check_winner(piece1) || check_winner(piece2) || board_full?
  end

  def board_full?
    @board[0].all? { |cell| !cell.nil? }
  end

  def check_winner(piece)
    6.times do |r|
      4.times { |c| return true if (0..3).all? { |i| @board[r][c + i] == piece } }
    end

    3.times do |r|
      7.times { |c| return true if (0..3).all? { |i| @board[r + i][c] == piece } }
    end

    (3..5).each do |r|
      (0..3).each { |c| return true if (0..3).all? { |i| @board[r - i][c + i] == piece } }
    end

    (0..2).each do |r|
      (0..3).each { |c| return true if (0..3).all? { |i| @board[r + i][c + i] == piece } }
    end

    false
  end
end

game = Connect_Four.new
game.play
