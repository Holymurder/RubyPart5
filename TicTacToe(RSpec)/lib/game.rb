require_relative "board"

class Game
  def initialize
    @board = Board.new
    @turn = :X
  end

  def board
    @board
  end

  def display_board
    puts '-' * 13
    @board.board_array.each do |row|
      puts "| #{row.join(' | ')} |"
      puts '-' * 13
    end
  end

  def play
    until finished?
      move = prompt_move
      if @board.make_play(current_player, *move)
        system('clear')
        display_board
      else
        puts "Неправильний ход."
        puts "Спробуй знову, #{current_player}"
      end
      switch_turn
    end
  end

  def prompt_move
    print "Введи свій хiд (ряд колонка): "
    gets.split.map(&:to_i)
  end

  def finished?
    winner = @board.check_victory
    if winner
      puts "#{winner} Перемiг!"
      true
    else
      false
    end
  end

  def current_player
    @turn
  end

  def switch_turn
    @turn = (@turn == :X ? :O : :X)
  end
end