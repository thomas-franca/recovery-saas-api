class Cart < ApplicationRecord
  belongs_to :tenant
  has_many :cart_events, dependent: :destroy

  validates :external_id, presence: true
  validates :status, presence: true
end
