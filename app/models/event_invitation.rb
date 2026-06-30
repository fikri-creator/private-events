class EventInvitation < ApplicationRecord
  belongs_to :event
  belongs_to :invitee, class_name: 'User'
  belongs_to :inviter, class_name: 'User', optional: true

  validates :invitee_id, uniqueness: { scope: :event_id }
end