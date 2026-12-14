import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/physics.dart';

final ValueNotifier<int> mainTabNotifier = ValueNotifier<int>(0);

class GameReview {
  final String username;
  final int rating;
  final String comment;

  const GameReview({
    required this.username,
    required this.rating,
    required this.comment,
  });
}

class GameInfo {
  final String title;
  final String posterTitle;
  final String year;
  final String company;
  final String description;
  final Gradient posterGradient;
  final List<Color> bannerColors;
  final List<GameReview> reviews;

  const GameInfo({
    required this.title,
    required this.posterTitle,
    required this.year,
    required this.company,
    required this.description,
    required this.posterGradient,
    required this.bannerColors,
    required this.reviews,
  });

  double get averageRating {
    if (reviews.isEmpty) return 0.0;
    final total = reviews.fold<int>(0, (sum, review) => sum + review.rating);
    return total / reviews.length;
  }
}

const GameInfo fortniteGame = GameInfo(
  title: 'Fortnite',
  posterTitle: 'FORTNITE',
  year: '2017',
  company: 'Epic Games',
  description:
      'Fortnite is the completely free multiplayer game where you and your friends collaborate to create your dream Fortnite world or battle to be the last one standing. Play both Battle Royale and Fortnite Creative for FREE. Download now and jump into the action.',
  posterGradient: LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [Color(0xFF3A7BD5), Color(0xFF00D2FF)],
  ),
  bannerColors: [
    Color(0xFF2B5876),
    Color(0xFF4E4376),
    Color(0xFF2C0016),
  ],
  reviews: [
    GameReview(
      username: 'user1',
      rating: 5,
      comment:
          'I love this game so much! Best multiplayer game to play with friends.',
    ),
    GameReview(
      username: 'user2',
      rating: 4,
      comment:
          'Good game! I would play this game for hours with my squad.',
    ),
    GameReview(
      username: 'user3',
      rating: 5,
      comment:
          'Really fun game with friends. New updates keep it fresh and exciting!',
    ),
    GameReview(
      username: 'user4',
      rating: 4,
      comment:
          'Great graphics and fast paced action. Definitely worth playing.',
    ),
    GameReview(
      username: 'user5',
      rating: 5,
      comment:
          'Zero Build mode brought me back to the game, having a blast every night.',
    ),
    GameReview(
      username: 'user6',
      rating: 4,
      comment:
          'Classic battle royale experience, always fun with a full party.',
    ),
  ],
);

const GameInfo eldenRingGame = GameInfo(
  title: 'Elden Ring',
  posterTitle: 'ELDEN RING',
  year: '2022',
  company: 'FromSoftware',
  description:
      'THE CRITICALLY ACCLAIMED FANTASY ACTION RPG. Rise, Tarnished, and be guided by grace to brandish the power of the Elden Ring and become an Elden Lord in the Lands Between.',
  posterGradient: LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [Color(0xFF1F1C18), Color(0xFF9C7A32)],
  ),
  bannerColors: [
    Color(0xFF4A3B1C),
    Color(0xFF261E16),
    Color(0xFF2C0016),
  ],
  reviews: [
    GameReview(
      username: 'user1',
      rating: 5,
      comment:
          'Masterpiece open world design. Stepping out into Limgrave for the first time is unforgettable.',
    ),
    GameReview(
      username: 'user2',
      rating: 5,
      comment:
          'Challenging boss fights and incredible build variety. Easily one of the best RPGs ever made.',
    ),
    GameReview(
      username: 'user3',
      rating: 4,
      comment:
          'Tough at first, especially against Margit, but exploring the Lands Between feels so rewarding.',
    ),
    GameReview(
      username: 'user4',
      rating: 5,
      comment:
          'Art direction, lore, and soundtrack are on another level. Hundreds of hours well spent.',
    ),
    GameReview(
      username: 'user5',
      rating: 5,
      comment:
          'Every corner of the map hides a dungeon, weapon, or secret boss. Pure exploration joy.',
    ),
    GameReview(
      username: 'user6',
      rating: 4,
      comment:
          'Finally beat Malenia after dozens of tries—best feeling in gaming!',
    ),
  ],
);

const GameInfo sekiroGame = GameInfo(
  title: 'Sekiro: Shadows Die Twice',
  posterTitle: 'SEKIRO',
  year: '2019',
  company: 'FromSoftware',
  description:
      'Game of the Year - The Game Awards 2019 Best Action Game of 2019 - IGN Carve your own clever path to vengeance in the award winning adventure from developer FromSoftware, creators of Bloodborne and the Dark Souls series. Take Revenge. Restore Your Honor. Kill Ingeniously.',
  posterGradient: LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [Color(0xFF1C1010), Color(0xFFA8201A)],
  ),
  bannerColors: [
    Color(0xFF6B1818),
    Color(0xFF331115),
    Color(0xFF2C0016),
  ],
  reviews: [
    GameReview(
      username: 'user1',
      rating: 5,
      comment:
          'The deflect combat system is pure perfection. Once it clicks, no other action game compares.',
    ),
    GameReview(
      username: 'user2',
      rating: 5,
      comment:
          'Hesitation is defeat! Best final boss fight in gaming history.',
    ),
    GameReview(
      username: 'user3',
      rating: 4,
      comment:
          'Brutal difficulty at the beginning, but mastering every sword clash feels incredible.',
    ),
    GameReview(
      username: 'user4',
      rating: 5,
      comment:
          'Grappling hook movement and Ashina atmosphere are unforgettable.',
    ),
    GameReview(
      username: 'user5',
      rating: 5,
      comment:
          'Pure skill-based combat with zero grinding shortcuts. A true 10/10 masterpiece.',
    ),
    GameReview(
      username: 'user6',
      rating: 4,
      comment:
          'Genichiro taught me how to actually play the game. Worth every single try.',
    ),
  ],
);

