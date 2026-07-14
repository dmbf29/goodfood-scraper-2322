require 'open-uri'
require 'nokogiri'

def fetch_recipe_urls(keyword)
  url = "https://www.bbcgoodfood.com/search/recipes?q=#{keyword}"
  html = URI.parse(url).read
  elements = Nokogiri::HTML.parse(html)
  elements.search('.card__content .link').first(5).map do |element|
    element.attributes['href'].value
  end
  # search for the link inside of the card
  # return an array of urls
end

def scrape_recipe_info(url)
  html = URI.parse(url).read
  elements = Nokogiri::HTML.parse(html)
  name = elements.search('.heading-1').text.strip # molika / kylie
  description = elements.search('#recipe-masthead-description-region .editor-content').text.strip # cassio / twinky
  difficulty = elements.search('.recipe-cook-and-prep-details__item')[1].text.strip # drew
  prep_time = elements.search('.recipe-cook-and-prep-details__item time')[0].text.strip # matt
  cook_time = elements.search('.recipe-cook-and-prep-details__item time').last.text.strip # yusuke / ayaka
  rating = elements.search('.mt-lg .rating__values .sr-only').text.strip.match(/\d+\.\d+/)[0].to_f # gifta
  {
    name: name,
    description: description,
    difficulty: difficulty,
    prep_time: prep_time,
    cook_time: cook_time,
    rating: rating
  }
  # should return a hash of recipe info
end

# p fetch_recipe_urls('cheese')
