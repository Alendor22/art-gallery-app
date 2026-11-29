artists = [
  { name: "Pablo Picaso", age: 91, gender: "M" },
  { name: "Vincent Van Gogh", age: 37, gender: "M" },
  { name: "Jean-Michel Basquiat", age: 27, gender: "M" },
  { name: "Max Ernst", age: 84, gender: "M" },
  { name: "Salvidor Dali", age: 87, gender: "M" },
  { name: "Andy Warhol", age: 58, gender: "M" },
  { name: "Fransico Goya", age: 82, gender: "M" },
  { name: "Keith Harring", age: 31, gender: "M" }
]

artist_records = artists.to_h do |attributes|
  artist = Artist.find_or_initialize_by(name: attributes[:name])
  artist.update!(attributes)
  [attributes[:name], artist]
end

paintings = [
  { title: "The Marriage of Heaven and Hell", style: "Abstract art", price: 6000000, url: "https://bit.ly/__TMBHH", artist: "Keith Harring" },
  { title: "Guernica", style: "Cubism", price: 200000000, url: "https://bit.ly/__Guernica", artist: "Pablo Picaso" },
  { title: "The Starry Night", style: "Post-Impressionism", price: 115000000, url: "https://bit.ly/_TSN", artist: "Vincent Van Gogh" },
  { title: "Boxer", style: "Abstract art", price: 13522500, url: "https://bit.ly/__Boxer", artist: "Jean-Michel Basquiat" },
  { title: "The Triumph of Surrealism", style: "Surrealism", price: 7000000, url: "https://bit.ly/_TTOS", artist: "Max Ernst" },
  { title: "The Persistence of Memory", style: "Surrealism", price: 550000000, url: "https://bit.ly/_TPOM", artist: "Salvidor Dali" },
  { title: "Campbells Soup Can", style: "Pop art", price: 11776000, url: "https://bit.ly/_CSC", artist: "Andy Warhol" },
  { title: "Saturn Devouring His Son", style: "Romanticism", price: 100000000, url: "https://bit.ly/__SDHS", artist: "Fransico Goya" }
]

paintings.each do |attributes|
  artist = artist_records.fetch(attributes[:artist])
  matches = Painting.where(title: attributes[:title], artist: artist).order(:id)
  painting = matches.first || Painting.new(title: attributes[:title], artist: artist)
  painting.update!(attributes.except(:artist))
  matches.where.not(id: painting.id).delete_all
end