const GameInfo itTakesTwoGame = GameInfo(
  title: 'It Takes Two',
  posterTitle: 'IT TAKES TWO',
  year: '2021',
  company: 'Hazelight Studios',
  description:
      'Embark on the craziest journey of your life in It Takes Two. Invite a friend to join for free with Friend’s Pass and work together across a huge variety of gleefully disruptive gameplay challenges. Winner of GAME OF THE YEAR at the Game Awards 2021.',
  posterGradient: LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [Color(0xFF1E5F74), Color(0xFFE07A5F)],
  ),
  bannerColors: [
    Color(0xFF275D73),
    Color(0xFF6E3548),
    Color(0xFF2C0016),
  ],
  reviews: [
    GameReview(
      username: 'user1',
      rating: 5,
      comment:
          'Hands down the best co-op game ever created. Every chapter introduces brand new mechanics!',
    ),
    GameReview(
      username: 'user2',
      rating: 5,
      comment:
          'Played the entire game with my best friend using Friend’s Pass. Non-stop fun from start to finish.',
    ),
    GameReview(
      username: 'user3',
      rating: 4,
      comment:
          'Creative level design, great humor, and awesome teamwork puzzles.',
    ),
    GameReview(
      username: 'user4',
      rating: 5,
      comment:
          'Never gets repetitive for a single minute. Truly deserved Game of the Year.',
    ),
    GameReview(
      username: 'user5',
      rating: 5,
      comment:
          'Such a charming and inventive adventure. Wish I could wipe my memory and play it again.',
    ),
    GameReview(
      username: 'user6',
      rating: 4,
      comment:
          'Great couch co-op experience with plenty of hilarious mini-games along the way.',
    ),
  ],
);

const GameInfo lolGame = GameInfo(
  title: 'League of Legends',
  posterTitle: 'LEAGUE OF LEGENDS',
  year: '2009',
  company: 'Riot Games',
  description:
      'Become a legend. Find your champion, master their abilities, and outplay your opponents in an epic 5v5 battle to destroy the enemy base.',
  posterGradient: LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [Color(0xFF091428), Color(0xFF0A6E7D)],
  ),
  bannerColors: [
    Color(0xFF0A323C),
    Color(0xFF1E2336),
    Color(0xFF2C0016),
  ],
  reviews: [
    GameReview(
      username: 'user1',
      rating: 4,
      comment:
          'Endless replayability with over 160 champions. Nothing beats a clean 5v5 teamfight win.',
    ),
    GameReview(
      username: 'user2',
      rating: 5,
      comment:
          'Playing ranked with a full squad of friends is peak competitive gaming.',
    ),
    GameReview(
      username: 'user3',
      rating: 4,
      comment:
          'High skill ceiling and constant patches keep the meta interesting every season.',
    ),
    GameReview(
      username: 'user4',
      rating: 3,
      comment:
          'Steep learning curve for newcomers, but super rewarding once you master your main.',
    ),
    GameReview(
      username: 'user5',
      rating: 5,
      comment:
          'ARAM nights with friends never get old. Incredible music and worldbuilding too.',
    ),
    GameReview(
      username: 'user6',
      rating: 4,
      comment:
          'Been playing for years and still coming back every week for one more match.',
    ),
  ],
);

void main() {
  runApp(const PlayedApp());
}

class PlayedApp extends StatelessWidget {
  const PlayedApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Played',
      theme: ThemeData(
        scaffoldBackgroundColor: const Color(
          0xFF2C0016,
        ), // Koyu bordo background
      ),
      home: const WelcomeScreen(),
    );
  }
}

// 1. EKRAN: WELCOME (Delay + 800ms Spring Smart Animate)
class WelcomeScreen extends StatefulWidget {
  const WelcomeScreen({super.key});

