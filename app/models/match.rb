class Match < ApplicationRecord
  belongs_to :winner, class_name: "Player", optional: false, counter_cache: :wins_count
  belongs_to :loser, class_name: "Player", optional: false, counter_cache: :losses_count

  validate :winner_and_loser_must_be_different, if: -> { winner_id && loser_id }

  private

  def winner_and_loser_must_be_different
    errors.add(:base, "Winner and loser must be different") if winner_id == loser_id
  end
end
