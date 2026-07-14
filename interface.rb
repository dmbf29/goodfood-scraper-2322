require_relative 'scraper'
require 'json'

puts "What kind of recipes do you want to download?"
keyword = gets.chomp

# get 5 recipe urls for that ingredient
urls = fetch_recipe_urls(keyword)
# build an array of hashes for each recipe
recipes = urls.map do |url|
  scrape_recipe_info(url)
end
p recipes
# save those into a JSON file

filepath = "#{keyword}.json"
File.open(filepath, "wb") do |file|
  file.write(JSON.generate(recipes))
end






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
