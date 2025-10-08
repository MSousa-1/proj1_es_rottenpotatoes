# db/seeds.rb
more_movies = [
  { title: 'Star Wars', rating: 'PG', release_date: '1977-05-25' },
  { title: 'Casablanca', rating: 'PG', release_date: '1942-11-26' },
  { title: 'The Godfather', rating: 'R', release_date: '1972-03-24' },
  { title: 'Aladdin', rating: 'G', release_date: '1992-11-25' }
]

more_movies.each do |movie|
  Movie.create!(movie)
end
