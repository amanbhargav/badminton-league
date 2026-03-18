class PlayersController < ApplicationController
  def index
    @players = Player.active.order(:name)
  end

  def new
    @player = Player.new
  end

  def create
    @player = Player.new(player_params)

    if @player.save
      redirect_to players_path, notice: "Player added"
    else
      render :new
    end
  end

  def destroy
    @player = Player.find(params[:id])
    if @player.deactivate!
      redirect_to players_path, notice: "Player removed"
    else
      redirect_to players_path, alert: @player.errors.full_messages.to_sentence
    end
  end

  private

  def player_params
    params.require(:player).permit(:name)
  end
end
