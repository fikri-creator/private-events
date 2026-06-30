# Private Events

A Rails app for creating and managing **private** events. Users sign up, create
events, invite other users, and RSVP to events they've been invited to. Built as
part of [The Odin Project – Ruby on Rails: Private Events][lesson].

**Source:** [github.com/fikri-creator/private-events][repo]

[lesson]: https://www.theodinproject.com/lessons/ruby-on-rails-private-events
[repo]: https://github.com/fikri-creator/private-events

## Features

- **Authentication** via Devise (sign-up, login, logout)
- **Events** with name, description, date, location, and privacy flag
- **Creator / Attendee / Invitee** associations with a many-to-many join table
- **Public events** are listed to everyone; **private events** are only visible
  to the creator, invitees, and attendees
- **Event dashboard** on `User#show` showing past and upcoming attended events
  in two separate lists
- **Past / Upcoming scopes** on `Event`
- **Creator-only actions**: edit, delete, toggle visibility, invite/remove
  invitees
- **Attendees** can cancel their own attendance

## Stack

- Ruby 2.7.8 (managed with [asdf][asdf]; see `.tool-versions`)
- Rails 7.0.10
- SQLite 3 (`gem 'sqlite3', '~> 1.4.4'`)
- Devise 5 for authentication
- Bootstrap 5 for styling (CSS via `cssbundling-rails`)
- Bundler installs gems into `./vendor/bundle`

[asdf]: https://asdf-vm.com/

## Getting started

```bash
# 1. Install dependencies
bundle install

# 2. Create + seed the database
DISABLE_SPRING=1 bundle exec rails db:create db:migrate db:seed

# 3. Run the server
DISABLE_SPRING=1 bundle exec rails server
```

Then visit [http://localhost:3000](http://localhost:3000).

> **Note:** `DISABLE_SPRING=1` is only needed in this sandbox because the
> Spring file-watcher fails on the unusual tmpfs path. In a normal environment
> plain `bundle exec rails server` works.

### Seed users

After `db:seed`, three accounts exist (all password `password123`):

| Email               | Role                                                    |
| ------------------- | ------------------------------------------------------- |
| `alice@example.com` | Creator of `Ruby Meetup` & private party                |
| `bob@example.com`   | Creator of `Book Club`                                  |
| `cara@example.com`  | Invitee to the private party, attendee of `Ruby Meetup` |

## Models

| Model             | Purpose                                             |
| ----------------- | --------------------------------------------------- |
| `User`            | Devise-managed user                                 |
| `Event`           | An event. `belongs_to :creator, class_name: 'User'` |
| `EventAttendance` | Join table — `attended_event_id`, `attendee_id`     |
| `EventInvitation` | Join table — `event_id`, `invitee_id`, `inviter_id` |

```ruby
# From app/models/event.rb
belongs_to :creator, class_name: 'User'
has_many :attendances, foreign_key: :attended_event_id, class_name: 'EventAttendance', dependent: :destroy
has_many :attendees,   through: :attendances, source: :attendee
has_many :invitations, foreign_key: :event_id, class_name: 'EventInvitation', dependent: :destroy
has_many :invitees,    through: :invitations, source: :invitee

scope :past,     -> { where('date < ?',  Time.current) }
scope :upcoming, -> { where('date >= ?', Time.current) }
```

## Routes

```
root                                          events#index
devise_for :users
resources :events do
  post :toggle_visibility, on: :member
  resources :attendances,  controller: 'event_attendances'
  resources :invitations,  controller: 'event_invitations'
end
resources :users, only: [:show]
```

## Lessons learned (build notes)

- `Event.past` / `Event.upcoming` started as class methods, then refactored to
  `scope`s on the model.
- The past / upcoming split on `User#show` is done in the view (per the lesson
  spec), using the scopes above to keep the controller clean.
- Private events are gated at the `EventsController#show` level: anyone not in
  `creator || invitees || attendees` is redirected back to the index with a
  flash alert.

---

Built for The Odin Project · MIT
