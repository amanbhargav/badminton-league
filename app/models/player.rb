class Player < ApplicationRecord
  has_many :won_matches, class_name: "Match", foreign_key: :winner_id
  has_many :lost_matches, class_name: "Match", foreign_key: :loser_id

  validates :name, presence: true, uniqueness: { case_sensitive: false, conditions: -> { where(active: true) } }

  scope :active, -> { where(active: true) }

  def total_match_count
    wins_count + losses_count
  end

  def deactivate!
    update!(active: false)
  end
end
