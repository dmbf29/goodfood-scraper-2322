require_relative 'scraper'

puts "What kind of recipes do you want to download?"
ingredient = gets.chomp

# get 5 recipe urls for that ingredient
# build an array of hashes for each recipe
# save those into a JSON file









# Example of a recipe
url = 'https://www.bbcgoodfood.com/recipes/chocolate-crunch'
# should give us:
{
  name: 'Chocolate concrete',
  description: "Indulge in this chocolate concrete cake whenever you need a sweet treat. They're lovely with a cup of tea or coffee",
  difficulty: 'Easy',
  prep_time: '10 mins',
  cook_time: '35 mins',
  rating: 4.2
}
