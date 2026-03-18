class MatchesController < ApplicationController
  def index
    @matches = Match.includes(:winner, :loser).order(created_at: :desc)
  end

  def new
    @match = Match.new
    @players = Player.active.order(:name)
  end

  def create
    @match = Match.new(match_params)
    @players = Player.active.order(:name)

    if @match.save
      redirect_to matches_path, notice: "Match recorded"
    else
      render :new
    end
  end

  private

  def match_params
    params.require(:match).permit(:winner_id, :loser_id)
  end
end
