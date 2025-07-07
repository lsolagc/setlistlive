# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end

songs = [
  [ "Bohemian Rhapsody", "Queen" ],
  [ "Imagine", "John Lennon" ],
  [ "Stairway to Heaven", "Led Zeppelin" ],
  [ "Hey Jude", "The Beatles" ],
  [ "Like a Rolling Stone", "Bob Dylan" ],
  [ "Smells Like Teen Spirit", "Nirvana" ],
  [ "What's Going On", "Marvin Gaye" ],
  [ "Hotel California", "Eagles" ],
  [ "Sweet Child O' Mine", "Guns N' Roses" ],
  [ "Billie Jean", "Michael Jackson" ],
  [ "Comfortably Numb", "Pink Floyd" ],
  [ "Let It Be", "The Beatles" ],
  [ "Purple Rain", "Prince" ],
  [ "Wish You Were Here", "Pink Floyd" ],
  [ "Every Breath You Take", "The Police" ],
  [ "Losing My Religion", "R.E.M." ],
  [ "Wonderwall", "Oasis" ],
  [ "No Woman, No Cry", "Bob Marley" ],
  [ "Hallelujah", "Leonard Cohen" ],
  [ "Yesterday", "The Beatles" ],
  [ "One", "U2" ],
  [ "Born to Run", "Bruce Springsteen" ],
  [ "Livin' on a Prayer", "Bon Jovi" ],
  [ "With or Without You", "U2" ],
  [ "November Rain", "Guns N' Roses" ],
  [ "I Will Always Love You", "Whitney Houston" ],
  [ "Nothing Else Matters", "Metallica" ],
  [ "Another Brick in the Wall", "Pink Floyd" ],
  [ "Don't Stop Believin'", "Journey" ],
  [ "Beat It", "Michael Jackson" ],
  [ "Heroes", "David Bowie" ],
  [ "Black", "Pearl Jam" ],
  [ "Creep", "Radiohead" ],
  [ "Sultans of Swing", "Dire Straits" ],
  [ "Karma Police", "Radiohead" ],
  [ "Under Pressure", "Queen & David Bowie" ],
  [ "Let's Dance", "David Bowie" ],
  [ "Highway to Hell", "AC/DC" ],
  [ "Back in Black", "AC/DC" ],
  [ "Roxanne", "The Police" ],
  [ "Light My Fire", "The Doors" ],
  [ "Paint It Black", "The Rolling Stones" ],
  [ "Angie", "The Rolling Stones" ],
  [ "Piano Man", "Billy Joel" ],
  [ "Space Oddity", "David Bowie" ],
  [ "Superstition", "Stevie Wonder" ],
  [ "Sweet Home Alabama", "Lynyrd Skynyrd" ],
  [ "Free Fallin'", "Tom Petty" ],
  [ "American Pie", "Don McLean" ],
  [ "Dream On", "Aerosmith" ],
  [ "Whole Lotta Love", "Led Zeppelin" ],
  [ "Layla", "Derek and the Dominos" ],
  [ "Imagine Dragons", "Radioactive" ],
  [ "Zombie", "The Cranberries" ],
  [ "I Want to Break Free", "Queen" ],
  [ "Somebody to Love", "Queen" ],
  [ "Shallow", "Lady Gaga & Bradley Cooper" ],
  [ "Shape of You", "Ed Sheeran" ],
  [ "Rolling in the Deep", "Adele" ],
  [ "Thinking Out Loud", "Ed Sheeran" ],
  [ "Counting Stars", "OneRepublic" ],
  [ "Chandelier", "Sia" ],
  [ "Royals", "Lorde" ],
  [ "Radioactive", "Imagine Dragons" ],
  [ "Viva La Vida", "Coldplay" ],
  [ "Clocks", "Coldplay" ],
  [ "Fix You", "Coldplay" ],
  [ "Yellow", "Coldplay" ],
  [ "Uptown Funk", "Mark Ronson ft. Bruno Mars" ],
  [ "Happy", "Pharrell Williams" ],
  [ "Get Lucky", "Daft Punk ft. Pharrell Williams" ],
  [ "Can't Stop the Feeling!", "Justin Timberlake" ],
  [ "All of Me", "John Legend" ],
  [ "Someone Like You", "Adele" ],
  [ "Set Fire to the Rain", "Adele" ],
  [ "Hello", "Adele" ],
  [ "Bad Guy", "Billie Eilish" ],
  [ "Blinding Lights", "The Weeknd" ],
  [ "Take On Me", "a-ha" ],
  [ "Africa", "Toto" ],
  [ "Eye of the Tiger", "Survivor" ],
  [ "Don't Stop Me Now", "Queen" ],
  [ "We Will Rock You", "Queen" ],
  [ "We Are the Champions", "Queen" ],
  [ "Time", "Pink Floyd" ],
  [ "Money", "Pink Floyd" ],
  [ "Shine On You Crazy Diamond", "Pink Floyd" ],
  [ "Come Together", "The Beatles" ],
  [ "Help!", "The Beatles" ],
  [ "Twist and Shout", "The Beatles" ],
  [ "Let Her Go", "Passenger" ],
  [ "Demons", "Imagine Dragons" ],
  [ "Counting Stars", "OneRepublic" ],
  [ "Poker Face", "Lady Gaga" ],
  [ "Just the Way You Are", "Bruno Mars" ],
  [ "Locked Out of Heaven", "Bruno Mars" ],
  [ "Grenade", "Bruno Mars" ],
  [ "Sugar", "Maroon 5" ],
  [ "Moves Like Jagger", "Maroon 5" ],
  [ "She Will Be Loved", "Maroon 5" ]
]

songs.each do |name, author|
  Song.find_or_create_by!(name: name, author: author)
end

user = User.create(
  email_address: 'test.user@local.com',
  password: 'password',
  password_confirmation: 'password'
) unless User.exists?(email_address: 'test.user@local.com')

user ||= User.first

event = user.events.build(
  name: 'Show da banda TestUser',
  venue: 'Bar Localhost, número 127',
  start_date: Time.zone.now + 1.week,
)

user.songs << Song.all.sample(10) unless user.songs.any?
user.save!(validate: false)
user.reload

event.requests.build(
  song: user.songs.first,
  votes: 5
).save!(validate: false)

event.requests.build(
  song: user.songs.second,
  votes: 3
).save!(validate: false)

event.requests.build(
  song: user.songs.third,
  votes: 1
).save!(validate: false)

event.save!(validate: false)
