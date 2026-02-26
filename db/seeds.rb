require "open-uri"
require "json"
url = "https://tmdb.lewagon.com/movie/top_rated"

json = URI.open(url).read
data = JSON.parse(json)

Bookmark.destroy_all
List.destroy_all
Movie.destroy_all

data["results"].each do |movie|

  poster_url = "https://image.tmdb.org/t/p/w500#{movie["poster_path"]}"

 Movie.create!(
    title: movie["title"],
    overview: movie["overview"],
    rating: movie["vote_average"],
    poster_url: poster_url
  )
end

puts "#{Movie.count}"
