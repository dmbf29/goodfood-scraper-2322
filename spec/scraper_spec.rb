require_relative '../scraper'

# describe
# it
# expect

describe '#fetch_recipe_urls' do
  it 'should return an array' do
    expect(fetch_recipe_urls('pizza')).to be_an(Array)
  end

  it 'should return 5 urls' do
    expect(fetch_recipe_urls('pizza').size).to eq(5)
  end
end

describe '#scrape_recipe_info' do
  it 'should return a hash' do
    actual = scrape_recipe_info('https://www.bbcgoodfood.com/recipes/chocolate-crunch')
    expect(actual).to be_a(Hash)
  end

  it 'should return the correct info for a recipe' do
    actual = scrape_recipe_info('https://www.bbcgoodfood.com/recipes/chocolate-crunch')
    expect(actual[:name]).to eq('Chocolate concrete')
    expect(actual[:description]).to eq("Indulge in this chocolate concrete cake whenever you need a sweet treat. They're lovely with a cup of tea or coffee")
    expect(actual[:difficulty]).to eq('Easy')
    expect(actual[:prep_time]).to eq('10 mins')
    expect(actual[:cook_time]).to eq('35 mins')
    expect(actual[:rating]).to eq(4.2)
  end
end