  @override
  State<WelcomeScreen> createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends State<WelcomeScreen> {
  @override
  void initState() {
    super.initState();
    Timer(const Duration(milliseconds: 1200), () {
      if (mounted) {
        Navigator.pushReplacement(
          context,
          PageRouteBuilder(
            transitionDuration: const Duration(milliseconds: 800),
            pageBuilder: (context, animation, secondaryAnimation) =>
                const LoginScreen(),
            transitionsBuilder:
                (context, animation, secondaryAnimation, child) {
                  const spring = SpringDescription(
                    mass: 1.0,
                    stiffness: 100.0,
                    damping: 15.0,
                  );
                  final simulation = SpringSimulation(spring, 0.0, 1.0, 0.0);

                  return AnimatedBuilder(
                    animation: animation,
                    builder: (context, _) {
                      final double t = animation.value * 0.8;
                      final double springValue = simulation.x(t);

                      return FadeTransition(
                        opacity: CurvedAnimation(
                          parent: animation,
                          curve: const Interval(
                            0.0,
                            0.6,
                            curve: Curves.easeOut,
                          ),
                        ),
                        child: Transform.translate(
                          offset: Offset(0, (1 - springValue) * 40),
                          child: child,
                        ),
                      );
                    },
                  );
                },
          ),
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(
        child: Hero(
          tag: 'played_logo',
          child: Material(
            color: Colors.transparent,
            child: Text(
              'played',
              style: TextStyle(
                color: Color(0xFFE4CBBF),
                fontSize: 42,
                fontWeight: FontWeight.bold,
                letterSpacing: 1.5,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// 2. EKRAN: LOGIN (450x917 - No scrolling)
class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 450),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 48.0),
              child: Column(
                children: [
                  const Spacer(flex: 2),
                  const Hero(
                    tag: 'played_logo',
                    child: Material(
                      color: Colors.transparent,
                      child: Text(
                        'played',
                        style: TextStyle(
                          color: Color(0xFFE4CBBF),
                          fontSize: 40,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 1.2,
                        ),
                      ),
                    ),
                  ),
                  const Spacer(flex: 2),
                  _buildInputBox('Username / Email'),
                  const SizedBox(height: 18),
                  _buildInputBox('Password', isPassword: true),
                  const SizedBox(height: 14),
                  GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const SignUpScreen(),
                        ),
                      );
                    },
                    child: const Text.rich(
                      TextSpan(
                        text: "Don't have an account? ",
                        style: TextStyle(
                          color: Color(0xFF938282),
                          fontSize: 12,
                        ),
                        children: [
                          TextSpan(
                            text: 'Sign up',
                            style: TextStyle(
                              color: Color(0xFFE4CBBF),
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 36),
                  _buildSubmitButton('Submit', () {
                    Navigator.pushAndRemoveUntil(
                      context,
                      MaterialPageRoute(
                        settings: const RouteSettings(name: '/main'),
                        builder: (context) => const MainNavigationScreen(),
                      ),
                      (route) => false,
                    );
                  }),
                  const Spacer(flex: 3),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// 3. EKRAN: SIGN UP (412x917 - No scrolling)
class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  bool _agreed = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 412),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 42.0),
              child: Column(
                children: [
                  const Spacer(flex: 2),
                  const Text(
                    'played',
                    style: TextStyle(
                      color: Color(0xFFE4CBBF),
                      fontSize: 36,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1.2,
                    ),
                  ),
                  const Spacer(flex: 2),
                  _buildInputBox('Username'),
                  const SizedBox(height: 15),
                  _buildInputBox('Email'),
                  const SizedBox(height: 15),
                  _buildInputBox('Password', isPassword: true),
                  const SizedBox(height: 15),
                  _buildInputBox('Confirm Password', isPassword: true),
                  const SizedBox(height: 12),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      SizedBox(
                        width: 24,
                        height: 24,
                        child: Checkbox(
                          value: _agreed,
                          activeColor: const Color(0xFF4F4E80),
                          side: const BorderSide(
                            color: Color(0xFF938282),
                            width: 1.5,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(4),
                          ),
                          onChanged: (val) =>
                              setState(() => _agreed = val ?? false),
                        ),
                      ),
                      const SizedBox(width: 8),
                      const Expanded(
                        child: Text.rich(
                          TextSpan(
                            text: 'I agree to the ',
                            style: TextStyle(
                              color: Color(0xFF938282),
                              fontSize: 10.5,
                            ),
                            children: [
                              TextSpan(
                                text: 'Terms of Services',
                                style: TextStyle(
                                  color: Color(0xFFE4CBBF),
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              TextSpan(text: ' and '),
                              TextSpan(
                                text: 'Privacy Policy',
                                style: TextStyle(
                                  color: Color(0xFFE4CBBF),
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 30),
                  _buildSubmitButton('Submit', () {
                    Navigator.pushAndRemoveUntil(
                      context,
                      MaterialPageRoute(
                        settings: const RouteSettings(name: '/main'),
                        builder: (context) => const MainNavigationScreen(),
                      ),
                      (route) => false,
                    );
                  }),
                  const Spacer(flex: 3),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// 4. EKRAN: FEED / HOME (412x917 - Trending ve Reviews from friends: Overflow Horizontal)
class FeedHomeScreen extends StatelessWidget {
  const FeedHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 412),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 20),
              const Center(
                child: Text(
                  'played',
                  style: TextStyle(
                    color: Color(0xFFE4CBBF),
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 1.2,
                  ),
                ),
              ),
              const Spacer(flex: 1),
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 24.0),
                child: Text(
                  'Trending',
                  style: TextStyle(
                    color: Color(0xFF938282),
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              const SizedBox(height: 12),
              SizedBox(
                height: 165,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  physics: const BouncingScrollPhysics(),
                  padding: const EdgeInsets.symmetric(horizontal: 24.0),
                  children: [
                    _buildGamePosterCard(
                      context: context,
                      game: fortniteGame,
                      fontSize: 14,
                    ),
                    const SizedBox(width: 12),
                    _buildGamePosterCard(
                      context: context,
                      game: eldenRingGame,
                      fontSize: 12.5,
                    ),
                    const SizedBox(width: 12),
                    _buildGamePosterCard(
                      context: context,
                      game: sekiroGame,
                      fontSize: 13.5,
                    ),
                    const SizedBox(width: 12),
                    _buildGamePosterCard(
                      context: context,
                      game: itTakesTwoGame,
                      fontSize: 11.5,
                    ),
                    const SizedBox(width: 12),
                    _buildGamePosterCard(
                      context: context,
                      game: lolGame,
                      fontSize: 9.5,
                    ),
                  ],
                ),
              ),
              const Spacer(flex: 1),
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 24.0),
                child: Text(
                  'Reviews from friends',
                  style: TextStyle(
                    color: Color(0xFF938282),
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              const SizedBox(height: 12),
              SizedBox(
                height: 165,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  physics: const BouncingScrollPhysics(),
                  padding: const EdgeInsets.symmetric(horizontal: 24.0),
                  children: [
                    _buildPlaceholderCard(),
                    const SizedBox(width: 12),
                    _buildPlaceholderCard(),
                    const SizedBox(width: 12),
                    _buildPlaceholderCard(),
                    const SizedBox(width: 12),
                    _buildPlaceholderCard(),
                    const SizedBox(width: 12),
                    _buildPlaceholderCard(),
                  ],
                ),
              ),
              const Spacer(flex: 2),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPlaceholderCard() {
    return Container(
      width: 112,
      height: 165,
      decoration: BoxDecoration(
        color: const Color(0xFFD9D9D9),
        borderRadius: BorderRadius.circular(4),
      ),
    );
  }
}

// 5. EKRAN: SEARCH (412x917 - No scrolling)
class SearchScreen extends StatelessWidget {
  const SearchScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 412),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 24),
                Container(
                  height: 44,
                  decoration: BoxDecoration(
                    color: const Color(0xFF4F4E80),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: const TextField(
                    style: TextStyle(color: Color(0xFFE4CBBF), fontSize: 14),
                    decoration: InputDecoration(
                      prefixIcon: Icon(
                        Icons.search,
                        color: Color(0xFF938282),
                        size: 20,
                      ),
                      hintText: 'Search',
                      hintStyle: TextStyle(
                        color: Color(0xFF938282),
                        fontSize: 14,
                      ),
                      border: InputBorder.none,
                      contentPadding: EdgeInsets.symmetric(vertical: 11),
                    ),
                  ),
                ),
                const SizedBox(height: 24),
                const Text(
                  'Recently searched',
                  style: TextStyle(
                    color: Color(0xFF938282),
                    fontSize: 13,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const Spacer(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// 6. EKRAN: GAME DETAIL (412x917 - Sabit üst kısım + Kendi içinde kayan yorumlar container'ı)
class GameDetailScreen extends StatelessWidget {
  final GameInfo game;

  const GameDetailScreen({super.key, this.game = fortniteGame});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF2C0016),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 412),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Stack(
                clipBehavior: Clip.none,
                children: [
                  Container(
                    height: 200,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: game.bannerColors,
                      ),
                    ),
                    child: SafeArea(
                      child: Align(
                        alignment: Alignment.topLeft,
                        child: Padding(
                          padding: const EdgeInsets.only(left: 8.0, top: 4.0),
                          child: IconButton(
                            icon: const Icon(
                              Icons.arrow_back_ios_new,
                              color: Color(0xFFE4CBBF),
                              size: 20,
                            ),
                            onPressed: () => Navigator.pop(context),
                          ),
                        ),
                      ),
                    ),
                  ),
                  Positioned(
                    left: 24,
                    right: 24,
                    bottom: -24,
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Wrap(
                                crossAxisAlignment: WrapCrossAlignment.center,
                                spacing: 8,
                                runSpacing: 2,
                                children: [
                                  Text(
                                    game.title,
                                    style: const TextStyle(
                                      color: Color(0xFFE4CBBF),
                                      fontSize: 24,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      const Icon(
                                        Icons.star,
                                        color: Color(0xFFFFD54F),
                                        size: 16,
                                      ),
                                      const SizedBox(width: 3),
                                      Text(
                                        game.averageRating.toStringAsFixed(1),
                                        style: const TextStyle(
                                          color: Color(0xFFE4CBBF),
                                          fontSize: 13.5,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                              const SizedBox(height: 4),
                              Text(
                                '${game.year} · ${game.company}',
                                style: const TextStyle(
                                  color: Color(0xFF938282),
                                  fontSize: 12,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 12),
                        Container(
                          width: 82,
                          height: 118,
                          decoration: BoxDecoration(
                            gradient: game.posterGradient,
                            borderRadius: BorderRadius.circular(6),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withValues(alpha: 0.55),
                                blurRadius: 8,
                                offset: const Offset(0, 4),
                              ),
                            ],
                          ),
                          child: Align(
                            alignment: Alignment.bottomCenter,
                            child: Container(
                              width: double.infinity,
                              padding: const EdgeInsets.symmetric(
                                vertical: 4,
                                horizontal: 2,
                              ),
                              color: Colors.black.withValues(alpha: 0.5),
                              child: Text(
                                game.posterTitle,
                                textAlign: TextAlign.center,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                  color: Color(0xFFFFD54F),
                                  fontWeight: FontWeight.w900,
                                  fontSize: 9,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 36),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Game Details',
                        style: TextStyle(
                          color: Color(0xFFE4CBBF),
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        game.description,
                        style: const TextStyle(
                          color: Color(0xFF938282),
                          fontSize: 12,
                          height: 1.45,
                        ),
                      ),
                      const SizedBox(height: 16),
                      Center(
                        child: SizedBox(
                          height: 36,
                          child: ElevatedButton(
                            onPressed: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => LogScreen(game: game),
                                ),
                              );
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFF4F4E80),
                              foregroundColor: const Color(0xFFE4CBBF),
                              padding: const EdgeInsets.symmetric(
                                horizontal: 32,
                              ),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10),
                              ),
                              elevation: 0,
                            ),
                            child: const Text(
                              'Rate or log',
                              style: TextStyle(fontSize: 12.5),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 20),
                      const Text(
                        'User Reviews',
                        style: TextStyle(
                          color: Color(0xFFE4CBBF),
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Expanded(
                        child: Container(
                          margin: const EdgeInsets.only(bottom: 14),
                          decoration: BoxDecoration(
                            color: const Color(0xFF4F4E80).withValues(alpha: 0.18),
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(
                              color: const Color(0xFF4F4E80).withValues(alpha: 0.45),
                              width: 0.8,
                            ),
                          ),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(12),
                            child: ListView(
                              physics: const BouncingScrollPhysics(),
                              padding: const EdgeInsets.fromLTRB(
                                14,
                                14,
                                14,
                                2,
                              ),
                              children: game.reviews
                                  .map(
                                    (review) => _buildReviewItem(
                                      username: review.username,
                                      rating: review.rating,
                                      comment: review.comment,
                                    ),
                                  )
                                  .toList(),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: _buildSubScreenBottomNav(context, 0),
    );
  }

  Widget _buildReviewItem({
    required String username,
    required int rating,
    required String comment,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 34,
            height: 34,
            decoration: const BoxDecoration(
              color: Color(0xFFD9D9D9),
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Flexible(
                      child: Text(
                        username,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: Color(0xFFE4CBBF),
                          fontSize: 12.5,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: List.generate(
                        5,
                        (index) => Icon(
                          index < rating ? Icons.star : Icons.star_border,
                          color: const Color(0xFFE4CBBF),
                          size: 13,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  comment,
                  style: const TextStyle(
                    color: Color(0xFF938282),
                    fontSize: 11.5,
                    height: 1.35,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// 7. EKRAN: LOG SCREEN (412x917 - No scrolling, Played / Like / Wishlist)
class LogScreen extends StatefulWidget {
  final GameInfo game;

  const LogScreen({super.key, this.game = fortniteGame});

  @override
  State<LogScreen> createState() => _LogScreenState();
}

class _LogScreenState extends State<LogScreen> {
  bool _isPlayed = false;
  bool _isLiked = false;
  bool _isWishlist = false;
  double _selectedRating = 0.0;

  @override
  Widget build(BuildContext context) {
    final game = widget.game;

    return Scaffold(
      backgroundColor: const Color(0xFF2C0016),
      resizeToAvoidBottomInset: false,
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 412),
          child: Column(
            children: [
              Stack(
                clipBehavior: Clip.none,
                children: [
                  Container(
                    height: 200,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: game.bannerColors,
                      ),
                    ),
                    child: SafeArea(
                      child: Align(
                        alignment: Alignment.topLeft,
                        child: Padding(
                          padding: const EdgeInsets.only(left: 8.0, top: 4.0),
                          child: IconButton(
                            icon: const Icon(
                              Icons.arrow_back_ios_new,
                              color: Color(0xFFE4CBBF),
                              size: 20,
                            ),
                            onPressed: () => Navigator.pop(context),
                          ),
                        ),
                      ),
                    ),
                  ),
                  Positioned(
                    left: 24,
                    right: 24,
                    bottom: -24,
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                game.title,
                                style: const TextStyle(
                                  color: Color(0xFFE4CBBF),
                                  fontSize: 24,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                '${game.year} · ${game.company}',
                                style: const TextStyle(
                                  color: Color(0xFF938282),
                                  fontSize: 12,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 12),
                        Container(
                          width: 82,
                          height: 118,
                          decoration: BoxDecoration(
                            gradient: game.posterGradient,
                            borderRadius: BorderRadius.circular(6),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withValues(alpha: 0.55),
                                blurRadius: 8,
                                offset: const Offset(0, 4),
                              ),
                            ],
                          ),
                          child: Align(
                            alignment: Alignment.bottomCenter,
                            child: Container(
                              width: double.infinity,
                              padding: const EdgeInsets.symmetric(
                                vertical: 4,
                                horizontal: 2,
                              ),
                              color: Colors.black.withValues(alpha: 0.5),
                              child: Text(
                                game.posterTitle,
                                textAlign: TextAlign.center,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                  color: Color(0xFFFFD54F),
                                  fontWeight: FontWeight.w900,
                                  fontSize: 9,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const Spacer(flex: 2),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 48.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    _buildActionIcon(
                      icon: _isPlayed
                          ? Icons.sports_esports
                          : Icons.sports_esports_outlined,
                      label: 'Played',
                      isActive: _isPlayed,
                      activeColor: const Color(0xFF4CAF50),
                      onTap: () => setState(() => _isPlayed = !_isPlayed),
                    ),
                    _buildActionIcon(
                      icon: _isLiked ? Icons.favorite : Icons.favorite_border,
                      label: 'Like',
                      isActive: _isLiked,
                      activeColor: const Color(0xFFFF6B35),
                      onTap: () => setState(() => _isLiked = !_isLiked),
                    ),
                    _buildActionIcon(
                      icon: _isWishlist
                          ? Icons.check_circle
                          : Icons.add_circle_outline,
                      label: 'Wishlist',
                      isActive: _isWishlist,
                      activeColor: const Color(0xFF64B5F6),
                      onTap: () => setState(() => _isWishlist = !_isWishlist),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 18),
              const Divider(
                color: Color(0xFF4F4E80),
                thickness: 0.6,
                indent: 24,
                endIndent: 24,
              ),
              const SizedBox(height: 14),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(5, (index) {
                  const double starSize = 32.0;
                  final double fullValue = index + 1.0;
                  final double halfValue = index + 0.5;

                  IconData starIcon;
                  Color starColor;
                  if (_selectedRating >= fullValue) {
                    starIcon = Icons.star;
                    starColor = const Color(0xFFFFD54F);
                  } else if (_selectedRating >= halfValue) {
                    starIcon = Icons.star_half;
                    starColor = const Color(0xFFFFD54F);
                  } else {
                    starIcon = Icons.star_border;
                    starColor = const Color(0xFFE4CBBF);
                  }

                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 4.0),
                    child: GestureDetector(
                      onTapUp: (details) {
                        final bool isLeftHalf =
                            details.localPosition.dx <= starSize / 2;
                        final double targetRating =
                            isLeftHalf ? halfValue : fullValue;
                        setState(() {
                          _selectedRating = (_selectedRating == targetRating)
                              ? 0.0
                              : targetRating;
                        });
                      },
                      child: Icon(
                        starIcon,
                        color: starColor,
                        size: starSize,
                      ),
                    ),
                  );
                }),
              ),
              const SizedBox(height: 6),
              Text(
                _selectedRating == 0.0 ? 'Rate' : '$_selectedRating / 5',
                style: const TextStyle(color: Color(0xFF938282), fontSize: 11),
              ),
              const SizedBox(height: 14),
              const Divider(
                color: Color(0xFF4F4E80),
                thickness: 0.6,
                indent: 24,
                endIndent: 24,
              ),
              const SizedBox(height: 12),
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 24.0),
                child: TextField(
                  maxLines: 4,
                  style: TextStyle(color: Color(0xFFE4CBBF), fontSize: 13),
                  decoration: InputDecoration(
                    hintText: 'Add review...',
                    hintStyle: TextStyle(
                      color: Color(0xFF938282),
                      fontSize: 12.5,
                    ),
                    border: InputBorder.none,
                  ),
                ),
              ),
              const Spacer(flex: 1),
              _buildSubmitButton('Submit', () {
                Navigator.pop(context);
              }),
              const Spacer(flex: 2),
            ],
          ),
        ),
      ),
      bottomNavigationBar: _buildSubScreenBottomNav(context, 0),
    );
  }

  Widget _buildActionIcon({
    required IconData icon,
    required String label,
    required bool isActive,
    required Color activeColor,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Icon(
            icon,
            size: 32,
            color: isActive ? activeColor : const Color(0xFFE4CBBF),
          ),
          const SizedBox(height: 6),
          Text(
            label,
            style: TextStyle(
              color: isActive ? activeColor : const Color(0xFF938282),
              fontSize: 11,
            ),
          ),
        ],
      ),
    );
  }
}

// 8. EKRAN: PROFILE (412x1319 - Vertical Scrolling, Favorite games & Played recently: Horizontal)
class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 412),
          child: SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 36),
                Center(
                  child: Column(
                    children: [
                      Container(
                        width: 112,
                        height: 112,
                        decoration: const BoxDecoration(
                          color: Color(0xFFD9D9D9),
                          shape: BoxShape.circle,
                        ),
                      ),
                      const SizedBox(height: 16),
                      const Text(
                        'username',
                        style: TextStyle(
                          color: Color(0xFFE4CBBF),
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 6),
                      const Text(
                        'Add a short bio about your gaming journey...',
                        style: TextStyle(
                          color: Color(0xFF938282),
                          fontSize: 11.5,
                        ),
                      ),
                      const SizedBox(height: 18),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          _buildStatChip('120 games'),
                          const SizedBox(width: 24),
                          _buildStatChip('56 reviews'),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 36),
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 24.0),
                  child: Text(
                    'Favorite games',
                    style: TextStyle(
                      color: Color(0xFF938282),
                      fontSize: 13,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                SizedBox(
                  height: 165,
                  child: ListView(
                    scrollDirection: Axis.horizontal,
                    physics: const BouncingScrollPhysics(),
                    padding: const EdgeInsets.symmetric(horizontal: 24.0),
                    children: [
                      _buildGamePosterCard(
                        context: context,
                        game: fortniteGame,
                        fontSize: 14,
                      ),
                      const SizedBox(width: 12),
                      _buildGamePosterCard(
                        context: context,
                        game: sekiroGame,
                        fontSize: 13.5,
                      ),
                      const SizedBox(width: 12),
                      _buildGamePosterCard(
                        context: context,
                        game: lolGame,
                        fontSize: 9.5,
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 32),
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 24.0),
                  child: Text(
                    'Played recently',
                    style: TextStyle(
                      color: Color(0xFF938282),
                      fontSize: 13,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                SizedBox(
                  height: 165,
                  child: ListView(
                    scrollDirection: Axis.horizontal,
                    physics: const BouncingScrollPhysics(),
                    padding: const EdgeInsets.symmetric(horizontal: 24.0),
                    children: [
                      _buildGamePosterCard(
                        context: context,
                        game: sekiroGame,
                        fontSize: 13.5,
                      ),
                      const SizedBox(width: 12),
                      _buildGamePosterCard(
                        context: context,
                        game: lolGame,
                        fontSize: 9.5,
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 44),
                const Divider(
                  color: Color(0xFF938282),
                  thickness: 0.5,
                  height: 1,
                ),
                _buildMenuRow('My Games', () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const MyGamesScreen(),
                    ),
                  );
                }),
                const Divider(
                  color: Color(0xFF938282),
                  thickness: 0.5,
                  height: 1,
                ),
                _buildMenuRow('Followers', () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const FollowersScreen(),
                    ),
                  );
                }),
                const Divider(
                  color: Color(0xFF938282),
                  thickness: 0.5,
                  height: 1,
                ),
                _buildMenuRow('Following', () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const FollowingScreen(),
                    ),
                  );
                }),
                const Divider(
                  color: Color(0xFF938282),
                  thickness: 0.5,
                  height: 1,
                ),
                _buildMenuRow('Reviews', () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const ReviewsScreen(),
                    ),
                  );
                }),
                const Divider(
                  color: Color(0xFF938282),
                  thickness: 0.5,
                  height: 1,
                ),
                const SizedBox(height: 48),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildStatChip(String label) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
      decoration: BoxDecoration(
        color: const Color(0xFF4F4E80),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Text(
        label,
        style: const TextStyle(
          color: Color(0xFF938282),
          fontSize: 11.5,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }

  Widget _buildMenuRow(String title, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 15.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              title,
              style: const TextStyle(color: Color(0xFF938282), fontSize: 13.5),
            ),
            const Icon(Icons.chevron_right, color: Color(0xFF938282), size: 20),
          ],
        ),
      ),
    );
  }
}

// 9. EKRAN: MY GAMES (412x917 - No scrolling, Played / Wishlist / Likes: Overflow Horizontal)
class MyGamesScreen extends StatelessWidget {
  const MyGamesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF2C0016),
      resizeToAvoidBottomInset: false,
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 412),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 16),
                Stack(
                  alignment: Alignment.center,
                  children: [
                    Align(
                      alignment: Alignment.centerLeft,
                      child: Padding(
                        padding: const EdgeInsets.only(left: 12.0),
                        child: IconButton(
                          icon: const Icon(
                            Icons.arrow_back_ios_new,
                            color: Color(0xFFE4CBBF),
                            size: 18,
                          ),
                          onPressed: () => Navigator.pop(context),
                        ),
                      ),
                    ),
                    const Text(
                      'My Games',
                      style: TextStyle(
                        color: Color(0xFFE4CBBF),
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                const Spacer(flex: 1),
                _buildGameCategorySection(
                  context: context,
                  title: 'Played',
                  games: const [fortniteGame, sekiroGame, lolGame],
                ),
                const Spacer(flex: 1),
                _buildGameCategorySection(
                  context: context,
                  title: 'Wishlist',
                  games: const [eldenRingGame, itTakesTwoGame],
                ),
                const Spacer(flex: 1),
                _buildGameCategorySection(
                  context: context,
                  title: 'Likes',
                  games: const [sekiroGame],
                ),
                const Spacer(flex: 1),
              ],
            ),
          ),
        ),
      ),
      bottomNavigationBar: _buildSubScreenBottomNav(context, 2),
    );
  }

  Widget _buildGameCategorySection({
    required BuildContext context,
    required String title,
    required List<GameInfo> games,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0),
          child: Text(
            title,
            style: const TextStyle(
              color: Color(0xFF938282),
              fontSize: 13,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
        const SizedBox(height: 10),
        SizedBox(
          height: 145,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            physics: const BouncingScrollPhysics(),
            padding: const EdgeInsets.symmetric(horizontal: 24.0),
            itemCount: games.length,
            separatorBuilder: (_, _) => const SizedBox(width: 12),
            itemBuilder: (context, index) {
              final game = games[index];
              final double labelFontSize = switch (game.posterTitle) {
                'LEAGUE OF LEGENDS' => 8.5,
                'IT TAKES TWO' => 10.5,
                'ELDEN RING' => 11.5,
                _ => 12.5,
              };
              return _buildGamePosterCard(
                context: context,
                game: game,
                width: 104,
                height: 145,
                fontSize: labelFontSize,
              );
            },
          ),
        ),
      ],
    );
  }
}

// 10. EKRAN: FOLLOWERS (412x917 - No scrolling)
class FollowersScreen extends StatelessWidget {
  const FollowersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final followers = [
      'username1',
      'username2',
      'username3',
      'username4',
      'username5',
    ];

    return Scaffold(
      backgroundColor: const Color(0xFF2C0016),
      resizeToAvoidBottomInset: false,
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 412),
            child: Column(
              children: [
                const SizedBox(height: 24),
                Stack(
                  alignment: Alignment.center,
                  children: [
                    Align(
                      alignment: Alignment.centerLeft,
                      child: Padding(
                        padding: const EdgeInsets.only(left: 12.0),
                        child: IconButton(
                          icon: const Icon(
                            Icons.arrow_back_ios_new,
                            color: Color(0xFFE4CBBF),
                            size: 18,
                          ),
                          onPressed: () => Navigator.pop(context),
                        ),
                      ),
                    ),
                    const Text(
                      'Followers',
                      style: TextStyle(
                        color: Color(0xFFE4CBBF),
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 24),
                const Divider(
                  color: Color(0xFF938282),
                  thickness: 0.5,
                  height: 1,
                ),
                ...followers.map(
                  (user) => Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 32.0,
                          vertical: 14.0,
                        ),
                        child: Row(
                          children: [
                            Container(
                              width: 46,
                              height: 46,
                              decoration: const BoxDecoration(
                                color: Color(0xFFD9D9D9),
                                shape: BoxShape.circle,
                              ),
                            ),
                            const SizedBox(width: 22),
                            Text(
                              user,
                              style: const TextStyle(
                                color: Color(0xFFE4CBBF),
                                fontSize: 13.5,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const Divider(
                        color: Color(0xFF938282),
                        thickness: 0.5,
                        height: 1,
                      ),
                    ],
                  ),
                ),
                const Spacer(),
              ],
            ),
          ),
        ),
      ),
      bottomNavigationBar: _buildSubScreenBottomNav(context, 2),
    );
  }
}

// 11. EKRAN: FOLLOWING (412x917 - No scrolling)
class FollowingScreen extends StatelessWidget {
  const FollowingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final following = [
      'username1',
      'username2',
      'username3',
      'username4',
      'username5',
    ];

    return Scaffold(
      backgroundColor: const Color(0xFF2C0016),
      resizeToAvoidBottomInset: false,
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 412),
            child: Column(
              children: [
                const SizedBox(height: 24),
                Stack(
                  alignment: Alignment.center,
                  children: [
                    Align(
                      alignment: Alignment.centerLeft,
                      child: Padding(
                        padding: const EdgeInsets.only(left: 12.0),
                        child: IconButton(
                          icon: const Icon(
                            Icons.arrow_back_ios_new,
                            color: Color(0xFFE4CBBF),
                            size: 18,
                          ),
                          onPressed: () => Navigator.pop(context),
                        ),
                      ),
                    ),
                    const Text(
                      'Following',
                      style: TextStyle(
                        color: Color(0xFFE4CBBF),
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 24),
                const Divider(
                  color: Color(0xFF938282),
                  thickness: 0.5,
                  height: 1,
                ),
                ...following.map(
                  (user) => Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 32.0,
                          vertical: 14.0,
                        ),
                        child: Row(
                          children: [
                            Container(
                              width: 46,
                              height: 46,
                              decoration: const BoxDecoration(
                                color: Color(0xFFD9D9D9),
                                shape: BoxShape.circle,
                              ),
                            ),
                            const SizedBox(width: 22),
                            Text(
                              user,
                              style: const TextStyle(
                                color: Color(0xFFE4CBBF),
                                fontSize: 13.5,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const Divider(
                        color: Color(0xFF938282),
                        thickness: 0.5,
                        height: 1,
                      ),
                    ],
                  ),
                ),
                const Spacer(),
              ],
            ),
          ),
        ),
      ),
      bottomNavigationBar: _buildSubScreenBottomNav(context, 2),
    );
  }
}

// 12. EKRAN: REVIEWS (412x917 - Fortnite, Sekiro ve League of Legends yorumları)
class ReviewsScreen extends StatelessWidget {
  const ReviewsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF2C0016),
      resizeToAvoidBottomInset: false,
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 412),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 24),
                Stack(
                  alignment: Alignment.center,
                  children: [
                    Align(
                      alignment: Alignment.centerLeft,
                      child: Padding(
                        padding: const EdgeInsets.only(left: 12.0),
                        child: IconButton(
                          icon: const Icon(
                            Icons.arrow_back_ios_new,
                            color: Color(0xFFE4CBBF),
                            size: 18,
                          ),
                          onPressed: () => Navigator.pop(context),
                        ),
                      ),
                    ),
                    const Text(
                      'Reviews',
                      style: TextStyle(
                        color: Color(0xFFE4CBBF),
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 24),
                Expanded(
                  child: ListView(
                    physics: const BouncingScrollPhysics(),
                    padding: const EdgeInsets.fromLTRB(24.0, 4.0, 24.0, 24.0),
                    children: [
                      _buildUserReviewCard(
                        context: context,
                        game: fortniteGame,
                        rating: 5,
                        posterFontSize: 11,
                        comment:
                            'Really fun game with friends. Seasonal events makes it even more fun to play.',
                      ),
                      const SizedBox(height: 24),
                      _buildUserReviewCard(
                        context: context,
                        game: sekiroGame,
                        rating: 5,
                        posterFontSize: 11,
                        comment:
                            'The deflect combat system is pure perfection. Challenging, intense, and every boss victory feels earned.',
                      ),
                      const SizedBox(height: 24),
                      _buildUserReviewCard(
                        context: context,
                        game: lolGame,
                        rating: 4,
                        posterFontSize: 8.5,
                        comment:
                            'Always fun queuing up with friends. Mastering different champions keeps every 5v5 match exciting.',
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
      bottomNavigationBar: _buildSubScreenBottomNav(context, 2),
    );
  }

  Widget _buildUserReviewCard({
    required BuildContext context,
    required GameInfo game,
    required int rating,
    required double posterFontSize,
    required String comment,
  }) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => GameDetailScreen(game: game),
          ),
        );
      },
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Flexible(
                child: Text(
                  game.title,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: Color(0xFFE4CBBF),
                    fontSize: 13.5,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const SizedBox(width: 6),
              Text(
                game.year,
                style: const TextStyle(
                  color: Color(0xFF938282),
                  fontSize: 12,
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Row(
            children: List.generate(
              5,
              (index) => Icon(
                index < rating ? Icons.star : Icons.star_border,
                color: const Color(0xFFE4CBBF),
                size: 14,
              ),
            ),
          ),
          const SizedBox(height: 10),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 96,
                height: 140,
                decoration: BoxDecoration(
                  gradient: game.posterGradient,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Align(
                  alignment: Alignment.bottomCenter,
                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(
                      vertical: 5,
                      horizontal: 3,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.black.withValues(alpha: 0.45),
                      borderRadius: const BorderRadius.vertical(
                        bottom: Radius.circular(10),
                      ),
                    ),
                    child: Text(
                      game.posterTitle,
                      textAlign: TextAlign.center,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        color: const Color(0xFFFFD54F),
                        fontWeight: FontWeight.w900,
                        fontSize: posterFontSize,
                        letterSpacing: 0.6,
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.only(top: 4.0),
                  child: Text(
                    comment,
                    style: const TextStyle(
                      color: Color(0xFFE4CBBF),
                      fontSize: 12,
                      height: 1.45,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

// ALT NAVİGASYON VE SAYFA GEÇİŞLERİ
class MainNavigationScreen extends StatefulWidget {
  const MainNavigationScreen({super.key});

  @override
  State<MainNavigationScreen> createState() => _MainNavigationScreenState();
}

class _MainNavigationScreenState extends State<MainNavigationScreen> {
  @override
  void initState() {
    super.initState();
    mainTabNotifier.value = 0;
  }

  @override
  Widget build(BuildContext context) {
    final pages = [
      const FeedHomeScreen(),
      const SearchScreen(),
      const ProfileScreen(),
    ];

    return ValueListenableBuilder<int>(
      valueListenable: mainTabNotifier,
      builder: (context, selectedIndex, _) {
        return Scaffold(
          resizeToAvoidBottomInset: false,
          body: pages[selectedIndex],
          bottomNavigationBar: BottomNavigationBar(
            backgroundColor: const Color(0xFF2C0016),
            selectedItemColor: const Color(0xFFE4CBBF),
            unselectedItemColor: const Color(0xFF938282),
            showSelectedLabels: false,
            showUnselectedLabels: false,
            elevation: 0,
            currentIndex: selectedIndex,
            onTap: (index) => mainTabNotifier.value = index,
            items: const [
              BottomNavigationBarItem(
                icon: Icon(Icons.home_outlined, size: 28),
                label: '',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.search, size: 28),
                label: '',
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.person_outline, size: 28),
                label: '',
              ),
            ],
          ),
        );
      },
    );
  }
}

Widget _buildSubScreenBottomNav(BuildContext context, int currentIndex) {
  return BottomNavigationBar(
    backgroundColor: const Color(0xFF2C0016),
    selectedItemColor: const Color(0xFFE4CBBF),
    unselectedItemColor: const Color(0xFF938282),
    showSelectedLabels: false,
    showUnselectedLabels: false,
    elevation: 0,
    currentIndex: currentIndex,
    onTap: (index) {
      mainTabNotifier.value = index;
      Navigator.popUntil(
        context,
        (route) => route.settings.name == '/main' || route.isFirst,
      );
    },
    items: const [
      BottomNavigationBarItem(
        icon: Icon(Icons.home_outlined, size: 28),
        label: '',
      ),
      BottomNavigationBarItem(
        icon: Icon(Icons.search, size: 28),
        label: '',
      ),
      BottomNavigationBarItem(
        icon: Icon(Icons.person_outline, size: 28),
        label: '',
      ),
    ],
  );
}

// ORTAK POSTER, KUTU VE BUTON TASARIMLARI
Widget _buildGamePosterCard({
  required BuildContext context,
  required GameInfo game,
  double width = 112,
  double height = 165,
  double fontSize = 14,
}) {
  return GestureDetector(
    onTap: () {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => GameDetailScreen(game: game),
        ),
      );
    },
    child: Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        gradient: game.posterGradient,
        borderRadius: BorderRadius.circular(4),
      ),
      child: Align(
        alignment: Alignment.bottomCenter,
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 4),
          color: Colors.black.withValues(alpha: 0.45),
          child: Text(
            game.posterTitle,
            textAlign: TextAlign.center,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              color: const Color(0xFFFFD54F),
              fontWeight: FontWeight.w900,
              fontSize: fontSize,
              letterSpacing: 0.6,
            ),
          ),
        ),
      ),
    ),
  );
}

Widget _buildInputBox(String hint, {bool isPassword = false}) {
  return Container(
    height: 46,
    decoration: BoxDecoration(
      color: const Color(0xFF4F4E80),
      borderRadius: BorderRadius.circular(10),
    ),
    child: TextField(
      obscureText: isPassword,
      style: const TextStyle(color: Color(0xFFE4CBBF), fontSize: 14),
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: const TextStyle(color: Color(0xFF938282), fontSize: 13),
        border: InputBorder.none,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 12,
        ),
      ),
    ),
  );
}

Widget _buildSubmitButton(String text, VoidCallback onPressed) {
  return SizedBox(
    height: 36,
    child: ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: const Color(0xFF4F4E80),
        foregroundColor: const Color(0xFFE4CBBF),
        padding: const EdgeInsets.symmetric(horizontal: 28),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        elevation: 0,
      ),
      child: Text(text, style: const TextStyle(fontSize: 13)),
    ),
  );
}
