class Event < ApplicationRecord
  # --- Associations ------------------------------------------------------
  belongs_to :creator, class_name: 'User'

  has_many :attendances, foreign_key: :attended_event_id, class_name: 'EventAttendance', dependent: :destroy
  has_many :attendees,   through: :attendances, source: :attendee

  has_many :invitations, foreign_key: :event_id, class_name: 'EventInvitation', dependent: :destroy
  has_many :invitees,    through: :invitations, source: :invitee

  # --- Scopes -----------------------------------------------------------
  scope :past,     -> { where('date < ?', Time.current) }
  scope :upcoming, -> { where('date >= ?', Time.current) }

  # --- Helpers ----------------------------------------------------------
  def past?
    date.present? && date < Time.current
  end

  def upcoming?
    date.present? && date >= Time.current
  end
end
