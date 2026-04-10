class CartEvent < ApplicationRecord
  belongs_to :tenant
  belongs_to :cart, touch: true

  validates :event_id, :event_type, :occurred_at, presence: true
  validates :event_id, uniqueness: true
end
