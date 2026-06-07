import '../models/movie.dart';

/// Static sample data containing a list of movies with their details.
/// In a real app these would come from an API (e.g., TMDB).
final List<Movie> sampleMovies = [
  Movie(
    id: 1,
    title: 'Dune: Part Two',
    posterUrl:
        'https://image.tmdb.org/t/p/w500/1pdfLvkbY9ohJlDjQ7v7Q2RYUVQ.jpg',
    backdropUrl:
        'https://image.tmdb.org/t/p/original/xOMo8BRK7PfcJv9JCnx7s5hj0PX.jpg',
    overview:
        'Follow the mythic journey of Paul Atreides as he unites with Chani and the '
        'Fremen while on a path of revenge against the conspirators who destroyed his '
        'family. Facing a choice between the love of his life and the fate of the '
        'known universe, Paul endeavors to prevent a terrible future only he can '
        'foresee.',
    genres: ['Science Fiction', 'Adventure', 'Drama'],
    rating: 8.5,
    year: 2024,
    durationMinutes: 166,
    trailers: [
      Trailer(
        id: 't1',
        name: 'Official Trailer',
        youtubeKey: 'Way9Dexny3w',
        type: 'Trailer',
      ),
      Trailer(
        id: 't2',
        name: 'Final Trailer',
        youtubeKey: 'U2Qp5pL5Qa0',
        type: 'Trailer',
      ),
      Trailer(
        id: 't3',
        name: 'Teaser Trailer',
        youtubeKey: '_YFHOBqRQHQ',
        type: 'Teaser',
      ),
    ],
  ),
  Movie(
    id: 2,
    title: 'Oppenheimer',
    posterUrl:
        'https://image.tmdb.org/t/p/w500/8Gxv8gSFCU0XGDykEGv7zR1n2ua.jpg',
    backdropUrl:
        'https://image.tmdb.org/t/p/original/rLb2cwF3Pazuxaj0sRXQ037tGI1.jpg',
    overview:
        'The story of J. Robert Oppenheimer\'s role in the development of the atomic '
        'bomb during World War II. Directed by Christopher Nolan, this epic '
        'biographical thriller explores the life and moral dilemmas of the physicist '
        'who led the Manhattan Project.',
    genres: ['Drama', 'History', 'Thriller'],
    rating: 8.9,
    year: 2023,
    durationMinutes: 180,
    trailers: [
      Trailer(
        id: 't4',
        name: 'Official Trailer',
        youtubeKey: 'uYPbbksJxIg',
        type: 'Trailer',
      ),
      Trailer(
        id: 't5',
        name: 'Extended Look',
        youtubeKey: 'bK6ldnjE3Y0',
        type: 'Clip',
      ),
    ],
  ),
  Movie(
    id: 3,
    title: 'Guardians of the Galaxy Vol. 3',
    posterUrl:
        'https://image.tmdb.org/t/p/w500/r2J02Z2OpNTctfOSN1Ydgii51I3.jpg',
    backdropUrl:
        'https://image.tmdb.org/t/p/original/5YZbUmjbMa3ClvSW1Wj3D6XGkVA.jpg',
    overview:
        'Still reeling from the loss of Gamora, Peter Quill must rally his team around '
        'him to defend the universe along with protecting one of their own. A mission '
        'that, if not completed successfully, could quite possibly lead to the end of '
        'the Guardians as we know them.',
    genres: ['Action', 'Science Fiction', 'Comedy'],
    rating: 7.9,
    year: 2023,
    durationMinutes: 150,
    trailers: [
      Trailer(
        id: 't6',
        name: 'Official Trailer',
        youtubeKey: 'u3V5KDHRQvk',
        type: 'Trailer',
      ),
      Trailer(
        id: 't7',
        name: 'Final Trailer',
        youtubeKey: 'J4cKEOy4Oq4',
        type: 'Trailer',
      ),
      Trailer(
        id: 't8',
        name: 'Teaser',
        youtubeKey: 'JeHSMNUkHO4',
        type: 'Teaser',
      ),
    ],
  ),
  Movie(
    id: 4,
    title: 'Spider-Man: Across the Spider-Verse',
    posterUrl:
        'https://image.tmdb.org/t/p/w500/8Vt6mWEReuy4Of61Lnj5Xj704m8.jpg',
    backdropUrl:
        'https://image.tmdb.org/t/p/original/4HodYYKEIsGOdinkGi2Ucz6X9i0.jpg',
    overview:
        'After reuniting with Gwen Stacy, Brooklyn\'s full-time, friendly neighborhood '
        'Spider-Man is catapulted across the Multiverse, where he encounters a team of '
        'Spider-People charged with protecting its very existence. But when the heroes '
        'clash on how to handle a new threat, Miles finds himself pitted against the '
        'other Spiders and must redefine what it means to be a hero.',
    genres: ['Animation', 'Action', 'Adventure'],
    rating: 8.6,
    year: 2023,
    durationMinutes: 140,
    trailers: [
      Trailer(
        id: 't9',
        name: 'Official Trailer',
        youtubeKey: 'cqGjhVJWtEg',
        type: 'Trailer',
      ),
      Trailer(
        id: 't10',
        name: 'Teaser Trailer',
        youtubeKey: 'K01MmQSNxDs',
        type: 'Teaser',
      ),
    ],
  ),
  Movie(
    id: 5,
    title: 'The Batman',
    posterUrl:
        'https://image.tmdb.org/t/p/w500/74xTEgt7R36Fpooo50r9T25onhq.jpg',
    backdropUrl:
        'https://image.tmdb.org/t/p/original/b0PlSFdDwbyK0cf5RxwDpaOJQvQ.jpg',
    overview:
        'In his second year of fighting crime, Batman uncovers corruption in Gotham '
        'City that connects to his own family while facing a sadistic killer known as '
        'the Riddler. The Dark Knight descends into the depths of the city to fight '
        'crime and expose corruption.',
    genres: ['Crime', 'Mystery', 'Action'],
    rating: 7.8,
    year: 2022,
    durationMinutes: 176,
    trailers: [
      Trailer(
        id: 't11',
        name: 'Official Trailer',
        youtubeKey: 'mqqft2x_Aa4',
        type: 'Trailer',
      ),
      Trailer(
        id: 't12',
        name: 'Final Trailer',
        youtubeKey: 'b-EP1MBkwvw',
        type: 'Trailer',
      ),
    ],
  ),
];
