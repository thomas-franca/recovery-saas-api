class Tenant < ApplicationRecord
  has_many :carts, dependent: :destroy
  has_many :cart_events, dependent: :destroy
  has_one :recovery_rule, dependent: :destroy

  validates :name, presence: true
  validates :api_key, presence: true, uniqueness: true
end
