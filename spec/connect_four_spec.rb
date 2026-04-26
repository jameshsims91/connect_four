require 'rspec'
require 'connect_four'

RSpec.describe Connect_Four do
  let(:game) { described_class.new }
  let(:p1) { game.piece1 }
  let(:p2) { game.piece2 }

  describe '#piece symbols' do
    it 'returns the Taurus symbol for piece1' do
      expect(game.piece1).to eql("\u2649")
    end

    it 'returns the Libra symbol for piece2' do
      expect(game.piece2).to eql("\u264E")
    end
  end

  describe '#determine_first_player' do
    context 'when the coin flip is heads (0)' do
      it 'assigns piece1' do
        allow(game).to receive(:rand).with(2).and_return(0)
        expect(game.determine_first_player).to eq('piece1')
      end
    end

    context 'when the coin flip is tails (1)' do
      it 'assigns piece2' do
        allow(game).to receive(:rand).with(2).and_return(1)
        expect(game.determine_first_player).to eq('piece2')
      end
    end
  end

  describe '#drop_piece' do
    it 'places the piece in the bottom row (index 5) of an empty column' do
      game.drop_piece(0, p1)
      expect(game.board[5][0]).to eq(p1)
    end

    it 'stacks the second piece in the same column on row 4' do
      game.drop_piece(0, p1)
      game.drop_piece(0, p2)
      expect(game.board[4][0]).to eq(p2)
    end

    it 'returns false if the column is full (after 6 drops)' do
      6.times { game.drop_piece(0, p1) }
      expect(game.drop_piece(0, p1)).to be false
    end
  end

  describe '#display_board' do
    it 'prints the board structure to stdout' do
      game.drop_piece(0, p1)

      expect { game.display_board }.to output(/#{p1}/).to_stdout
    end
  end

  describe '#play' do
    it 'stops the loop when a player wins' do
      allow(game).to receive(:gets).and_return('3', '4')
      allow(game).to receive(:game_over?).and_return(true)
      expect { game.play }.not_to raise_error
    end
  end

  describe '#game_over?' do
    it 'returns true if piece1 wins' do
      4.times { |i| game.drop_piece(i, p1) }
      expect(game.game_over?).to be true
    end

    it 'returns true if piece2 wins' do
      4.times { game.drop_piece(0, p2) }
      expect(game.game_over?).to be true
    end

    it 'returns true if the board is full' do
      allow(game).to receive(:board_full?).and_return(true)
      expect(game.game_over?).to be true
    end

    it 'returns false if the game is still in progress' do
      expect(game.game_over?).to be false
    end
  end

  describe '#check_winner' do
    it 'returns true for a horizontal win' do
      4.times { |i| game.drop_piece(i, p1) }
      expect(game.check_winner(p1)).to be true
    end

    it 'returns true for a vertical win' do
      4.times { game.drop_piece(0, p1) }
      expect(game.check_winner(p1)).to be true
    end

    it 'returns true for a diagonal win (/)' do
      (0..3).each { |i| game.board[5 - i][i] = p1 }
      expect(game.check_winner(p1)).to be true
    end

    it 'returns false if no one has won' do
      expect(game.check_winner(p1)).to be false
    end
  end
end
