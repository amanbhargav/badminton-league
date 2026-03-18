class LeaderboardController < ApplicationController
  def index
    @players = Player.all

    @players = @players.active.sort_by do |p|
      [ -p.wins_count, p.losses_count ]
    end
  end
end
