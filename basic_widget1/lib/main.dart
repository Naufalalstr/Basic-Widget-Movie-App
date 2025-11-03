import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

// Data model sederhana untuk movie
class Movie {
  final String title;
  final String imagePath;

  Movie({required this.title, required this.imagePath});
}

class MyApp extends StatelessWidget {
  final Color primary = Color(
    0xFF262626,
  ); // Warna hitam keabu-abuan (dominasi Perplexity)
  final Color accent = Color(0xFF21A3FF); // Biru aksen Perplexity
  final Color cardBg = Color(0xFF303643); // Card background warna gelap

  // Data statis
  final List<Movie> nowPlaying = [
    Movie(
      title: 'Deadpool & Wolverine',
      imagePath: 'assets/images/deadpoolFoto.jpeg',
    ),
    Movie(
      title: 'Abadi Nan Jaya',
      imagePath: 'assets/images/abadinanjayaFoto.jpeg',
    ),
    Movie(title: 'Batman', imagePath: 'assets/images/batmanFoto.jpeg'),
  ];

  final List<Movie> trending = [
    Movie(title: 'Bad Boys', imagePath: 'assets/images/badboysFoto.jpeg'),
    Movie(title: 'Spider-Man', imagePath: 'assets/images/spidermanFoto.jpeg'),
    Movie(title: 'Joker', imagePath: 'assets/images/jokerFoto.jpeg'),
    Movie(
      title: '500 Days of Summer',
      imagePath: 'assets/images/dayssummerFoto.jpeg',
    ),
    Movie(title: 'Inception', imagePath: 'assets/images/inceptionFoto.jpeg'),
    Movie(
      title: 'Interstellar',
      imagePath: 'assets/images/interstellarFoto.jpeg',
    ),
  ];
  final List<Movie> popular = [
    Movie(title: 'Barbie', imagePath: 'assets/images/barbieFoto.jpeg'),
    Movie(title: 'Fallout', imagePath: 'assets/images/falloutFoto.jpeg'),
    Movie(title: 'Blue Beetle', imagePath: 'assets/images/bluebeetleFoto.jpeg'),
    Movie(
      title: 'Train To Busan',
      imagePath: 'assets/images/traintobusanFoto.jpeg',
    ),
    Movie(
      title: 'The Walking Dead',
      imagePath: 'assets/images/walkingdeadFoto.jpeg',
    ),
    Movie(title: 'The Nun', imagePath: 'assets/images/thenunFoto.jpeg'),
  ];
  final List<Movie> topRated = [
    Movie(
      title: 'Oppenheimer',
      imagePath: 'assets/images/oppenheimerFoto.jpeg',
    ),
    Movie(
      title: 'Perfect Days',
      imagePath: 'assets/images/perfectdaysFoto.jpeg',
    ),
    Movie(title: 'Tenet', imagePath: 'assets/images/tenetFoto.jpeg'),
    Movie(title: 'Superman', imagePath: 'assets/images/supermanFoto.jpeg'),
    Movie(title: 'Resident Evil', imagePath: 'assets/images/residentFoto.jpeg'),
  ];

  MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Movie App',
      theme: ThemeData(
        scaffoldBackgroundColor: primary,
        primaryColor: primary,
        colorScheme: ColorScheme.fromSwatch().copyWith(secondary: accent),
        appBarTheme: AppBarTheme(backgroundColor: primary),
        textTheme: TextTheme(
          titleLarge: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
          bodyMedium: TextStyle(color: Colors.white),
        ),
      ),
      home: Scaffold(
        appBar: AppBar(title: Text('Movie App')),
        body: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // NOW PLAYING
              sectionTitle('Now Playing'),
              nowPlayingSection(nowPlaying),
              // TRENDING
              sectionTitle('Trending'),
              horizontalMovieList(trending),
              // POPULAR
              sectionTitle('Popular'),
              horizontalMovieList(popular),
              // TOP RATED
              sectionTitle('Top Rated'),
              horizontalMovieList(topRated),
              SizedBox(height: 16),
            ],
          ),
        ),
        bottomNavigationBar: BottomNavigationBar(
          backgroundColor: primary,
          selectedItemColor: accent,
          unselectedItemColor: Colors.grey,
          items: [
            BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
            BottomNavigationBarItem(
              icon: Icon(Icons.favorite),
              label: 'Favorite',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.settings),
              label: 'Setting',
            ),
          ],
        ),
      ),
    );
  }

  // Section Title Widget
  Widget sectionTitle(String title) => Padding(
    padding: EdgeInsets.symmetric(vertical: 12, horizontal: 16),
    child: Text(
      title,
      style: TextStyle(
        color: Colors.white,
        fontSize: 18,
        fontWeight: FontWeight.bold,
      ),
    ),
  );

  // Now Playing section (besar di atas)
  Widget nowPlayingSection(List<Movie> movies) => Container(
    height: 220,
    margin: EdgeInsets.symmetric(vertical: 8),
    child: ListView.builder(
      scrollDirection: Axis.horizontal,
      itemCount: movies.length,
      itemBuilder: (context, index) => Container(
        width: 320,
        margin: EdgeInsets.symmetric(horizontal: 16),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          image: DecorationImage(
            image: AssetImage(movies[index].imagePath),
            fit: BoxFit.cover,
          ),
        ),
        alignment: Alignment.bottomLeft,
        padding: EdgeInsets.all(12),
        child: Text(
          movies[index].title,
          style: TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.bold,
            backgroundColor: Colors.black54,
          ),
        ),
      ),
    ),
  );

  // Horizontal list kategori
  Widget horizontalMovieList(List<Movie> movies) => Container(
    height: 140,
    padding: EdgeInsets.only(left: 8),
    child: ListView.builder(
      scrollDirection: Axis.horizontal,
      itemCount: movies.length,
      itemBuilder: (context, index) => Container(
        width: 100,
        margin: EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: Color(0xFF303643),
          borderRadius: BorderRadius.circular(12),
          image: DecorationImage(
            image: AssetImage(movies[index].imagePath),
            fit: BoxFit.cover,
          ),
        ),
        alignment: Alignment.bottomLeft,
        child: Container(
          padding: EdgeInsets.all(4),
          color: Colors.black45,
          child: Text(
            movies[index].title,
            style: TextStyle(color: Colors.white, fontSize: 14),
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ),
    ),
  );
}
