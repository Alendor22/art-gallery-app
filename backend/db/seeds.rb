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
  { title: "The Marriage of Heaven and Hell", style: "Abstract art", price: "$6,000,000", url: "https://bit.ly/__TMBHH", artist: "Keith Harring" },
  { title: "Guernica", style: "Cubism", price: "$200,000,000", url: "https://bit.ly/__Guernica", artist: "Pablo Picaso" },
  { title: "The Starry Night", style: "Post-Impressionism", price: "$115,000,000", url: "https://bit.ly/_TSN", artist: "Vincent Van Gogh" },
  { title: "Boxer", style: "Abstract art", price: "$13,522,500", url: "https://bit.ly/__Boxer", artist: "Jean-Michel Basquiat" },
  { title: "The Triumph of Surrealism", style: "Surrealism", price: "$7,000,000", url: "https://bit.ly/_TTOS", artist: "Max Ernst" },
  { title: "The Persistence of Memory", style: "Surrealism", price: "550,000,000", url: "https://bit.ly/_TPOM", artist: "Salvidor Dali" },
  { title: "Campbells Soup Can", style: "Pop art", price: "$11,776,000", url: "https://bit.ly/_CSC", artist: "Andy Warhol" },
  { title: "Saturn Devouring His Son", style: "Romanticism", price: "100,000,000", url: "https://bit.ly/__SDHS", artist: "Fransico Goya" }
]

paintings.each do |attributes|
  artist = artist_records.fetch(attributes[:artist])
  painting = Painting.find_or_initialize_by(title: attributes[:title], artist: artist)
  painting.update!(attributes.except(:artist))
end
