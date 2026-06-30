class User < ApplicationRecord
  # Include default devise modules. Others available are:
  # :confirmable, :lockable, :timeoutable, :trackable and :omniauthable
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable

  # --- Associations ------------------------------------------------------
  has_many :created_events, foreign_key: :creator_id, class_name: 'Event', dependent: :destroy, inverse_of: :creator

  has_many :attendances, foreign_key: :attendee_id, class_name: 'EventAttendance', dependent: :destroy
  has_many :attended_events, through: :attendances, source: :attended_event

  has_many :received_invitations, foreign_key: :invitee_id, class_name: 'EventInvitation', dependent: :destroy
  has_many :event_invitations, through: :received_invitations, source: :event

  has_many :sent_invitations, foreign_key: :inviter_id, class_name: 'EventInvitation', dependent: :destroy
end
