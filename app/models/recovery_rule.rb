class RecoveryRule < ApplicationRecord
  belongs_to :tenant

  validates :abandoned_after_minutes, presence: true, numericality: { greater_than: 0 }
end
