import 'dart:async';
import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/physics.dart';
import 'package:http/http.dart' as http;

final ValueNotifier<int> mainTabNotifier = ValueNotifier<int>(0);

enum AppLanguage { en, tr }

final ValueNotifier<AppLanguage> appLanguageNotifier =
    ValueNotifier<AppLanguage>(AppLanguage.en);

String tr(String en, String trText) {
  return appLanguageNotifier.value == AppLanguage.tr ? trText : en;
}

class AppThemePalette {
  final String id;
  final String nameEn;
  final String nameTr;
  final Color scaffoldBg;
  final Color surface;
  final Color primaryText;
  final Color secondaryText;
  final Color starColor;
  final bool isLight;

  const AppThemePalette({
    required this.id,
    required this.nameEn,
    required this.nameTr,
    required this.scaffoldBg,
    required this.surface,
    required this.primaryText,
    required this.secondaryText,
    required this.starColor,
    required this.isLight,
  });

  String get displayName =>
      appLanguageNotifier.value == AppLanguage.tr ? nameTr : nameEn;
}

const AppThemePalette bordeauxTheme = AppThemePalette(
  id: 'bordeaux',
  nameEn: 'Bordeaux (Default)',
  nameTr: 'Koyu Bordo (Varsayılan)',
  scaffoldBg: Color(0xFF2C0016),
  surface: Color(0xFF4F4E80),
  primaryText: Color(0xFFE4CBBF),
  secondaryText: Color(0xFF938282),
  starColor: Color(0xFFFFD54F),
  isLight: false,
);

// Mevcut renk paletinin birebir RGB negatifi (255 - R, 255 - G, 255 - B)
const AppThemePalette negativeTheme = AppThemePalette(
  id: 'negative',
  nameEn: 'Negative (Inverted)',
  nameTr: 'Negatif (Ters Renkler)',
  scaffoldBg: Color(0xFFD3FFE9),
  surface: Color(0xFFB0B17F),
  primaryText: Color(0xFF1B3440),
  secondaryText: Color(0xFF6C7D7D),
  starColor: Color(0xFF002AB0),
  isLight: true,
);

const AppThemePalette midnightTheme = AppThemePalette(
  id: 'midnight',
  nameEn: 'Midnight Slate',
  nameTr: 'Gece Mavisi',
  scaffoldBg: Color(0xFF0F172A),
  surface: Color(0xFF1E293B),
  primaryText: Color(0xFFF1F5F9),
  secondaryText: Color(0xFF94A3B8),
  starColor: Color(0xFF38BDF8),
  isLight: false,
);

const AppThemePalette emeraldTheme = AppThemePalette(
  id: 'emerald',
  nameEn: 'Forest Emerald',
  nameTr: 'Zümrüt Orman',
  scaffoldBg: Color(0xFF0B1D16),
  surface: Color(0xFF1A3A2E),
  primaryText: Color(0xFFE6F4EA),
  secondaryText: Color(0xFF8FA89B),
  starColor: Color(0xFFFFD54F),
  isLight: false,
);

const List<AppThemePalette> allAppThemes = [
  bordeauxTheme,
  negativeTheme,
  midnightTheme,
  emeraldTheme,
];

final ValueNotifier<AppThemePalette> appThemeNotifier =
    ValueNotifier<AppThemePalette>(bordeauxTheme);

class AppThemeLangBuilder extends StatelessWidget {
  final Widget Function(
    BuildContext context,
    AppThemePalette theme,
    AppLanguage lang,
  ) builder;

  const AppThemeLangBuilder({super.key, required this.builder});

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: Listenable.merge([appThemeNotifier, appLanguageNotifier]),
      builder: (context, _) {
        return builder(
          context,
          appThemeNotifier.value,
          appLanguageNotifier.value,
        );
      },
    );
  }
}

class UserProfileData {
  final String username;
  final String bio;
  final Color avatarColor;
  final IconData? avatarIcon;

  const UserProfileData({
    required this.username,
    required this.bio,
    required this.avatarColor,
    this.avatarIcon,
  });

  UserProfileData copyWith({
    String? username,
    String? bio,
    Color? avatarColor,
    IconData? avatarIcon,
    bool clearIcon = false,
  }) {
    return UserProfileData(
      username: username ?? this.username,
      bio: bio ?? this.bio,
      avatarColor: avatarColor ?? this.avatarColor,
      avatarIcon: clearIcon ? null : (avatarIcon ?? this.avatarIcon),
    );
  }
}

final ValueNotifier<UserProfileData> userProfileNotifier =
    ValueNotifier<UserProfileData>(
  const UserProfileData(
    username: 'demo',
    bio: 'Add a short bio about your gaming journey...',
    avatarColor: Color(0xFFD9D9D9),
  ),
);

class AuthAccount {
  String username;
  final String email;
  String password;
  UserProfileData profile;

  AuthAccount({
    required this.username,
    required this.email,
    required this.password,
    required this.profile,
  });
}

final List<AuthAccount> registeredAccounts = [
  AuthAccount(
    username: 'demo',
    email: 'demo@played.app',
    password: '123456',
    profile: const UserProfileData(
      username: 'demo',
      bio: 'Add a short bio about your gaming journey...',
      avatarColor: Color(0xFFD9D9D9),
    ),
  ),
];

final ValueNotifier<AuthAccount?> currentUserNotifier =
    ValueNotifier<AuthAccount?>(null);

void activateUserSession(AuthAccount account) {
  currentUserNotifier.value = account;
  userProfileNotifier.value = account.profile;
}

class GameReview {
  final String username;
  final double rating;
  final String comment;

  const GameReview({
    required this.username,
    required this.rating,
    required this.comment,
  });
}

class FriendFeedReview {
  final String friendName;
  final Color avatarColor;
  final GameInfo game;
  final double rating;
  final String comment;
  final String timeAgoEn;
  final String timeAgoTr;

  const FriendFeedReview({
    required this.friendName,
    required this.avatarColor,
    required this.game,
    required this.rating,
    required this.comment,
    required this.timeAgoEn,
    required this.timeAgoTr,
  });
}

class UserReviewEntry {
  final GameInfo game;
  final double rating;
  final String comment;
  final bool isPlayed;
  final bool isLiked;
  final bool isWishlist;

  const UserReviewEntry({
    required this.game,
    required this.rating,
    required this.comment,
    this.isPlayed = true,
    this.isLiked = false,
    this.isWishlist = false,
  });
}

class GameInfo {
  final String title;
  final String posterTitle;
  final String year;
  final String company;
  final String publisher;
  final List<String> platforms;
  final List<String> genres;
  final int? metascore;
  final double? metacriticUserScore;
  final String description;
  final IconData? emblemIcon;
  final Gradient posterGradient;
  final List<Color> bannerColors;
  final List<GameReview> reviews;

  const GameInfo({
    required this.title,
    required this.posterTitle,
    required this.year,
    required this.company,
    this.publisher = '',
    this.platforms = const [],
    this.genres = const [],
    this.metascore,
    this.metacriticUserScore,
    required this.description,
    this.emblemIcon,
    required this.posterGradient,
    required this.bannerColors,
    required this.reviews,
  });

  double get averageRating {
    if (metacriticUserScore != null && metacriticUserScore! > 0) {
      return (metacriticUserScore! / 2.0).clamp(0.5, 5.0);
    }
    if (reviews.isEmpty) return 0.0;
    final total =
        reviews.fold<double>(0.0, (sum, review) => sum + review.rating);
    return total / reviews.length;
  }
}

const GameInfo fortniteGame = GameInfo(
  title: 'Fortnite',
  posterTitle: 'FORTNITE',
  year: '2017',
  company: 'Epic Games',
  publisher: 'Epic Games',
  platforms: ['PC', 'PS5', 'Xbox Series X', 'Switch'],
  genres: ['Shooter', 'Battle Royale'],
  metascore: 81,
  metacriticUserScore: 8.2,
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
  ],
);

const GameInfo eldenRingGame = GameInfo(
  title: 'Elden Ring',
  posterTitle: 'ELDEN RING',
  year: '2022',
  company: 'FromSoftware',
  publisher: 'Bandai Namco Entertainment',
  platforms: ['PC', 'PS5', 'PS4', 'Xbox Series X'],
  genres: ['Action RPG', 'Open-World'],
  metascore: 96,
  metacriticUserScore: 8.2,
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
          'Finally beat Malenia after dozens of tries—best feeling in gaming!',
    ),
  ],
);

const GameInfo sekiroGame = GameInfo(
  title: 'Sekiro: Shadows Die Twice',
  posterTitle: 'SEKIRO',
  year: '2019',
  company: 'FromSoftware',
  publisher: 'Activision',
  platforms: ['PC', 'PS4', 'Xbox One'],
  genres: ['Action Adventure', 'Souls-like'],
  metascore: 90,
  metacriticUserScore: 8.5,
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
          'Pure skill-based combat with zero grinding shortcuts. A true 10/10 masterpiece.',
    ),
  ],
);

const GameInfo itTakesTwoGame = GameInfo(
  title: 'It Takes Two',
  posterTitle: 'IT TAKES TWO',
  year: '2021',
  company: 'Hazelight Studios',
  publisher: 'Electronic Arts',
  platforms: ['PC', 'PS5', 'Switch', 'Xbox Series X'],
  genres: ['Action', 'Platformer', 'Co-op'],
  metascore: 89,
  metacriticUserScore: 8.8,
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
  ],
);

const GameInfo lolGame = GameInfo(
  title: 'League of Legends',
  posterTitle: 'LEAGUE OF LEGENDS',
  year: '2009',
  company: 'Riot Games',
  publisher: 'Riot Games',
  platforms: ['PC'],
  genres: ['MOBA', 'Strategy'],
  metascore: 78,
  metacriticUserScore: 7.4,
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
  ],
);

const GameInfo baldursGate3Game = GameInfo(
  title: "Baldur's Gate 3",
  posterTitle: "BALDUR'S GATE 3",
  year: '2023',
  company: 'Larian Studios',
  publisher: 'Larian Studios',
  platforms: ['PC', 'PS5', 'Xbox Series X'],
  genres: ['RPG', 'Turn-Based Strategy'],
  metascore: 96,
  metacriticUserScore: 9.2,
  description:
      'Gather your party and return to the Forgotten Realms in a tale of fellowship and betrayal, sacrifice and survival, and the lure of absolute power. Winner of Game of the Year at The Game Awards 2023.',
  posterGradient: LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [Color(0xFF3E1F47), Color(0xFFB56576)],
  ),
  bannerColors: [
    Color(0xFF4A2545),
    Color(0xFF2A1635),
    Color(0xFF2C0016),
  ],
  reviews: [
    GameReview(
      username: 'user1',
      rating: 5,
      comment:
          'Unmatched freedom of choice. Every single quest has ten different ways to solve it.',
    ),
    GameReview(
      username: 'user2',
      rating: 5,
      comment:
          'The companion writing and voice acting set a new gold standard for RPGs.',
    ),
    GameReview(
      username: 'user3',
      rating: 5,
      comment:
          'Turn-based tactical combat feels deeply rewarding once you learn spell synergies.',
    ),
  ],
);

const GameInfo witcher3Game = GameInfo(
  title: 'The Witcher 3: Wild Hunt',
  posterTitle: 'THE WITCHER 3',
  year: '2015',
  company: 'CD PROJEKT RED',
  publisher: 'CD PROJEKT RED',
  platforms: ['PC', 'PS5', 'PS4', 'Switch', 'Xbox One'],
  genres: ['Action RPG', 'Open-World'],
  metascore: 93,
  metacriticUserScore: 9.2,
  description:
      'You are Geralt of Rivia, mercenary monster slayer. Before you stands a war-torn, monster-infested continent you can explore at will. Your current contract? Tracking down Ciri — the Child of Prophecy, a living weapon that can alter the shape of the world.',
  posterGradient: LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [Color(0xFF232526), Color(0xFF6E7F80)],
  ),
  bannerColors: [
    Color(0xFF2F3E46),
    Color(0xFF1F2421),
    Color(0xFF2C0016),
  ],
  reviews: [
    GameReview(
      username: 'user1',
      rating: 5,
      comment:
          'Even side contracts have better storytelling than most games’ main campaigns.',
    ),
    GameReview(
      username: 'user2',
      rating: 5,
      comment:
          'Blood and Wine could easily be a standalone Game of the Year on its own.',
    ),
    GameReview(
      username: 'user3',
      rating: 4.5,
      comment:
          'Gwent alone stole 40 hours of my life. Legendary open-world RPG.',
    ),
  ],
);

const GameInfo godOfWarGame = GameInfo(
  title: 'God of War',
  posterTitle: 'GOD OF WAR',
  year: '2018',
  company: 'Santa Monica Studio',
  publisher: 'Sony Interactive Entertainment',
  platforms: ['PS4', 'PC'],
  genres: ['Action Adventure'],
  metascore: 94,
  metacriticUserScore: 9.1,
  description:
      'His vengeance against the Gods of Olympus years behind him, Kratos now lives as a man in the realm of Norse Gods and monsters. It is in this harsh, unforgiving world that he must fight to survive… and teach his son to do the same.',
  posterGradient: LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [Color(0xFF1B3B6F), Color(0xFF7FA6C9)],
  ),
  bannerColors: [
    Color(0xFF214E78),
    Color(0xFF1B2A4A),
    Color(0xFF2C0016),
  ],
  reviews: [
    GameReview(
      username: 'user1',
      rating: 5,
      comment:
          'Recalling the Leviathan Axe never gets old. Emotional story and weighty combat.',
    ),
    GameReview(
      username: 'user2',
      rating: 5,
      comment:
          'The single-shot camera makes every boss encounter feel extraordinarily cinematic.',
    ),
  ],
);

const GameInfo redDead2Game = GameInfo(
  title: 'Red Dead Redemption 2',
  posterTitle: 'RED DEAD 2',
  year: '2018',
  company: 'Rockstar Games',
  publisher: 'Rockstar Games',
  platforms: ['PS4', 'Xbox One', 'PC'],
  genres: ['Action Adventure', 'Open-World'],
  metascore: 97,
  metacriticUserScore: 8.9,
  description:
      'Winner of over 175 Game of the Year Awards and recipient of over 250 perfect scores, RDR2 is the epic tale of outlaw Arthur Morgan and the infamous Van der Linde gang, on the run across America at the dawn of the modern age.',
  posterGradient: LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [Color(0xFF7F1D1D), Color(0xFFD97706)],
  ),
  bannerColors: [
    Color(0xFF8C2D19),
    Color(0xFF3B1810),
    Color(0xFF2C0016),
  ],
  reviews: [
    GameReview(
      username: 'user1',
      rating: 5,
      comment:
          'Arthur Morgan is the greatest protagonist ever written in a video game.',
    ),
    GameReview(
      username: 'user2',
      rating: 5,
      comment:
          'The level of detail in the open world still has not been surpassed.',
    ),
  ],
);

const GameInfo blackMythWukongGame = GameInfo(
  title: 'Black Myth: Wukong',
  posterTitle: 'WUKONG',
  year: '2024',
  company: 'Game Science',
  publisher: 'Game Science',
  platforms: ['PC', 'PS5'],
  genres: ['Action RPG'],
  metascore: 81,
  metacriticUserScore: 8.3,
  description:
      'Black Myth: Wukong is an action RPG rooted in Chinese mythology. You shall set out as the Destined One to venture into the challenges and marvels ahead, to uncover the obscured truth beneath the veil of a glorious legend from the past.',
  posterGradient: LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [Color(0xFF2C2511), Color(0xFFC99E38)],
  ),
  bannerColors: [
    Color(0xFF5C4718),
    Color(0xFF261D12),
    Color(0xFF2C0016),
  ],
  reviews: [
    GameReview(
      username: 'user1',
      rating: 5,
      comment:
          'Jaw-dropping boss roster and fluid staff stances. Pure adrenaline from chapter to chapter.',
    ),
    GameReview(
      username: 'user2',
      rating: 4.5,
      comment:
          'Animated chapter endings are genuine works of art.',
    ),
  ],
);

const GameInfo hadesGame = GameInfo(
  title: 'Hades',
  posterTitle: 'HADES',
  year: '2020',
  company: 'Supergiant Games',
  publisher: 'Supergiant Games',
  platforms: ['PC', 'Switch', 'PS5', 'Xbox Series X'],
  genres: ['Roguelike', 'Action'],
  metascore: 93,
  metacriticUserScore: 8.9,
  description:
      'Defy the god of the dead as you hack and slash out of the Underworld in this rogue-like dungeon crawler from the creators of Bastion, Transistor, and Pyre.',
  posterGradient: LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [Color(0xFF6A040F), Color(0xFFE85D04)],
  ),
  bannerColors: [
    Color(0xFF7D1128),
    Color(0xFF370617),
    Color(0xFF2C0016),
  ],
  reviews: [
    GameReview(
      username: 'user1',
      rating: 5,
      comment:
          'Just one more run turns into 3 AM every single night. Tightest roguelike combat ever.',
    ),
    GameReview(
      username: 'user2',
      rating: 5,
      comment:
          'Even dying feels rewarding because the story and character dialogues keep progressing.',
    ),
  ],
);

const GameInfo cyberpunkGame = GameInfo(
  title: 'Cyberpunk 2077',
  posterTitle: 'CYBERPUNK 2077',
  year: '2020',
  company: 'CD PROJEKT RED',
  publisher: 'CD PROJEKT RED',
  platforms: ['PC', 'PS5', 'Xbox Series X'],
  genres: ['Action RPG', 'Sci-Fi'],
  metascore: 86,
  metacriticUserScore: 7.8,
  description:
      'Cyberpunk 2077 is an open-world, action-adventure RPG set in the dark future of Night City — a dangerous megalopolis obsessed with power, glamor, and ceaseless body modification.',
  posterGradient: LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [Color(0xFFFCEE09), Color(0xFF00F0FF)],
  ),
  bannerColors: [
    Color(0xFF5A5208),
    Color(0xFF0E3B43),
    Color(0xFF2C0016),
  ],
  reviews: [
    GameReview(
      username: 'user1',
      rating: 5,
      comment:
          'Update 2.0 and Phantom Liberty turned this into one of the greatest sci-fi RPGs ever.',
    ),
    GameReview(
      username: 'user2',
      rating: 4.5,
      comment:
          'Night City’s verticality and atmosphere at night in the rain are unmatched.',
    ),
  ],
);

const GameInfo hollowKnightGame = GameInfo(
  title: 'Hollow Knight',
  posterTitle: 'HOLLOW KNIGHT',
  year: '2017',
  company: 'Team Cherry',
  publisher: 'Team Cherry',
  platforms: ['PC', 'Switch', 'PS4', 'Xbox One'],
  genres: ['Metroidvania', 'Platformer'],
  metascore: 90,
  metacriticUserScore: 9.0,
  description:
      'Forge your own path in Hollow Knight! An epic action adventure through a vast ruined kingdom of insects and heroes. Explore twisting caverns, battle tainted creatures and befriend bizarre bugs, all in a classic, hand-drawn 2D style.',
  posterGradient: LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [Color(0xFF141E30), Color(0xFF3F5E7A)],
  ),
  bannerColors: [
    Color(0xFF1D2D44),
    Color(0xFF0D1321),
    Color(0xFF2C0016),
  ],
  reviews: [
    GameReview(
      username: 'user1',
      rating: 5,
      comment:
          'The gold standard of modern Metroidvanias. Getting lost in Hallownest is pure magic.',
    ),
    GameReview(
      username: 'user2',
      rating: 5,
      comment:
          'City of Tears rain and piano theme give me chills every time.',
    ),
  ],
);

const GameInfo portal2Game = GameInfo(
  title: 'Portal 2',
  posterTitle: 'PORTAL 2',
  year: '2011',
  company: 'Valve',
  publisher: 'Valve',
  platforms: ['PC', 'Switch', 'PS3', 'Xbox 360'],
  genres: ['Puzzle', 'First-Person'],
  metascore: 95,
  metacriticUserScore: 9.1,
  description:
      'The Perpetual Testing Initiative has been expanded to allow you to design co-op puzzles for you and your friends! Return to Aperture Science Laboratories for an award-winning blend of physics puzzles and razor-sharp comedy.',
  posterGradient: LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [Color(0xFF0077B6), Color(0xFFF77F00)],
  ),
  bannerColors: [
    Color(0xFF023E8A),
    Color(0xFF4A2511),
    Color(0xFF2C0016),
  ],
  reviews: [
    GameReview(
      username: 'user1',
      rating: 5,
      comment:
          'Funniest writing in gaming history. Wheatley and GLaDOS are iconic.',
    ),
    GameReview(
      username: 'user2',
      rating: 5,
      comment:
          'Genius puzzle design that makes you feel brilliant every time a solution clicks.',
    ),
  ],
);

const List<GameInfo> fallbackCuratedGames = [
  baldursGate3Game,
  eldenRingGame,
  redDead2Game,
  portal2Game,
  godOfWarGame,
  witcher3Game,
  hadesGame,
  sekiroGame,
  hollowKnightGame,
  itTakesTwoGame,
  cyberpunkGame,
  blackMythWukongGame,
  fortniteGame,
  lolGame,
];

// ============================================================================
// GITHUB METACRITIC DATASET ENTEGRASYONU (EN POPÜLER 500 OYUN)
// Kaynak: https://github.com/StadynR/metacritic-reviews-dataset.git
// ============================================================================
class ParsedMetacriticEntry {
  final String title;
  final String year;
  final int? metascore;
  final double? userScore;
  final int popularityScore;
  final String developer;
  final String publisher;
  final String description;
  final List<String> platforms;
  final List<String> genres;

  const ParsedMetacriticEntry({
    required this.title,
    required this.year,
    required this.metascore,
    required this.userScore,
    required this.popularityScore,
    required this.developer,
    required this.publisher,
    required this.description,
    required this.platforms,
    required this.genres,
  });
}

class _MutableMetacriticAccumulator {
  final String title;
  String year;
  int? metascore;
  double? userScore;
  int reviewVolume;
  String developer;
  String publisher;
  String description;
  final Set<String> platforms;
  final Set<String> genres;

  _MutableMetacriticAccumulator({
    required this.title,
    required this.year,
    required this.metascore,
    required this.userScore,
    required this.reviewVolume,
    required this.developer,
    required this.publisher,
    required this.description,
    required this.platforms,
    required this.genres,
  });

  ParsedMetacriticEntry toEntry() {
    final int platformBonus = platforms.length * 18;
    final int metaPoints = metascore ?? 0;
    final int userPoints = ((userScore ?? 0.0) * 10).round();
    final int volumePoints = reviewVolume.clamp(0, 120);
    final int totalPopularity =
        platformBonus + metaPoints + userPoints + volumePoints;

    return ParsedMetacriticEntry(
      title: title,
      year: year,
      metascore: metascore,
      userScore: userScore,
      popularityScore: totalPopularity,
      developer: developer,
      publisher: publisher,
      description: description,
      platforms: platforms.toList(),
      genres: genres.toList(),
    );
  }
}

class MetacriticDatasetState {
  final List<GameInfo> games;
  final bool isLoading;
  final bool isLoadedFromGitHub;
  final String? errorMessage;

  const MetacriticDatasetState({
    required this.games,
    this.isLoading = false,
    this.isLoadedFromGitHub = false,
    this.errorMessage,
  });

  MetacriticDatasetState copyWith({
    List<GameInfo>? games,
    bool? isLoading,
    bool? isLoadedFromGitHub,
    String? errorMessage,
    bool clearError = false,
  }) {
    return MetacriticDatasetState(
      games: games ?? this.games,
      isLoading: isLoading ?? this.isLoading,
      isLoadedFromGitHub: isLoadedFromGitHub ?? this.isLoadedFromGitHub,
      errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
    );
  }
}

class MetacriticRepository {
  MetacriticRepository._();
  static final MetacriticRepository instance = MetacriticRepository._();

  static const int maxPopularGames = 500;

  static const List<String> _datasetCsvUrls = [
    'https://raw.githubusercontent.com/StadynR/metacritic-reviews-dataset/main/metacritic_dataset_clean.csv',
    'https://raw.githubusercontent.com/StadynR/metacritic-reviews-dataset/main/metacritic_dataset_raw.csv',
  ];

  final ValueNotifier<MetacriticDatasetState> state =
      ValueNotifier<MetacriticDatasetState>(
    const MetacriticDatasetState(
      games: fallbackCuratedGames,
      isLoading: false,
      isLoadedFromGitHub: false,
    ),
  );

  bool _isFetching = false;

  Future<void> loadFromGitHub({bool forceRefresh = false}) async {
    if (_isFetching) return;
    if (state.value.isLoadedFromGitHub && !forceRefresh) return;

    _isFetching = true;
    state.value = state.value.copyWith(isLoading: true, clearError: true);

    try {
      List<ParsedMetacriticEntry> parsedEntries = const [];
      Object? lastError;

      for (final csvUrl in _datasetCsvUrls) {
        try {
          final response = await http
              .get(Uri.parse(csvUrl))
              .timeout(const Duration(seconds: 20));
          if (response.statusCode == 200 && response.bodyBytes.isNotEmpty) {
            final csvContent =
                utf8.decode(response.bodyBytes, allowMalformed: true);
            parsedEntries =
                await compute(_parseMetacriticCsvInIsolate, csvContent);
            if (parsedEntries.isNotEmpty) {
              break;
            }
          } else {
            lastError = 'HTTP ${response.statusCode}';
          }
        } catch (err) {
          lastError = err;
        }
      }

      if (parsedEntries.isEmpty) {
        state.value = state.value.copyWith(
          isLoading: false,
          errorMessage: lastError?.toString() ?? 'Dataset parsed empty.',
        );
        return;
      }

      final topEntries = parsedEntries.take(maxPopularGames).toList();

      final Map<String, GameInfo> curatedByTitle = {
        for (final g in fallbackCuratedGames) g.title.toLowerCase(): g,
      };

      final List<GameInfo> combinedGames = [];
      for (final item in topEntries) {
        final key = item.title.toLowerCase();
        final curated = curatedByTitle.remove(key);

        if (curated != null) {
          combinedGames.add(
            GameInfo(
              title: curated.title,
              posterTitle: curated.posterTitle,
              year: item.year.isNotEmpty ? item.year : curated.year,
              company:
                  item.developer.isNotEmpty ? item.developer : curated.company,
              publisher: item.publisher.isNotEmpty
                  ? item.publisher
                  : curated.publisher,
              platforms: item.platforms.isNotEmpty
                  ? item.platforms
                  : curated.platforms,
              genres: item.genres.isNotEmpty ? item.genres : curated.genres,
              metascore: item.metascore ?? curated.metascore,
              metacriticUserScore:
                  item.userScore ?? curated.metacriticUserScore,
              description: curated.description,
              emblemIcon: curated.emblemIcon,
              posterGradient: curated.posterGradient,
              bannerColors: curated.bannerColors,
              reviews: curated.reviews,
            ),
          );
        } else {
          combinedGames.add(_buildGameInfoFromDatasetRow(item));
        }
      }

      for (final remaining in curatedByTitle.values) {
        if (combinedGames.length >= maxPopularGames) break;
        combinedGames.add(remaining);
      }

      state.value = MetacriticDatasetState(
        games: combinedGames,
        isLoading: false,
        isLoadedFromGitHub: true,
      );
    } catch (e) {
      state.value = state.value.copyWith(
        isLoading: false,
        errorMessage: e.toString(),
      );
    } finally {
      _isFetching = false;
    }
  }
}

const List<List<Color>> _generatedPosterPalettes = [
  [Color(0xFF1D3557), Color(0xFF457B9D)],
  [Color(0xFF3D1E6D), Color(0xFFE45858)],
  [Color(0xFF1B4332), Color(0xFF52B788)],
  [Color(0xFF4A1942), Color(0xFFC8553D)],
  [Color(0xFF14213D), Color(0xFFFCA311)],
  [Color(0xFF2B2D42), Color(0xFFD90429)],
  [Color(0xFF0F4C5C), Color(0xFFE36414)],
  [Color(0xFF240046), Color(0xFF9D4EDD)],
  [Color(0xFF33272A), Color(0xFFFF8BA7)],
  [Color(0xFF102A43), Color(0xFF2CB1BC)],
];

IconData _pickGenreEmblem(List<String> genres) {
  final joined = genres.join(' ').toLowerCase();
  if (joined.contains('rpg') || joined.contains('fantasy')) {
    return Icons.shield_outlined;
  }
  if (joined.contains('shooter') || joined.contains('fps')) {
    return Icons.gps_fixed;
  }
  if (joined.contains('racing') || joined.contains('driving')) {
    return Icons.sports_score;
  }
  if (joined.contains('sport')) {
    return Icons.emoji_events_outlined;
  }
  if (joined.contains('strategy') || joined.contains('tactical')) {
    return Icons.castle_outlined;
  }
  if (joined.contains('puzzle')) {
    return Icons.extension_outlined;
  }
  if (joined.contains('horror') || joined.contains('survival')) {
    return Icons.local_fire_department_outlined;
  }
  if (joined.contains('adventure') || joined.contains('open-world')) {
    return Icons.explore_outlined;
  }
  return Icons.sports_esports_outlined;
}

GameInfo _buildGameInfoFromDatasetRow(ParsedMetacriticEntry item) {
  final int paletteIdx =
      item.title.hashCode.abs() % _generatedPosterPalettes.length;
  final colors = _generatedPosterPalettes[paletteIdx];

  final String genreText =
      item.genres.isNotEmpty ? item.genres.join(', ') : 'Video Game';
  final String platformText =
      item.platforms.isNotEmpty ? item.platforms.join(', ') : 'Multi-platform';
  final String studioText = item.developer.isNotEmpty
      ? item.developer
      : (item.publisher.isNotEmpty ? item.publisher : 'Unknown Studio');

  final String finalDescription;
  if (item.description.isNotEmpty) {
    finalDescription = item.description;
  } else {
    final String releasePhrase =
        item.year.isNotEmpty ? 'Released in ${item.year}, ' : '';
    final String publisherPhrase =
        item.publisher.isNotEmpty && item.publisher != studioText
            ? ' and published by ${item.publisher}'
            : '';
    final String scorePhrase = [
      if (item.metascore != null) 'Metascore of ${item.metascore}/100',
      if (item.userScore != null)
        'User Score of ${item.userScore!.toStringAsFixed(1)}/10',
    ].join(' and ');

    finalDescription =
        '$releasePhrase${item.title} is a $genreText title developed by $studioText$publisherPhrase. '
        'Available across $platformText'
        '${scorePhrase.isNotEmpty ? ', holding a $scorePhrase on Metacritic.' : '.'}';
  }

  final double fiveStarRating = item.userScore != null && item.userScore! > 0
      ? (item.userScore! / 2.0).clamp(1.0, 5.0)
      : (item.metascore != null
          ? (item.metascore! / 20.0).clamp(1.0, 5.0)
          : 4.2);
  final double roundedHalf = (fiveStarRating * 2).round() / 2.0;

  final List<GameReview> generatedReviews = [
    GameReview(
      username: 'metacritic_critic',
      rating: item.metascore != null
          ? ((item.metascore! / 20.0).clamp(1.0, 5.0) * 2).round() / 2.0
          : roundedHalf,
      comment: item.metascore != null
          ? 'Critic consensus (${item.metascore}/100): Standout $genreText release from $studioText.'
          : 'Great $genreText experience on $platformText.',
    ),
    GameReview(
      username: 'player_${item.title.hashCode.abs() % 900 + 100}',
      rating: roundedHalf,
      comment:
          'Played on ${item.platforms.isNotEmpty ? item.platforms.first : 'PC'}. Really enjoyed the gameplay and atmosphere!',
    ),
  ];

  return GameInfo(
    title: item.title,
    posterTitle: item.title.toUpperCase(),
    year: item.year.isNotEmpty ? item.year : 'N/A',
    company: studioText,
    publisher: item.publisher,
    platforms: item.platforms,
    genres: item.genres,
    metascore: item.metascore,
    metacriticUserScore: item.userScore,
    description: finalDescription,
    emblemIcon: _pickGenreEmblem(item.genres),
    posterGradient: LinearGradient(
      begin: Alignment.topCenter,
      end: Alignment.bottomCenter,
      colors: colors,
    ),
    bannerColors: [
      colors[0],
      colors[1],
      const Color(0xFF2C0016),
    ],
    reviews: generatedReviews,
  );
}

int _findColumnIndex(List<String> header, List<String> candidates) {
  for (final candidate in candidates) {
    final idx = header.indexOf(candidate);
    if (idx != -1) return idx;
  }
  return -1;
}

/// Arka plan isolate üzerinde çalışan RFC-4180 uyumlu CSV ayrıştırıcı
List<ParsedMetacriticEntry> _parseMetacriticCsvInIsolate(String csvText) {
  final rows = _parseCsvRows(csvText);
  if (rows.length < 2) return const [];

  final header = rows.first.map((h) => h.trim().toLowerCase()).toList();
  final int nameIdx = _findColumnIndex(
    header,
    const ['name', 'title', 'game', 'game_name', 'game_title'],
  );
  final int platformIdx = _findColumnIndex(
    header,
    const ['platform', 'platforms', 'console'],
  );
  final int releaseDateIdx = _findColumnIndex(
    header,
    const ['release_date', 'release', 'date', 'year', 'release_year'],
  );
  final int metascoreIdx = _findColumnIndex(
    header,
    const ['metascore', 'meta_score', 'critic_score', 'score'],
  );
  final int userScoreIdx = _findColumnIndex(
    header,
    const ['user_score', 'userscore', 'user_rating'],
  );
  final int reviewVolumeIdx = _findColumnIndex(
    header,
    const [
      'user_reviews',
      'user_review_count',
      'critic_reviews',
      'reviews_count',
      'num_reviews',
      'votes',
    ],
  );
  final int developerIdx = _findColumnIndex(
    header,
    const ['developer', 'developers', 'dev'],
  );
  final int publisherIdx = _findColumnIndex(
    header,
    const ['publisher', 'publishers', 'pub'],
  );
  final int genreIdx = _findColumnIndex(
    header,
    const ['genre', 'genres', 'metagenre', 'tags', 'category'],
  );
  final int descriptionIdx = _findColumnIndex(
    header,
    const ['description', 'summary', 'about', 'overview', 'details', 'synopsis'],
  );

  if (nameIdx == -1) return const [];

  final Map<String, _MutableMetacriticAccumulator> groupedGames = {};
  final yearRegex = RegExp(r'\b(19|20)\d{2}\b');

  for (int i = 1; i < rows.length; i++) {
    final row = rows[i];
    if (row.length <= nameIdx) continue;

    final String rawName = row[nameIdx].trim();
    if (rawName.isEmpty) continue;

    final String key = rawName.toLowerCase();
    final String platform = platformIdx != -1 && row.length > platformIdx
        ? row[platformIdx].trim()
        : '';
    final String releaseDate =
        releaseDateIdx != -1 && row.length > releaseDateIdx
            ? row[releaseDateIdx].trim()
            : '';
    final String yearMatch = yearRegex.firstMatch(releaseDate)?.group(0) ?? '';

    int? metascore;
    if (metascoreIdx != -1 && row.length > metascoreIdx) {
      final parsedMeta = double.tryParse(row[metascoreIdx].trim());
      if (parsedMeta != null && parsedMeta > 0) {
        metascore = parsedMeta.round();
      }
    }

    double? userScore;
    if (userScoreIdx != -1 && row.length > userScoreIdx) {
      final parsedUser = double.tryParse(row[userScoreIdx].trim());
      if (parsedUser != null && parsedUser > 0) {
        userScore = parsedUser;
      }
    }

    int reviewVolume = 1;
    if (reviewVolumeIdx != -1 && row.length > reviewVolumeIdx) {
      final parsedVol = int.tryParse(
        row[reviewVolumeIdx].replaceAll(RegExp(r'[^0-9]'), ''),
      );
      if (parsedVol != null && parsedVol > 0) {
        reviewVolume = parsedVol;
      }
    }

    final String developer = developerIdx != -1 && row.length > developerIdx
        ? _cleanListString(row[developerIdx])
        : '';
    final String publisher = publisherIdx != -1 && row.length > publisherIdx
        ? _cleanListString(row[publisherIdx])
        : '';
    final List<String> genres = genreIdx != -1 && row.length > genreIdx
        ? _parsePythonList(row[genreIdx])
        : const [];

    String rawDesc = '';
    if (descriptionIdx != -1 && row.length > descriptionIdx) {
      final candidate = row[descriptionIdx].trim();
      if (candidate.isNotEmpty && candidate.toLowerCase() != 'nan') {
        rawDesc = candidate;
      }
    }

    final existing = groupedGames[key];
    if (existing == null) {
      groupedGames[key] = _MutableMetacriticAccumulator(
        title: rawName,
        year: yearMatch,
        metascore: metascore,
        userScore: userScore,
        reviewVolume: reviewVolume,
        developer: developer,
        publisher: publisher,
        description: rawDesc,
        platforms: <String>{if (platform.isNotEmpty) platform},
        genres: <String>{...genres},
      );
    } else {
      if (platform.isNotEmpty) {
        existing.platforms.add(platform);
      }
      existing.genres.addAll(genres);
      existing.reviewVolume += reviewVolume;

      if (existing.year.isEmpty && yearMatch.isNotEmpty) {
        existing.year = yearMatch;
      }
      if (existing.developer.isEmpty && developer.isNotEmpty) {
        existing.developer = developer;
      }
      if (existing.publisher.isEmpty && publisher.isNotEmpty) {
        existing.publisher = publisher;
      }
      if (existing.description.isEmpty && rawDesc.isNotEmpty) {
        existing.description = rawDesc;
      }

      final int? prevMeta = existing.metascore;
      if (metascore != null && (prevMeta == null || metascore > prevMeta)) {
        existing.metascore = metascore;
      }

      final double? prevUser = existing.userScore;
      if (userScore != null && (prevUser == null || userScore > prevUser)) {
        existing.userScore = userScore;
      }
    }
  }

  final List<ParsedMetacriticEntry> result =
      groupedGames.values.map((acc) => acc.toEntry()).toList();

  result.sort((a, b) {
    final cmp = b.popularityScore.compareTo(a.popularityScore);
    if (cmp != 0) return cmp;
    return a.title.compareTo(b.title);
  });

  return result;
}

List<String> _parsePythonList(String raw) {
  String cleaned = raw.trim();
  if (cleaned.isEmpty || cleaned.toLowerCase() == 'nan') return const [];
  if (cleaned.startsWith('[') && cleaned.endsWith(']')) {
    cleaned = cleaned.substring(1, cleaned.length - 1);
  }
  return cleaned
      .split(',')
      .map((item) => item.replaceAll("'", '').replaceAll('"', '').trim())
      .where((item) => item.isNotEmpty && item.toLowerCase() != 'nan')
      .toList();
}

String _cleanListString(String raw) {
  final items = _parsePythonList(raw);
  return items.join(', ');
}

List<List<String>> _parseCsvRows(String input) {
  final List<List<String>> rows = [];
  List<String> currentRow = [];
  final StringBuffer field = StringBuffer();
  bool inQuotes = false;

  for (int i = 0; i < input.length; i++) {
    final String char = input[i];

    if (inQuotes) {
      if (char == '"') {
        if (i + 1 < input.length && input[i + 1] == '"') {
          field.write('"');
          i++;
        } else {
          inQuotes = false;
        }
      } else {
        field.write(char);
      }
    } else {
      if (char == '"') {
        inQuotes = true;
      } else if (char == ',') {
        currentRow.add(field.toString());
        field.clear();
      } else if (char == '\r') {
        if (i + 1 < input.length && input[i + 1] == '\n') {
          i++;
        }
        currentRow.add(field.toString());
        field.clear();
        rows.add(currentRow);
        currentRow = [];
      } else if (char == '\n') {
        currentRow.add(field.toString());
        field.clear();
        rows.add(currentRow);
        currentRow = [];
      } else {
        field.write(char);
      }
    }
  }

  if (field.isNotEmpty || currentRow.isNotEmpty) {
    currentRow.add(field.toString());
    rows.add(currentRow);
  }

  return rows;
}

const List<FriendFeedReview> friendFeedReviews = [
  FriendFeedReview(
    friendName: 'mertcan',
    avatarColor: Color(0xFFFFD54F),
    game: baldursGate3Game,
    rating: 5.0,
    comment:
        'Finished Act 3 after 130 hours. Every choice actually reshapes the story—easily my favorite RPG.',
    timeAgoEn: '2h ago',
    timeAgoTr: '2s önce',
  ),
  FriendFeedReview(
    friendName: 'selin_gg',
    avatarColor: Color(0xFF64B5F6),
    game: sekiroGame,
    rating: 5.0,
    comment:
        'Finally beat Sword Saint Isshin! Nothing beats the rhythm of parrying in this game.',
    timeAgoEn: '5h ago',
    timeAgoTr: '5s önce',
  ),
  FriendFeedReview(
    friendName: 'caner99',
    avatarColor: Color(0xFF81C784),
    game: redDead2Game,
    rating: 4.5,
    comment:
        'Replaying Chapter 2 just to explore the mountains and hunt. Still looks better than most new releases.',
    timeAgoEn: '1d ago',
    timeAgoTr: '1g önce',
  ),
  FriendFeedReview(
    friendName: 'zeynep_dev',
    avatarColor: Color(0xFFE4CBBF),
    game: hadesGame,
    rating: 5.0,
    comment:
        'Cleared 32 Heat with the Twin Fists! Tightest combat loop ever put into a roguelike.',
    timeAgoEn: '1d ago',
    timeAgoTr: '1g önce',
  ),
  FriendFeedReview(
    friendName: 'emre_k',
    avatarColor: Color(0xFFFF8A65),
    game: cyberpunkGame,
    rating: 4.5,
    comment:
        'Phantom Liberty spy-thriller vibe in Dogtown is incredible. Night City feels completely alive now.',
    timeAgoEn: '2d ago',
    timeAgoTr: '2g önce',
  ),
  FriendFeedReview(
    friendName: 'deniz_rpg',
    avatarColor: Color(0xFFBA68C8),
    game: hollowKnightGame,
    rating: 5.0,
    comment:
        'Reached the Path of Pain and City of Tears soundtrack still gives me goosebumps every single time.',
    timeAgoEn: '3d ago',
    timeAgoTr: '3g önce',
  ),
  FriendFeedReview(
    friendName: 'kaan_co',
    avatarColor: Color(0xFF4DD0E1),
    game: portal2Game,
    rating: 5.0,
    comment:
        'Co-op campaign with a friend is pure comedy gold and genius puzzle design from start to finish.',
    timeAgoEn: '4d ago',
    timeAgoTr: '4g önce',
  ),
];

class UserLibraryState {
  final List<GameInfo> favoriteGames;
  final List<GameInfo> playedRecentlyGames;
  final List<GameInfo> playedGames;
  final List<GameInfo> wishlistGames;
  final List<GameInfo> likedGames;

  const UserLibraryState({
    required this.favoriteGames,
    required this.playedRecentlyGames,
    required this.playedGames,
    required this.wishlistGames,
    required this.likedGames,
  });

  bool isPlayed(GameInfo game) =>
      playedGames.any((g) => g.title == game.title);

  bool isWishlist(GameInfo game) =>
      wishlistGames.any((g) => g.title == game.title);

  bool isLiked(GameInfo game) => likedGames.any((g) => g.title == game.title);
}

final ValueNotifier<UserLibraryState> userLibraryNotifier =
    ValueNotifier<UserLibraryState>(
  const UserLibraryState(
    favoriteGames: [
      sekiroGame,
      eldenRingGame,
      baldursGate3Game,
      witcher3Game,
      fortniteGame,
      lolGame,
    ],
    playedRecentlyGames: [
      sekiroGame,
      eldenRingGame,
      baldursGate3Game,
      godOfWarGame,
      witcher3Game,
      lolGame,
    ],
    playedGames: [
      fortniteGame,
      sekiroGame,
      eldenRingGame,
      baldursGate3Game,
      witcher3Game,
      godOfWarGame,
      lolGame,
    ],
    wishlistGames: [
      blackMythWukongGame,
      redDead2Game,
      itTakesTwoGame,
      cyberpunkGame,
      hollowKnightGame,
      hadesGame,
    ],
    likedGames: [
      sekiroGame,
      eldenRingGame,
      baldursGate3Game,
      witcher3Game,
      godOfWarGame,
      portal2Game,
    ],
  ),
);

void updateGameLibraryStatus({
  required GameInfo game,
  required bool isPlayed,
  required bool isLiked,
  required bool isWishlist,
}) {
  final current = userLibraryNotifier.value;

  final updatedPlayed = List<GameInfo>.from(current.playedGames)
    ..removeWhere((g) => g.title == game.title);
  final updatedRecently = List<GameInfo>.from(current.playedRecentlyGames)
    ..removeWhere((g) => g.title == game.title);
  final updatedWishlist = List<GameInfo>.from(current.wishlistGames)
    ..removeWhere((g) => g.title == game.title);
  final updatedLiked = List<GameInfo>.from(current.likedGames)
    ..removeWhere((g) => g.title == game.title);

  if (isWishlist) {
    updatedWishlist.insert(0, game);
  } else if (isPlayed) {
    updatedPlayed.insert(0, game);
    updatedRecently.insert(0, game);
  }

  if (isLiked) {
    updatedLiked.insert(0, game);
  }

  userLibraryNotifier.value = UserLibraryState(
    favoriteGames: current.favoriteGames,
    playedRecentlyGames: updatedRecently,
    playedGames: updatedPlayed,
    wishlistGames: updatedWishlist,
    likedGames: updatedLiked,
  );
}

final ValueNotifier<List<UserReviewEntry>> userReviewsNotifier =
    ValueNotifier<List<UserReviewEntry>>(
  const [
    UserReviewEntry(
      game: fortniteGame,
      rating: 5.0,
      comment:
          'Really fun game with friends. Seasonal events makes it even more fun to play.',
      isPlayed: true,
    ),
    UserReviewEntry(
      game: sekiroGame,
      rating: 5.0,
      comment:
          'The deflect combat system is pure perfection. Challenging, intense, and every boss victory feels earned.',
      isPlayed: true,
      isLiked: true,
    ),
    UserReviewEntry(
      game: eldenRingGame,
      rating: 5.0,
      comment:
          'An unforgettable open-world journey across the Lands Between. Every boss and hidden dungeon feels rewarding.',
      isPlayed: true,
      isLiked: true,
    ),
    UserReviewEntry(
      game: baldursGate3Game,
      rating: 5.0,
      comment:
          'Unbelievable freedom and storytelling. Easily one of the greatest RPGs ever made.',
      isPlayed: true,
      isLiked: true,
    ),
    UserReviewEntry(
      game: lolGame,
      rating: 4.0,
      comment:
          'Always fun queuing up with friends. Mastering different champions keeps every 5v5 match exciting.',
      isPlayed: true,
    ),
  ],
);

double _posterTitleFontSize(String posterTitle, {bool isSmall = false}) {
  final int len = posterTitle.length;
  if (isSmall) {
    if (len >= 16) return 8.0;
    if (len >= 13) return 9.0;
    if (len >= 11) return 10.0;
    return 11.5;
  } else {
    if (len >= 16) return 9.0;
    if (len >= 13) return 10.0;
    if (len >= 11) return 11.0;
    return 13.0;
  }
}

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  MetacriticRepository.instance.loadFromGitHub();
  runApp(const PlayedApp());
}

class PlayedApp extends StatelessWidget {
  const PlayedApp({super.key});

  @override
  Widget build(BuildContext context) {
    return AppThemeLangBuilder(
      builder: (context, theme, _) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'Played',
          theme: ThemeData(
            scaffoldBackgroundColor: theme.scaffoldBg,
            brightness: theme.isLight ? Brightness.light : Brightness.dark,
          ),
          home: const WelcomeScreen(),
        );
      },
    );
  }
}

// 1. EKRAN: WELCOME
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
                      curve: const Interval(0.0, 0.6, curve: Curves.easeOut),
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
    return AppThemeLangBuilder(
      builder: (context, theme, _) {
        return Scaffold(
          backgroundColor: theme.scaffoldBg,
          body: Center(
            child: Hero(
              tag: 'played_logo',
              child: Material(
                color: Colors.transparent,
                child: Text(
                  'played',
                  style: TextStyle(
                    color: theme.primaryText,
                    fontSize: 42,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 1.5,
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}

// 2. EKRAN: LOGIN
class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController _identifierController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  bool _obscurePassword = true;
  String? _errorMessage;

  @override
  void dispose() {
    _identifierController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _handleLogin() {
    final identifier = _identifierController.text.trim().toLowerCase();
    final password = _passwordController.text;

    if (identifier.isEmpty || password.isEmpty) {
      setState(() {
        _errorMessage = tr(
          'Please enter your username/email and password.',
          'Lütfen kullanıcı adı/e-posta ve şifrenizi girin.',
        );
      });
      return;
    }

    AuthAccount? matchedAccount;
    for (final account in registeredAccounts) {
      final matchesIdentifier = account.username.toLowerCase() == identifier ||
          account.email.toLowerCase() == identifier;
      if (matchesIdentifier && account.password == password) {
        matchedAccount = account;
        break;
      }
    }

    if (matchedAccount == null) {
      setState(() {
        _errorMessage = tr(
          'Invalid username/email or password.',
          'Kullanıcı adı/e-posta veya şifre hatalı.',
        );
      });
      return;
    }

    setState(() => _errorMessage = null);
    activateUserSession(matchedAccount);

    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(
        settings: const RouteSettings(name: '/main'),
        builder: (context) => const MainNavigationScreen(),
      ),
      (route) => false,
    );
  }

  void _fillDemoCredentials() {
    setState(() {
      _identifierController.text = 'demo';
      _passwordController.text = '123456';
      _errorMessage = null;
    });
  }

  void _showForgotPasswordDialog(AppThemePalette theme) {
    final emailCtrl = TextEditingController();
    final newPassCtrl = TextEditingController();
    String? dialogError;

    showDialog(
      context: context,
      builder: (dialogContext) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            return AlertDialog(
              backgroundColor: theme.scaffoldBg,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
                side: BorderSide(
                  color: theme.surface.withValues(alpha: 0.7),
                  width: 1,
                ),
              ),
              title: Text(
                tr('Reset Password', 'Şifre Sıfırla'),
                style: TextStyle(
                  color: theme.primaryText,
                  fontSize: 17,
                  fontWeight: FontWeight.bold,
                ),
              ),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  _buildInputBox(
                    tr('Registered Email', 'Kayıtlı E-posta'),
                    controller: emailCtrl,
                    keyboardType: TextInputType.emailAddress,
                  ),
                  const SizedBox(height: 12),
                  _buildInputBox(
                    tr('New Password (min 6 chars)', 'Yeni Şifre (en az 6)'),
                    controller: newPassCtrl,
                    isPassword: true,
                    obscureText: true,
                  ),
                  if (dialogError != null) ...[
                    const SizedBox(height: 10),
                    Text(
                      dialogError!,
                      style: const TextStyle(
                        color: Color(0xFFFF6B6B),
                        fontSize: 11.5,
                      ),
                    ),
                  ],
                ],
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(dialogContext),
                  child: Text(
                    tr('Cancel', 'İptal'),
                    style: TextStyle(color: theme.secondaryText, fontSize: 12.5),
                  ),
                ),
                ElevatedButton(
                  onPressed: () {
                    final email = emailCtrl.text.trim().toLowerCase();
                    final newPass = newPassCtrl.text;
                    AuthAccount? target;
                    for (final acc in registeredAccounts) {
                      if (acc.email.toLowerCase() == email) {
                        target = acc;
                        break;
                      }
                    }
                    if (target == null) {
                      setDialogState(() {
                        dialogError = tr(
                          'No account found with this email.',
                          'Bu e-posta ile kayıtlı hesap bulunamadı.',
                        );
                      });
                      return;
                    }
                    if (newPass.length < 6) {
                      setDialogState(() {
                        dialogError = tr(
                          'Password must be at least 6 characters.',
                          'Şifre en az 6 karakter olmalıdır.',
                        );
                      });
                      return;
                    }
                    target.password = newPass;
                    Navigator.pop(dialogContext);
                    ScaffoldMessenger.of(this.context).showSnackBar(
                      SnackBar(
                        backgroundColor: theme.surface,
                        content: Text(
                          tr(
                            'Password updated! You can log in now.',
                            'Şifre güncellendi! Şimdi giriş yapabilirsiniz.',
                          ),
                          style: TextStyle(color: theme.primaryText),
                        ),
                      ),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: theme.surface,
                    foregroundColor: theme.primaryText,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: Text(
                    tr('Update', 'Güncelle'),
                    style: const TextStyle(fontSize: 12.5),
                  ),
                ),
              ],
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return AppThemeLangBuilder(
      builder: (context, theme, _) {
        return Scaffold(
          backgroundColor: theme.scaffoldBg,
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
                      Hero(
                        tag: 'played_logo',
                        child: Material(
                          color: Colors.transparent,
                          child: Text(
                            'played',
                            style: TextStyle(
                              color: theme.primaryText,
                              fontSize: 40,
                              fontWeight: FontWeight.bold,
                              letterSpacing: 1.2,
                            ),
                          ),
                        ),
                      ),
                      const Spacer(flex: 2),
                      _buildInputBox(
                        tr('Username / Email', 'Kullanıcı Adı / E-posta'),
                        controller: _identifierController,
                        textInputAction: TextInputAction.next,
                        onChanged: (_) {
                          if (_errorMessage != null) {
                            setState(() => _errorMessage = null);
                          }
                        },
                      ),
                      const SizedBox(height: 16),
                      _buildInputBox(
                        tr('Password', 'Şifre'),
                        controller: _passwordController,
                        isPassword: true,
                        obscureText: _obscurePassword,
                        textInputAction: TextInputAction.done,
                        onSubmitted: (_) => _handleLogin(),
                        onChanged: (_) {
                          if (_errorMessage != null) {
                            setState(() => _errorMessage = null);
                          }
                        },
                        onToggleVisibility: () {
                          setState(
                            () => _obscurePassword = !_obscurePassword,
                          );
                        },
                      ),
                      const SizedBox(height: 10),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          GestureDetector(
                            onTap: _fillDemoCredentials,
                            child: Text(
                              'Demo: demo / 123456',
                              style: TextStyle(
                                color: theme.secondaryText,
                                fontSize: 11,
                                decoration: TextDecoration.underline,
                                decorationColor: theme.secondaryText,
                              ),
                            ),
                          ),
                          GestureDetector(
                            onTap: () => _showForgotPasswordDialog(theme),
                            child: Text(
                              tr('Forgot password?', 'Şifremi unuttum?'),
                              style: TextStyle(
                                color: theme.primaryText,
                                fontSize: 11,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                        ],
                      ),
                      if (_errorMessage != null) ...[
                        const SizedBox(height: 14),
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 9,
                          ),
                          decoration: BoxDecoration(
                            color: const Color(0xFFB91C1C)
                                .withValues(alpha: 0.22),
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(
                              color: const Color(0xFFEF4444)
                                  .withValues(alpha: 0.65),
                              width: 0.8,
                            ),
                          ),
                          child: Row(
                            children: [
                              const Icon(
                                Icons.error_outline,
                                color: Color(0xFFF87171),
                                size: 16,
                              ),
                              const SizedBox(width: 8),
                              Expanded(
                                child: Text(
                                  _errorMessage!,
                                  style: TextStyle(
                                    color: theme.primaryText,
                                    fontSize: 11.5,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                      const SizedBox(height: 16),
                      GestureDetector(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const SignUpScreen(),
                            ),
                          );
                        },
                        child: Text.rich(
                          TextSpan(
                            text: tr(
                              "Don't have an account? ",
                              'Hesabın yok mu? ',
                            ),
                            style: TextStyle(
                              color: theme.secondaryText,
                              fontSize: 12,
                            ),
                            children: [
                              TextSpan(
                                text: tr('Sign up', 'Kayıt ol'),
                                style: TextStyle(
                                  color: theme.primaryText,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 28),
                      _buildSubmitButton(
                        tr('Submit', 'Giriş Yap'),
                        _handleLogin,
                      ),
                      const Spacer(flex: 3),
                    ],
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}

// 3. EKRAN: SIGN UP
class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmPasswordController =
      TextEditingController();

  bool _agreed = false;
  bool _obscurePassword = true;
  bool _obscureConfirmPassword = true;
  String? _errorMessage;

  @override
  void dispose() {
    _usernameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  void _handleSignUp() {
    final username = _usernameController.text.trim();
    final email = _emailController.text.trim();
    final password = _passwordController.text;
    final confirmPassword = _confirmPasswordController.text;

    if (username.length < 3) {
      setState(() {
        _errorMessage = tr(
          'Username must be at least 3 characters.',
          'Kullanıcı adı en az 3 karakter olmalıdır.',
        );
      });
      return;
    }

    final emailRegex = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');
    if (!emailRegex.hasMatch(email)) {
      setState(() {
        _errorMessage = tr(
          'Please enter a valid email address.',
          'Lütfen geçerli bir e-posta adresi girin.',
        );
      });
      return;
    }

    if (password.length < 6) {
      setState(() {
        _errorMessage = tr(
          'Password must be at least 6 characters.',
          'Şifre en az 6 karakter olmalıdır.',
        );
      });
      return;
    }

    if (password != confirmPassword) {
      setState(() {
        _errorMessage = tr(
          'Passwords do not match.',
          'Şifreler birbiriyle eşleşmiyor.',
        );
      });
      return;
    }

    if (!_agreed) {
      setState(() {
        _errorMessage = tr(
          'You must agree to the Terms of Services and Privacy Policy.',
          'Kullanım Koşulları ve Gizlilik Politikasını kabul etmelisiniz.',
        );
      });
      return;
    }

    final usernameTaken = registeredAccounts.any(
      (acc) => acc.username.toLowerCase() == username.toLowerCase(),
    );
    if (usernameTaken) {
      setState(() {
        _errorMessage = tr(
          'This username is already taken.',
          'Bu kullanıcı adı zaten alınmış.',
        );
      });
      return;
    }

    final emailTaken = registeredAccounts.any(
      (acc) => acc.email.toLowerCase() == email.toLowerCase(),
    );
    if (emailTaken) {
      setState(() {
        _errorMessage = tr(
          'An account with this email already exists.',
          'Bu e-posta adresiyle zaten bir hesap mevcut.',
        );
      });
      return;
    }

    final newAccount = AuthAccount(
      username: username,
      email: email,
      password: password,
      profile: UserProfileData(
        username: username,
        bio: 'Add a short bio about your gaming journey...',
        avatarColor: const Color(0xFFD9D9D9),
      ),
    );

    registeredAccounts.add(newAccount);
    setState(() => _errorMessage = null);
    activateUserSession(newAccount);

    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(
        settings: const RouteSettings(name: '/main'),
        builder: (context) => const MainNavigationScreen(),
      ),
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return AppThemeLangBuilder(
      builder: (context, theme, _) {
        return Scaffold(
          backgroundColor: theme.scaffoldBg,
          resizeToAvoidBottomInset: false,
          body: SafeArea(
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 412),
                child: Column(
                  children: [
                    Align(
                      alignment: Alignment.topLeft,
                      child: Padding(
                        padding: const EdgeInsets.only(left: 12.0, top: 8.0),
                        child: IconButton(
                          icon: Icon(
                            Icons.arrow_back_ios_new,
                            color: theme.primaryText,
                            size: 18,
                          ),
                          onPressed: () => Navigator.pop(context),
                        ),
                      ),
                    ),
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 42.0),
                        child: Column(
                          children: [
                            const Spacer(flex: 1),
                            Text(
                              'played',
                              style: TextStyle(
                                color: theme.primaryText,
                                fontSize: 36,
                                fontWeight: FontWeight.bold,
                                letterSpacing: 1.2,
                              ),
                            ),
                            const Spacer(flex: 1),
                            _buildInputBox(
                              tr('Username', 'Kullanıcı Adı'),
                              controller: _usernameController,
                              textInputAction: TextInputAction.next,
                              onChanged: (_) {
                                if (_errorMessage != null) {
                                  setState(() => _errorMessage = null);
                                }
                              },
                            ),
                            const SizedBox(height: 12),
                            _buildInputBox(
                              tr('Email', 'E-posta'),
                              controller: _emailController,
                              keyboardType: TextInputType.emailAddress,
                              textInputAction: TextInputAction.next,
                              onChanged: (_) {
                                if (_errorMessage != null) {
                                  setState(() => _errorMessage = null);
                                }
                              },
                            ),
                            const SizedBox(height: 12),
                            _buildInputBox(
                              tr('Password', 'Şifre'),
                              controller: _passwordController,
                              isPassword: true,
                              obscureText: _obscurePassword,
                              textInputAction: TextInputAction.next,
                              onChanged: (_) {
                                if (_errorMessage != null) {
                                  setState(() => _errorMessage = null);
                                }
                              },
                              onToggleVisibility: () {
                                setState(
                                  () => _obscurePassword = !_obscurePassword,
                                );
                              },
                            ),
                            const SizedBox(height: 12),
                            _buildInputBox(
                              tr('Confirm Password', 'Şifreyi Onayla'),
                              controller: _confirmPasswordController,
                              isPassword: true,
                              obscureText: _obscureConfirmPassword,
                              textInputAction: TextInputAction.done,
                              onSubmitted: (_) => _handleSignUp(),
                              onChanged: (_) {
                                if (_errorMessage != null) {
                                  setState(() => _errorMessage = null);
                                }
                              },
                              onToggleVisibility: () {
                                setState(
                                  () => _obscureConfirmPassword =
                                      !_obscureConfirmPassword,
                                );
                              },
                            ),
                            const SizedBox(height: 12),
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                SizedBox(
                                  width: 24,
                                  height: 24,
                                  child: Checkbox(
                                    value: _agreed,
                                    activeColor: theme.surface,
                                    checkColor: theme.primaryText,
                                    side: BorderSide(
                                      color: theme.secondaryText,
                                      width: 1.5,
                                    ),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(4),
                                    ),
                                    onChanged: (val) => setState(() {
                                      _agreed = val ?? false;
                                      if (_errorMessage != null) {
                                        _errorMessage = null;
                                      }
                                    }),
                                  ),
                                ),
                                const SizedBox(width: 8),
                                Expanded(
                                  child: GestureDetector(
                                    onTap: () => setState(() {
                                      _agreed = !_agreed;
                                      if (_errorMessage != null) {
                                        _errorMessage = null;
                                      }
                                    }),
                                    child: Text.rich(
                                      TextSpan(
                                        text: tr(
                                          'I agree to the ',
                                          'Şunları kabul ediyorum: ',
                                        ),
                                        style: TextStyle(
                                          color: theme.secondaryText,
                                          fontSize: 10.5,
                                        ),
                                        children: [
                                          TextSpan(
                                            text: tr(
                                              'Terms of Services',
                                              'Kullanım Koşulları',
                                            ),
                                            style: TextStyle(
                                              color: theme.primaryText,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                          TextSpan(text: tr(' and ', ' ve ')),
                                          TextSpan(
                                            text: tr(
                                              'Privacy Policy',
                                              'Gizlilik Politikası',
                                            ),
                                            style: TextStyle(
                                              color: theme.primaryText,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            if (_errorMessage != null) ...[
                              const SizedBox(height: 12),
                              Container(
                                width: double.infinity,
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 12,
                                  vertical: 8,
                                ),
                                decoration: BoxDecoration(
                                  color: const Color(0xFFB91C1C)
                                      .withValues(alpha: 0.22),
                                  borderRadius: BorderRadius.circular(8),
                                  border: Border.all(
                                    color: const Color(0xFFEF4444)
                                        .withValues(alpha: 0.65),
                                    width: 0.8,
                                  ),
                                ),
                                child: Row(
                                  children: [
                                    const Icon(
                                      Icons.error_outline,
                                      color: Color(0xFFF87171),
                                      size: 16,
                                    ),
                                    const SizedBox(width: 8),
                                    Expanded(
                                      child: Text(
                                        _errorMessage!,
                                        style: TextStyle(
                                          color: theme.primaryText,
                                          fontSize: 11.5,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                            const SizedBox(height: 22),
                            _buildSubmitButton(
                              tr('Submit', 'Kayıt Ol'),
                              _handleSignUp,
                            ),
                            const SizedBox(height: 14),
                            GestureDetector(
                              onTap: () => Navigator.pop(context),
                              child: Text.rich(
                                TextSpan(
                                  text: tr(
                                    'Already have an account? ',
                                    'Zaten hesabın var mı? ',
                                  ),
                                  style: TextStyle(
                                    color: theme.secondaryText,
                                    fontSize: 12,
                                  ),
                                  children: [
                                    TextSpan(
                                      text: tr('Log in', 'Giriş yap'),
                                      style: TextStyle(
                                        color: theme.primaryText,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            const Spacer(flex: 2),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}

// 4. EKRAN: FEED / HOME
class FeedHomeScreen extends StatefulWidget {
  const FeedHomeScreen({super.key});

  @override
  State<FeedHomeScreen> createState() => _FeedHomeScreenState();
}

class _FeedHomeScreenState extends State<FeedHomeScreen> {
  int _selectedSection = 0;

  @override
  Widget build(BuildContext context) {
    return AppThemeLangBuilder(
      builder: (context, theme, _) {
        return ValueListenableBuilder<MetacriticDatasetState>(
          valueListenable: MetacriticRepository.instance.state,
          builder: (context, datasetState, _) {
            final trendingGames = datasetState.games;

            return SafeArea(
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 412),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 24.0),
                    child: Column(
                      children: [
                        const SizedBox(height: 14),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              'played',
                              style: TextStyle(
                                color: theme.primaryText,
                                fontSize: 30,
                                fontWeight: FontWeight.bold,
                                letterSpacing: 1.2,
                              ),
                            ),
                            const SizedBox(width: 8),
                            GestureDetector(
                              onTap: () {
                                if (!datasetState.isLoading) {
                                  MetacriticRepository.instance
                                      .loadFromGitHub(forceRefresh: true);
                                }
                              },
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 8,
                                  vertical: 3,
                                ),
                                decoration: BoxDecoration(
                                  color: datasetState.errorMessage != null
                                      ? const Color(0xFFB91C1C)
                                          .withValues(alpha: 0.35)
                                      : theme.surface.withValues(alpha: 0.45),
                                  borderRadius: BorderRadius.circular(6),
                                ),
                                child: datasetState.isLoading
                                    ? SizedBox(
                                        width: 11,
                                        height: 11,
                                        child: CircularProgressIndicator(
                                          strokeWidth: 1.6,
                                          color: theme.primaryText,
                                        ),
                                      )
                                    : Row(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          if (datasetState.errorMessage !=
                                              null) ...[
                                            const Icon(
                                              Icons.refresh,
                                              size: 11,
                                              color: Color(0xFFF87171),
                                            ),
                                            const SizedBox(width: 3),
                                          ],
                                          Text(
                                            datasetState.isLoadedFromGitHub
                                                ? 'Top ${datasetState.games.length}'
                                                : (datasetState.errorMessage !=
                                                        null
                                                    ? tr(
                                                        'Offline · Retry',
                                                        'Çevrimdışı · Yenile',
                                                      )
                                                    : '${datasetState.games.length} ${tr('games', 'oyun')}'),
                                            style: TextStyle(
                                              color: theme.primaryText,
                                              fontSize: 9.5,
                                              fontWeight: FontWeight.w600,
                                            ),
                                          ),
                                        ],
                                      ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        Row(
                          children: [
                            Expanded(
                              child: _buildSectionTabButton(
                                theme: theme,
                                label: tr('Trending', 'Trendler'),
                                isSelected: _selectedSection == 0,
                                onTap: () =>
                                    setState(() => _selectedSection = 0),
                              ),
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: _buildSectionTabButton(
                                theme: theme,
                                label: tr(
                                  'Reviews from friends',
                                  'Arkadaş yorumları',
                                ),
                                isSelected: _selectedSection == 1,
                                onTap: () =>
                                    setState(() => _selectedSection = 1),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        Expanded(
                          child: Container(
                            margin: const EdgeInsets.only(bottom: 12),
                            decoration: BoxDecoration(
                              color: theme.surface.withValues(alpha: 0.2),
                              borderRadius: BorderRadius.circular(14),
                              border: Border.all(
                                color: theme.surface.withValues(alpha: 0.5),
                                width: 0.8,
                              ),
                            ),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(14),
                              child: _selectedSection == 0
                                  ? _buildTrendingGrid(theme, trendingGames)
                                  : _buildFriendsReviewsList(theme),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            );
          },
        );
      },
    );
  }

  Widget _buildSectionTabButton({
    required AppThemePalette theme,
    required String label,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        height: 38,
        padding: const EdgeInsets.symmetric(horizontal: 10),
        decoration: BoxDecoration(
          color: isSelected
              ? theme.surface
              : theme.surface.withValues(alpha: 0.22),
          borderRadius: BorderRadius.circular(10),
          border: Border.all(
            color: isSelected
                ? theme.primaryText.withValues(alpha: 0.45)
                : theme.surface.withValues(alpha: 0.45),
            width: 0.8,
          ),
        ),
        alignment: Alignment.center,
        child: Text(
          label,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(
            color: isSelected ? theme.primaryText : theme.secondaryText,
            fontSize: 12.5,
            fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
          ),
        ),
      ),
    );
  }

  Widget _buildTrendingGrid(
    AppThemePalette theme,
    List<GameInfo> trendingGames,
  ) {
    return GridView.builder(
      physics: const BouncingScrollPhysics(),
      padding: const EdgeInsets.all(12),
      itemCount: trendingGames.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        childAspectRatio: 0.66,
      ),
      itemBuilder: (context, index) {
        final game = trendingGames[index];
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
              Expanded(
                child: Container(
                  width: double.infinity,
                  decoration: BoxDecoration(
                    gradient: game.posterGradient,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Stack(
                    children: [
                      if (game.emblemIcon != null)
                        Center(
                          child: Padding(
                            padding: const EdgeInsets.only(bottom: 18.0),
                            child: Icon(
                              game.emblemIcon,
                              size: 46,
                              color: Colors.white.withValues(alpha: 0.22),
                            ),
                          ),
                        ),
                      Positioned(
                        top: 7,
                        left: 7,
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 6,
                            vertical: 2,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.black.withValues(alpha: 0.6),
                            borderRadius: BorderRadius.circular(5),
                          ),
                          child: Text(
                            game.metascore != null
                                ? 'MC ${game.metascore}'
                                : '#${index + 1}',
                            style: const TextStyle(
                              color: Color(0xFF4ADE80),
                              fontSize: 9.5,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                      Positioned(
                        top: 7,
                        right: 7,
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 6,
                            vertical: 2,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.black.withValues(alpha: 0.6),
                            borderRadius: BorderRadius.circular(5),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const Icon(
                                Icons.star,
                                color: Color(0xFFFFD54F),
                                size: 10.5,
                              ),
                              const SizedBox(width: 2),
                              Text(
                                game.averageRating.toStringAsFixed(1),
                                style: const TextStyle(
                                  color: Color(0xFFE4CBBF),
                                  fontSize: 10,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      Align(
                        alignment: Alignment.bottomCenter,
                        child: Container(
                          width: double.infinity,
                          padding: const EdgeInsets.symmetric(
                            vertical: 6,
                            horizontal: 6,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.black.withValues(alpha: 0.52),
                            borderRadius: const BorderRadius.vertical(
                              bottom: Radius.circular(8),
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
                              fontSize: _posterTitleFontSize(game.posterTitle),
                              letterSpacing: 0.6,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 6),
              Text(
                game.title,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  color: theme.primaryText,
                  fontSize: 12.5,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                '${game.year} · ${game.company}',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  color: theme.secondaryText,
                  fontSize: 10.5,
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildFriendsReviewsList(AppThemePalette theme) {
    final bool isTr = appLanguageNotifier.value == AppLanguage.tr;

    return ListView.separated(
      physics: const BouncingScrollPhysics(),
      padding: const EdgeInsets.all(12),
      itemCount: friendFeedReviews.length,
      separatorBuilder: (_, _) => Divider(
        color: theme.surface.withValues(alpha: 0.45),
        height: 22,
        thickness: 0.7,
      ),
      itemBuilder: (context, index) {
        final item = friendFeedReviews[index];
        final game = item.game;
        return InkWell(
          borderRadius: BorderRadius.circular(8),
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => GameDetailScreen(game: game),
              ),
            );
          },
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 2.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      width: 26,
                      height: 26,
                      decoration: BoxDecoration(
                        color: item.avatarColor,
                        shape: BoxShape.circle,
                      ),
                      alignment: Alignment.center,
                      child: Text(
                        item.friendName[0].toUpperCase(),
                        style: const TextStyle(
                          color: Color(0xFF1A1A1A),
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Row(
                        children: [
                          Flexible(
                            child: Text(
                              item.friendName,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                color: theme.primaryText,
                                fontSize: 12.5,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                          const SizedBox(width: 6),
                          Text(
                            isTr ? item.timeAgoTr : item.timeAgoEn,
                            style: TextStyle(
                              color: theme.secondaryText,
                              fontSize: 10.5,
                            ),
                          ),
                        ],
                      ),
                    ),
                    _buildStarRow(
                      rating: item.rating,
                      size: 13,
                      color: theme.starColor,
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildGamePosterCard(
                      context: context,
                      game: game,
                      width: 66,
                      height: 94,
                      fontSize: 7.5,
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
                                  game.title,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                    color: theme.primaryText,
                                    fontSize: 13,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 6),
                              Text(
                                game.year,
                                style: TextStyle(
                                  color: theme.secondaryText,
                                  fontSize: 11,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 5),
                          Text(
                            item.comment,
                            maxLines: 4,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              color: theme.primaryText,
                              fontSize: 11.5,
                              height: 1.4,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

// 5. EKRAN: SEARCH
class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _query = '';

  final List<GameInfo> _recentlySearchedGames = [
    baldursGate3Game,
    eldenRingGame,
    redDead2Game,
    sekiroGame,
    cyberpunkGame,
    hollowKnightGame,
    witcher3Game,
    godOfWarGame,
    blackMythWukongGame,
    hadesGame,
  ];

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _openGameDetail(GameInfo game) {
    setState(() {
      _recentlySearchedGames.removeWhere((g) => g.title == game.title);
      _recentlySearchedGames.insert(0, game);
    });
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => GameDetailScreen(game: game),
      ),
    );
  }

  int _getSearchPriority(GameInfo game, String query) {
    final title = game.title.toLowerCase();
    final company = game.company.toLowerCase();
    final publisher = game.publisher.toLowerCase();
    final genreStr = game.genres.join(' ').toLowerCase();
    final year = game.year.toLowerCase();

    final titleWords = title.split(RegExp(r"[\s:\-']+"));
    final companyWords = company.split(RegExp(r"[\s:\-']+"));

    if (title == query) return 0;
    if (title.startsWith(query)) return 1;
    if (titleWords.any((w) => w.startsWith(query))) return 2;
    if (title.contains(query)) return 3;

    if (company == query || publisher == query) return 4;
    if (company.startsWith(query) || publisher.startsWith(query)) return 5;
    if (companyWords.any((w) => w.startsWith(query))) return 6;
    if (company.contains(query) || publisher.contains(query)) return 7;

    if (genreStr.contains(query)) return 8;

    if (year.startsWith(query)) return 9;
    if (year.contains(query)) return 10;

    return -1;
  }

  List<GameInfo> _searchAndRankGames(List<GameInfo> source, String query) {
    final scored = <({GameInfo game, int priority})>[];
    for (final game in source) {
      final priority = _getSearchPriority(game, query);
      if (priority >= 0) {
        scored.add((game: game, priority: priority));
      }
    }
    scored.sort((a, b) {
      final priorityCompare = a.priority.compareTo(b.priority);
      if (priorityCompare != 0) return priorityCompare;
      return a.game.title.compareTo(b.game.title);
    });
    return scored.map((entry) => entry.game).toList();
  }

  @override
  Widget build(BuildContext context) {
    return AppThemeLangBuilder(
      builder: (context, theme, _) {
        return ValueListenableBuilder<MetacriticDatasetState>(
          valueListenable: MetacriticRepository.instance.state,
          builder: (context, datasetState, _) {
            final trimmed = _query.trim().toLowerCase();
            final List<GameInfo> displayedGames = trimmed.isEmpty
                ? _recentlySearchedGames
                : _searchAndRankGames(datasetState.games, trimmed);

            return SafeArea(
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 412),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 24.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 20),
                        Container(
                          height: 44,
                          decoration: BoxDecoration(
                            color: theme.surface,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: TextField(
                            controller: _searchController,
                            onChanged: (value) =>
                                setState(() => _query = value),
                            style: TextStyle(
                              color: theme.primaryText,
                              fontSize: 14,
                            ),
                            decoration: InputDecoration(
                              prefixIcon: Icon(
                                Icons.search,
                                color: theme.secondaryText,
                                size: 20,
                              ),
                              suffixIcon: _query.isNotEmpty
                                  ? IconButton(
                                      icon: Icon(
                                        Icons.close,
                                        color: theme.secondaryText,
                                        size: 18,
                                      ),
                                      onPressed: () {
                                        _searchController.clear();
                                        setState(() => _query = '');
                                      },
                                    )
                                  : null,
                              hintText: tr(
                                'Search ${datasetState.games.length} games...',
                                '${datasetState.games.length} oyun içinde ara...',
                              ),
                              hintStyle: TextStyle(
                                color: theme.secondaryText,
                                fontSize: 13.5,
                              ),
                              border: InputBorder.none,
                              contentPadding:
                                  const EdgeInsets.symmetric(vertical: 11),
                            ),
                          ),
                        ),
                        const SizedBox(height: 18),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              trimmed.isEmpty
                                  ? tr('Recently searched', 'Son arananlar')
                                  : '${tr('Results', 'Sonuçlar')} (${displayedGames.length})',
                              style: TextStyle(
                                color: theme.secondaryText,
                                fontSize: 13,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            if (datasetState.isLoading)
                              Text(
                                tr(
                                  'Loading 500 games...',
                                  '500 oyun yükleniyor...',
                                ),
                                style: TextStyle(
                                  color: theme.secondaryText,
                                  fontSize: 11,
                                ),
                              ),
                          ],
                        ),
                        const SizedBox(height: 10),
                        Expanded(
                          child: Container(
                            margin: const EdgeInsets.only(bottom: 14),
                            decoration: BoxDecoration(
                              color: theme.surface.withValues(alpha: 0.2),
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(
                                color: theme.surface.withValues(alpha: 0.5),
                                width: 0.8,
                              ),
                            ),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(12),
                              child: displayedGames.isEmpty
                                  ? Center(
                                      child: Text(
                                        tr(
                                          'No matching games found.',
                                          'Eşleşen oyun bulunamadı.',
                                        ),
                                        style: TextStyle(
                                          color: theme.secondaryText,
                                          fontSize: 12.5,
                                        ),
                                      ),
                                    )
                                  : ListView.separated(
                                      physics: const BouncingScrollPhysics(),
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 12,
                                        vertical: 10,
                                      ),
                                      itemCount: displayedGames.length,
                                      separatorBuilder: (_, _) => Divider(
                                        color:
                                            theme.surface.withValues(alpha: 0.4),
                                        height: 14,
                                        thickness: 0.6,
                                      ),
                                      itemBuilder: (context, index) {
                                        final game = displayedGames[index];
                                        return _buildSearchGameRow(theme, game);
                                      },
                                    ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            );
          },
        );
      },
    );
  }

  Widget _buildSearchGameRow(AppThemePalette theme, GameInfo game) {
    return InkWell(
      borderRadius: BorderRadius.circular(8),
      onTap: () => _openGameDetail(game),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 4.0, horizontal: 2.0),
        child: Row(
          children: [
            Container(
              width: 52,
              height: 74,
              decoration: BoxDecoration(
                gradient: game.posterGradient,
                borderRadius: BorderRadius.circular(5),
              ),
              child: Stack(
                children: [
                  if (game.emblemIcon != null)
                    Center(
                      child: Padding(
                        padding: const EdgeInsets.only(bottom: 12.0),
                        child: Icon(
                          game.emblemIcon,
                          size: 22,
                          color: Colors.white.withValues(alpha: 0.25),
                        ),
                      ),
                    ),
                  Align(
                    alignment: Alignment.bottomCenter,
                    child: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(
                        vertical: 3,
                        horizontal: 2,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.black.withValues(alpha: 0.55),
                        borderRadius: const BorderRadius.vertical(
                          bottom: Radius.circular(5),
                        ),
                      ),
                      child: Text(
                        game.posterTitle,
                        textAlign: TextAlign.center,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: Color(0xFFFFD54F),
                          fontWeight: FontWeight.w900,
                          fontSize: 6.5,
                          letterSpacing: 0.3,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    game.title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      color: theme.primaryText,
                      fontSize: 13.5,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '${game.year} · ${game.company}',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      color: theme.secondaryText,
                      fontSize: 11.5,
                    ),
                  ),
                  const SizedBox(height: 5),
                  Row(
                    children: [
                      Icon(
                        Icons.star,
                        color: theme.starColor,
                        size: 13,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        game.averageRating.toStringAsFixed(1),
                        style: TextStyle(
                          color: theme.primaryText,
                          fontSize: 11.5,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      if (game.metascore != null) ...[
                        const SizedBox(width: 10),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 5,
                            vertical: 1,
                          ),
                          decoration: BoxDecoration(
                            color: const Color(0xFF16A34A)
                                .withValues(alpha: 0.25),
                            borderRadius: BorderRadius.circular(4),
                            border: Border.all(
                              color: const Color(0xFF4ADE80)
                                  .withValues(alpha: 0.55),
                              width: 0.6,
                            ),
                          ),
                          child: Text(
                            'Metascore ${game.metascore}',
                            style: TextStyle(
                              color: theme.primaryText,
                              fontSize: 9.5,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ],
                    ],
                  ),
                ],
              ),
            ),
            Icon(
              Icons.chevron_right,
              color: theme.secondaryText,
              size: 20,
            ),
          ],
        ),
      ),
    );
  }
}

// 6. EKRAN: GAME DETAIL
class GameDetailScreen extends StatelessWidget {
  final GameInfo game;

  const GameDetailScreen({super.key, this.game = fortniteGame});

  @override
  Widget build(BuildContext context) {
    return AppThemeLangBuilder(
      builder: (context, theme, _) {
        final bannerColors = [
          game.bannerColors[0],
          game.bannerColors[1],
          theme.scaffoldBg,
        ];

        return Scaffold(
          backgroundColor: theme.scaffoldBg,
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
                            colors: bannerColors,
                          ),
                        ),
                        child: SafeArea(
                          child: Align(
                            alignment: Alignment.topLeft,
                            child: Padding(
                              padding:
                                  const EdgeInsets.only(left: 8.0, top: 4.0),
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
                                    crossAxisAlignment:
                                        WrapCrossAlignment.center,
                                    spacing: 8,
                                    runSpacing: 2,
                                    children: [
                                      Text(
                                        game.title,
                                        style: TextStyle(
                                          color: theme.primaryText,
                                          fontSize: 22,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                      Row(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          Icon(
                                            Icons.star,
                                            color: theme.starColor,
                                            size: 16,
                                          ),
                                          const SizedBox(width: 3),
                                          Text(
                                            game.averageRating
                                                .toStringAsFixed(1),
                                            style: TextStyle(
                                              color: theme.primaryText,
                                              fontSize: 13.5,
                                              fontWeight: FontWeight.w600,
                                            ),
                                          ),
                                        ],
                                      ),
                                      if (game.metascore != null)
                                        Container(
                                          padding: const EdgeInsets.symmetric(
                                            horizontal: 6,
                                            vertical: 2,
                                          ),
                                          decoration: BoxDecoration(
                                            color: const Color(0xFF16A34A)
                                                .withValues(alpha: 0.25),
                                            borderRadius:
                                                BorderRadius.circular(5),
                                            border: Border.all(
                                              color: const Color(0xFF4ADE80)
                                                  .withValues(alpha: 0.6),
                                              width: 0.8,
                                            ),
                                          ),
                                          child: Text(
                                            'MC ${game.metascore}',
                                            style: TextStyle(
                                              color: theme.primaryText,
                                              fontSize: 10.5,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                        ),
                                    ],
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    '${game.year} · ${game.company}',
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: TextStyle(
                                      color: theme.secondaryText,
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
                                    color: Colors.black.withValues(alpha: 0.45),
                                    blurRadius: 8,
                                    offset: const Offset(0, 4),
                                  ),
                                ],
                              ),
                              child: Stack(
                                children: [
                                  if (game.emblemIcon != null)
                                    Center(
                                      child: Padding(
                                        padding:
                                            const EdgeInsets.only(bottom: 14.0),
                                        child: Icon(
                                          game.emblemIcon,
                                          size: 34,
                                          color: Colors.white
                                              .withValues(alpha: 0.25),
                                        ),
                                      ),
                                    ),
                                  Align(
                                    alignment: Alignment.bottomCenter,
                                    child: Container(
                                      width: double.infinity,
                                      padding: const EdgeInsets.symmetric(
                                        vertical: 4,
                                        horizontal: 2,
                                      ),
                                      color:
                                          Colors.black.withValues(alpha: 0.55),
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
                                ],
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
                          Text(
                            tr('Game Details', 'Oyun Detayları'),
                            style: TextStyle(
                              color: theme.primaryText,
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            game.description,
                            maxLines: 4,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              color: theme.secondaryText,
                              fontSize: 12,
                              height: 1.4,
                            ),
                          ),
                          if (game.genres.isNotEmpty ||
                              game.platforms.isNotEmpty) ...[
                            const SizedBox(height: 8),
                            Wrap(
                              spacing: 6,
                              runSpacing: 4,
                              children: [
                                ...game.genres.take(3).map(
                                      (g) => _buildMetaTag(theme, g),
                                    ),
                                ...game.platforms.take(3).map(
                                      (p) => _buildMetaTag(theme, p),
                                    ),
                              ],
                            ),
                          ],
                          const SizedBox(height: 14),
                          Center(
                            child: SizedBox(
                              height: 36,
                              child: ElevatedButton(
                                onPressed: () {
                                  UserReviewEntry? existing;
                                  for (final item
                                      in userReviewsNotifier.value) {
                                    if (item.game.title == game.title) {
                                      existing = item;
                                      break;
                                    }
                                  }
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) => LogScreen(
                                        game: game,
                                        existingReview: existing,
                                      ),
                                    ),
                                  );
                                },
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: theme.surface,
                                  foregroundColor: theme.primaryText,
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 32,
                                  ),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  elevation: 0,
                                ),
                                child: Text(
                                  tr('Rate or log', 'Puanla veya kaydet'),
                                  style: const TextStyle(fontSize: 12.5),
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(height: 16),
                          Text(
                            tr('User Reviews', 'Kullanıcı Yorumları'),
                            style: TextStyle(
                              color: theme.primaryText,
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 10),
                          Expanded(
                            child: Container(
                              margin: const EdgeInsets.only(bottom: 14),
                              decoration: BoxDecoration(
                                color: theme.surface.withValues(alpha: 0.2),
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(
                                  color: theme.surface.withValues(alpha: 0.5),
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
                                          theme: theme,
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
      },
    );
  }

  Widget _buildMetaTag(AppThemePalette theme, String label) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: theme.surface.withValues(alpha: 0.35),
        borderRadius: BorderRadius.circular(6),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: theme.primaryText,
          fontSize: 10,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }

  Widget _buildReviewItem({
    required AppThemePalette theme,
    required String username,
    required double rating,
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
            decoration: BoxDecoration(
              color: theme.secondaryText.withValues(alpha: 0.45),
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
                        style: TextStyle(
                          color: theme.primaryText,
                          fontSize: 12.5,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    _buildStarRow(
                      rating: rating,
                      size: 13,
                      color: theme.starColor,
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  comment,
                  style: TextStyle(
                    color: theme.secondaryText,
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

// 7. EKRAN: LOG / EDIT REVIEW SCREEN
class LogScreen extends StatefulWidget {
  final GameInfo game;
  final UserReviewEntry? existingReview;

  const LogScreen({
    super.key,
    this.game = fortniteGame,
    this.existingReview,
  });

  @override
  State<LogScreen> createState() => _LogScreenState();
}

class _LogScreenState extends State<LogScreen> {
  late bool _isPlayed;
  late bool _isLiked;
  late bool _isWishlist;
  late double _selectedRating;
  late final TextEditingController _reviewController;

  @override
  void initState() {
    super.initState();
    final existing = widget.existingReview;
    final lib = userLibraryNotifier.value;
    _isPlayed = existing?.isPlayed ?? lib.isPlayed(widget.game);
    _isLiked = existing?.isLiked ?? lib.isLiked(widget.game);
    _isWishlist = existing?.isWishlist ?? lib.isWishlist(widget.game);
    if (_isWishlist) {
      _isPlayed = false;
    }
    _selectedRating = existing?.rating ?? 0.0;
    _reviewController = TextEditingController(text: existing?.comment ?? '');
  }

  @override
  void dispose() {
    _reviewController.dispose();
    super.dispose();
  }

  void _saveLog() {
    updateGameLibraryStatus(
      game: widget.game,
      isPlayed: _isPlayed,
      isLiked: _isLiked,
      isWishlist: _isWishlist,
    );

    final trimmedComment = _reviewController.text.trim();
    if (_selectedRating > 0.0 || trimmedComment.isNotEmpty) {
      final updatedEntry = UserReviewEntry(
        game: widget.game,
        rating: _selectedRating > 0.0 ? _selectedRating : 5.0,
        comment: trimmedComment.isNotEmpty
            ? trimmedComment
            : 'Logged ${widget.game.title}.',
        isPlayed: _isPlayed,
        isLiked: _isLiked,
        isWishlist: _isWishlist,
      );

      final currentList = List<UserReviewEntry>.from(userReviewsNotifier.value);
      final existingIndex = currentList.indexWhere(
        (entry) => entry.game.title == widget.game.title,
      );
      if (existingIndex != -1) {
        currentList[existingIndex] = updatedEntry;
      } else {
        currentList.insert(0, updatedEntry);
      }
      userReviewsNotifier.value = currentList;
    }
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return AppThemeLangBuilder(
      builder: (context, theme, _) {
        final game = widget.game;
        final bool isEditing = widget.existingReview != null;
        final bannerColors = [
          game.bannerColors[0],
          game.bannerColors[1],
          theme.scaffoldBg,
        ];

        return Scaffold(
          backgroundColor: theme.scaffoldBg,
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
                            colors: bannerColors,
                          ),
                        ),
                        child: SafeArea(
                          child: Align(
                            alignment: Alignment.topLeft,
                            child: Padding(
                              padding:
                                  const EdgeInsets.only(left: 8.0, top: 4.0),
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
                                    style: TextStyle(
                                      color: theme.primaryText,
                                      fontSize: 24,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    '${game.year} · ${game.company}',
                                    style: TextStyle(
                                      color: theme.secondaryText,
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
                                    color: Colors.black.withValues(alpha: 0.45),
                                    blurRadius: 8,
                                    offset: const Offset(0, 4),
                                  ),
                                ],
                              ),
                              child: Stack(
                                children: [
                                  if (game.emblemIcon != null)
                                    Center(
                                      child: Padding(
                                        padding:
                                            const EdgeInsets.only(bottom: 14.0),
                                        child: Icon(
                                          game.emblemIcon,
                                          size: 34,
                                          color: Colors.white
                                              .withValues(alpha: 0.25),
                                        ),
                                      ),
                                    ),
                                  Align(
                                    alignment: Alignment.bottomCenter,
                                    child: Container(
                                      width: double.infinity,
                                      padding: const EdgeInsets.symmetric(
                                        vertical: 4,
                                        horizontal: 2,
                                      ),
                                      color:
                                          Colors.black.withValues(alpha: 0.55),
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
                                ],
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
                          theme: theme,
                          icon: _isPlayed
                              ? Icons.sports_esports
                              : Icons.sports_esports_outlined,
                          label: tr('Played', 'Oynandı'),
                          isActive: _isPlayed,
                          activeColor: const Color(0xFF4CAF50),
                          onTap: () => setState(() {
                            _isPlayed = !_isPlayed;
                            if (_isPlayed) {
                              _isWishlist = false;
                            }
                          }),
                        ),
                        _buildActionIcon(
                          theme: theme,
                          icon:
                              _isLiked ? Icons.favorite : Icons.favorite_border,
                          label: tr('Like', 'Beğen'),
                          isActive: _isLiked,
                          activeColor: const Color(0xFFFF6B35),
                          onTap: () => setState(() => _isLiked = !_isLiked),
                        ),
                        _buildActionIcon(
                          theme: theme,
                          icon: _isWishlist
                              ? Icons.check_circle
                              : Icons.add_circle_outline,
                          label: tr('Wishlist', 'İstek Listesi'),
                          isActive: _isWishlist,
                          activeColor: const Color(0xFF3B82F6),
                          onTap: () => setState(() {
                            _isWishlist = !_isWishlist;
                            if (_isWishlist) {
                              _isPlayed = false;
                            }
                          }),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 18),
                  Divider(
                    color: theme.surface,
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
                        starColor = theme.starColor;
                      } else if (_selectedRating >= halfValue) {
                        starIcon = Icons.star_half;
                        starColor = theme.starColor;
                      } else {
                        starIcon = Icons.star_border;
                        starColor = theme.primaryText;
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
                              _selectedRating =
                                  (_selectedRating == targetRating)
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
                    _selectedRating == 0.0
                        ? tr('Rate', 'Puanla')
                        : '$_selectedRating / 5',
                    style: TextStyle(color: theme.secondaryText, fontSize: 11),
                  ),
                  const SizedBox(height: 14),
                  Divider(
                    color: theme.surface,
                    thickness: 0.6,
                    indent: 24,
                    endIndent: 24,
                  ),
                  const SizedBox(height: 12),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 24.0),
                    child: TextField(
                      controller: _reviewController,
                      maxLines: 4,
                      style: TextStyle(color: theme.primaryText, fontSize: 13),
                      decoration: InputDecoration(
                        hintText: tr('Add review...', 'Yorum ekle...'),
                        hintStyle: TextStyle(
                          color: theme.secondaryText,
                          fontSize: 12.5,
                        ),
                        border: InputBorder.none,
                      ),
                    ),
                  ),
                  const Spacer(flex: 1),
                  _buildSubmitButton(
                    isEditing ? tr('Save', 'Kaydet') : tr('Submit', 'Gönder'),
                    _saveLog,
                  ),
                  const Spacer(flex: 2),
                ],
              ),
            ),
          ),
          bottomNavigationBar:
              _buildSubScreenBottomNav(context, isEditing ? 2 : 0),
        );
      },
    );
  }

  Widget _buildActionIcon({
    required AppThemePalette theme,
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
            color: isActive ? activeColor : theme.primaryText,
          ),
          const SizedBox(height: 6),
          Text(
            label,
            style: TextStyle(
              color: isActive ? activeColor : theme.secondaryText,
              fontSize: 11,
            ),
          ),
        ],
      ),
    );
  }
}

// 8. EKRAN: PROFILE
class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AppThemeLangBuilder(
      builder: (context, theme, _) {
        return SafeArea(
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 412),
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(top: 12.0, right: 16.0),
                      child: Align(
                        alignment: Alignment.topRight,
                        child: IconButton(
                          tooltip: tr('Edit Profile', 'Profili Düzenle'),
                          icon: Icon(
                            Icons.edit_outlined,
                            color: theme.primaryText,
                            size: 22,
                          ),
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => const EditProfileScreen(),
                              ),
                            );
                          },
                        ),
                      ),
                    ),
                    ValueListenableBuilder<UserProfileData>(
                      valueListenable: userProfileNotifier,
                      builder: (context, profile, _) {
                        return ValueListenableBuilder<List<UserReviewEntry>>(
                          valueListenable: userReviewsNotifier,
                          builder: (context, reviews, _) {
                            return ValueListenableBuilder<UserLibraryState>(
                              valueListenable: userLibraryNotifier,
                              builder: (context, library, _) {
                                final int totalGamesCount =
                                    113 + library.playedGames.length;
                                final int totalReviewsCount =
                                    51 + reviews.length;
                                return Center(
                                  child: Padding(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 24.0,
                                    ),
                                    child: Column(
                                      children: [
                                        Container(
                                          width: 112,
                                          height: 112,
                                          decoration: BoxDecoration(
                                            color: profile.avatarColor,
                                            shape: BoxShape.circle,
                                          ),
                                          child: profile.avatarIcon != null
                                              ? Icon(
                                                  profile.avatarIcon,
                                                  size: 52,
                                                  color:
                                                      const Color(0xFF2C0016),
                                                )
                                              : null,
                                        ),
                                        const SizedBox(height: 16),
                                        Text(
                                          profile.username,
                                          style: TextStyle(
                                            color: theme.primaryText,
                                            fontSize: 18,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                        const SizedBox(height: 6),
                                        Text(
                                          profile.bio,
                                          textAlign: TextAlign.center,
                                          style: TextStyle(
                                            color: theme.secondaryText,
                                            fontSize: 11.5,
                                          ),
                                        ),
                                        const SizedBox(height: 18),
                                        Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.center,
                                          children: [
                                            _buildStatChip(
                                              theme,
                                              '$totalGamesCount ${tr('games', 'oyun')}',
                                            ),
                                            const SizedBox(width: 24),
                                            _buildStatChip(
                                              theme,
                                              '$totalReviewsCount ${tr('reviews', 'inceleme')}',
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ),
                                );
                              },
                            );
                          },
                        );
                      },
                    ),
                    const SizedBox(height: 36),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 24.0),
                      child: Text(
                        tr('Favorite games', 'Favori oyunlar'),
                        style: TextStyle(
                          color: theme.secondaryText,
                          fontSize: 13,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),
                    ValueListenableBuilder<UserLibraryState>(
                      valueListenable: userLibraryNotifier,
                      builder: (context, library, _) {
                        return SizedBox(
                          height: 165,
                          child: ListView.separated(
                            scrollDirection: Axis.horizontal,
                            physics: const BouncingScrollPhysics(),
                            padding:
                                const EdgeInsets.symmetric(horizontal: 24.0),
                            itemCount: library.favoriteGames.length,
                            separatorBuilder: (_, _) =>
                                const SizedBox(width: 12),
                            itemBuilder: (context, index) {
                              final game = library.favoriteGames[index];
                              return _buildGamePosterCard(
                                context: context,
                                game: game,
                                fontSize:
                                    _posterTitleFontSize(game.posterTitle),
                              );
                            },
                          ),
                        );
                      },
                    ),
                    const SizedBox(height: 32),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 24.0),
                      child: Text(
                        tr('Played recently', 'Son oynananlar'),
                        style: TextStyle(
                          color: theme.secondaryText,
                          fontSize: 13,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),
                    ValueListenableBuilder<UserLibraryState>(
                      valueListenable: userLibraryNotifier,
                      builder: (context, library, _) {
                        final recentWithoutWishlist = library
                            .playedRecentlyGames
                            .where((game) => !library.isWishlist(game))
                            .toList();
                        return SizedBox(
                          height: 165,
                          child: ListView.separated(
                            scrollDirection: Axis.horizontal,
                            physics: const BouncingScrollPhysics(),
                            padding:
                                const EdgeInsets.symmetric(horizontal: 24.0),
                            itemCount: recentWithoutWishlist.length,
                            separatorBuilder: (_, _) =>
                                const SizedBox(width: 12),
                            itemBuilder: (context, index) {
                              final game = recentWithoutWishlist[index];
                              return _buildGamePosterCard(
                                context: context,
                                game: game,
                                fontSize:
                                    _posterTitleFontSize(game.posterTitle),
                              );
                            },
                          ),
                        );
                      },
                    ),
                    const SizedBox(height: 44),
                    Divider(
                      color: theme.secondaryText,
                      thickness: 0.5,
                      height: 1,
                    ),
                    _buildMenuRow(theme, tr('My Games', 'Oyunlarım'), () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const MyGamesScreen(),
                        ),
                      );
                    }),
                    Divider(
                      color: theme.secondaryText,
                      thickness: 0.5,
                      height: 1,
                    ),
                    _buildMenuRow(theme, tr('Followers', 'Takipçiler'), () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const FollowersScreen(),
                        ),
                      );
                    }),
                    Divider(
                      color: theme.secondaryText,
                      thickness: 0.5,
                      height: 1,
                    ),
                    _buildMenuRow(
                      theme,
                      tr('Following', 'Takip Edilenler'),
                      () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const FollowingScreen(),
                          ),
                        );
                      },
                    ),
                    Divider(
                      color: theme.secondaryText,
                      thickness: 0.5,
                      height: 1,
                    ),
                    _buildMenuRow(theme, tr('Reviews', 'İncelemeler'), () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const ReviewsScreen(),
                        ),
                      );
                    }),
                    Divider(
                      color: theme.secondaryText,
                      thickness: 0.5,
                      height: 1,
                    ),
                    _buildMenuRow(
                      theme,
                      tr('App Settings', 'Uygulama Ayarları'),
                      () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const AppSettingsScreen(),
                          ),
                        );
                      },
                    ),
                    Divider(
                      color: theme.secondaryText,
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
      },
    );
  }

  Widget _buildStatChip(AppThemePalette theme, String label) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
      decoration: BoxDecoration(
        color: theme.surface,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: theme.primaryText,
          fontSize: 11.5,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }

  Widget _buildMenuRow(
    AppThemePalette theme,
    String title,
    VoidCallback onTap,
  ) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 15.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              title,
              style: TextStyle(color: theme.secondaryText, fontSize: 13.5),
            ),
            Icon(Icons.chevron_right, color: theme.secondaryText, size: 20),
          ],
        ),
      ),
    );
  }
}

// UYGULAMA AYARLARI EKRANI
class AppSettingsScreen extends StatelessWidget {
  const AppSettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AppThemeLangBuilder(
      builder: (context, theme, currentLang) {
        return Scaffold(
          backgroundColor: theme.scaffoldBg,
          resizeToAvoidBottomInset: false,
          body: SafeArea(
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 412),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 20),
                    Stack(
                      alignment: Alignment.center,
                      children: [
                        Align(
                          alignment: Alignment.centerLeft,
                          child: Padding(
                            padding: const EdgeInsets.only(left: 12.0),
                            child: IconButton(
                              icon: Icon(
                                Icons.arrow_back_ios_new,
                                color: theme.primaryText,
                                size: 18,
                              ),
                              onPressed: () => Navigator.pop(context),
                            ),
                          ),
                        ),
                        Text(
                          tr('App Settings', 'Uygulama Ayarları'),
                          style: TextStyle(
                            color: theme.primaryText,
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 28),
                    Expanded(
                      child: SingleChildScrollView(
                        physics: const BouncingScrollPhysics(),
                        padding: const EdgeInsets.symmetric(horizontal: 24.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              tr(
                                'Theme & Color Palette',
                                'Tema ve Renk Paleti',
                              ),
                              style: TextStyle(
                                color: theme.secondaryText,
                                fontSize: 13,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            const SizedBox(height: 12),
                            ...allAppThemes.map((palette) {
                              final bool isSelected = palette.id == theme.id;
                              return Padding(
                                padding: const EdgeInsets.only(bottom: 10.0),
                                child: AnimatedContainer(
                                  duration:
                                      const Duration(milliseconds: 180),
                                  decoration: BoxDecoration(
                                    color: isSelected
                                        ? theme.surface
                                        : theme.surface
                                            .withValues(alpha: 0.22),
                                    borderRadius: BorderRadius.circular(12),
                                    border: Border.all(
                                      color: isSelected
                                          ? theme.primaryText
                                          : theme.surface
                                              .withValues(alpha: 0.45),
                                      width: isSelected ? 1.5 : 0.8,
                                    ),
                                  ),
                                  child: Material(
                                    color: Colors.transparent,
                                    child: InkWell(
                                      borderRadius: BorderRadius.circular(12),
                                      mouseCursor: SystemMouseCursors.click,
                                      hoverColor: theme.primaryText
                                          .withValues(alpha: 0.12),
                                      splashColor: theme.primaryText
                                          .withValues(alpha: 0.18),
                                      onTap: () {
                                        appThemeNotifier.value = palette;
                                      },
                                      child: Padding(
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 14,
                                          vertical: 12,
                                        ),
                                        child: Row(
                                          children: [
                                            _buildPalettePreview(palette),
                                            const SizedBox(width: 14),
                                            Expanded(
                                              child: Text(
                                                palette.displayName,
                                                style: TextStyle(
                                                  color: theme.primaryText,
                                                  fontSize: 13.5,
                                                  fontWeight: isSelected
                                                      ? FontWeight.bold
                                                      : FontWeight.w500,
                                                ),
                                              ),
                                            ),
                                            Icon(
                                              isSelected
                                                  ? Icons.check_circle
                                                  : Icons
                                                      .radio_button_unchecked,
                                              color: isSelected
                                                  ? theme.starColor
                                                  : theme.secondaryText,
                                              size: 20,
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              );
                            }),
                            const SizedBox(height: 22),
                            Text(
                              tr('Language', 'Uygulama Dili'),
                              style: TextStyle(
                                color: theme.secondaryText,
                                fontSize: 13,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            const SizedBox(height: 12),
                            Row(
                              children: [
                                Expanded(
                                  child: _buildLanguageOption(
                                    theme: theme,
                                    label: 'English',
                                    isSelected: currentLang == AppLanguage.en,
                                    onTap: () {
                                      appLanguageNotifier.value =
                                          AppLanguage.en;
                                    },
                                  ),
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: _buildLanguageOption(
                                    theme: theme,
                                    label: 'Türkçe',
                                    isSelected: currentLang == AppLanguage.tr,
                                    onTap: () {
                                      appLanguageNotifier.value =
                                          AppLanguage.tr;
                                    },
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 26),
                            ValueListenableBuilder<AuthAccount?>(
                              valueListenable: currentUserNotifier,
                              builder: (context, account, _) {
                                if (account == null) {
                                  return const SizedBox.shrink();
                                }
                                return Container(
                                  margin: const EdgeInsets.only(bottom: 14),
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 14,
                                    vertical: 11,
                                  ),
                                  decoration: BoxDecoration(
                                    color: theme.surface.withValues(alpha: 0.2),
                                    borderRadius: BorderRadius.circular(10),
                                    border: Border.all(
                                      color:
                                          theme.surface.withValues(alpha: 0.45),
                                      width: 0.8,
                                    ),
                                  ),
                                  child: Row(
                                    children: [
                                      Icon(
                                        Icons.verified_user_outlined,
                                        color: theme.primaryText,
                                        size: 18,
                                      ),
                                      const SizedBox(width: 10),
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              account.username,
                                              style: TextStyle(
                                                color: theme.primaryText,
                                                fontSize: 12.5,
                                                fontWeight: FontWeight.bold,
                                              ),
                                            ),
                                            const SizedBox(height: 2),
                                            Text(
                                              account.email,
                                              style: TextStyle(
                                                color: theme.secondaryText,
                                                fontSize: 11,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                );
                              },
                            ),
                            SizedBox(
                              width: double.infinity,
                              height: 44,
                              child: ElevatedButton.icon(
                                onPressed: () {
                                  currentUserNotifier.value = null;
                                  mainTabNotifier.value = 0;
                                  Navigator.pushAndRemoveUntil(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) =>
                                          const LoginScreen(),
                                    ),
                                    (route) => false,
                                  );
                                },
                                icon: const Icon(Icons.logout, size: 18),
                                label: Text(
                                  tr('Log Out', 'Çıkış Yap'),
                                  style: const TextStyle(
                                    fontSize: 13.5,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: const Color(0xFFB91C1C),
                                  foregroundColor: Colors.white,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  elevation: 0,
                                ),
                              ),
                            ),
                            const SizedBox(height: 24),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          bottomNavigationBar: _buildSubScreenBottomNav(context, 2),
        );
      },
    );
  }

  Widget _buildPalettePreview(AppThemePalette palette) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        _buildColorDot(palette.scaffoldBg),
        const SizedBox(width: 4),
        _buildColorDot(palette.surface),
        const SizedBox(width: 4),
        _buildColorDot(palette.primaryText),
      ],
    );
  }

  Widget _buildColorDot(Color color) {
    return Container(
      width: 16,
      height: 16,
      decoration: BoxDecoration(
        color: color,
        shape: BoxShape.circle,
        border: Border.all(
          color: Colors.black.withValues(alpha: 0.25),
          width: 0.8,
        ),
      ),
    );
  }

  Widget _buildLanguageOption({
    required AppThemePalette theme,
    required String label,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 180),
      height: 44,
      decoration: BoxDecoration(
        color: isSelected
            ? theme.surface
            : theme.surface.withValues(alpha: 0.22),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(
          color: isSelected
              ? theme.primaryText
              : theme.surface.withValues(alpha: 0.45),
          width: isSelected ? 1.5 : 0.8,
        ),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(10),
          mouseCursor: SystemMouseCursors.click,
          hoverColor: theme.primaryText.withValues(alpha: 0.12),
          splashColor: theme.primaryText.withValues(alpha: 0.18),
          onTap: onTap,
          child: Center(
            child: Text(
              label,
              style: TextStyle(
                color: isSelected ? theme.primaryText : theme.secondaryText,
                fontSize: 13,
                fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// PROFİL DÜZENLEME EKRANI
class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({super.key});

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  late final TextEditingController _usernameController;
  late final TextEditingController _bioController;
  late Color _selectedColor;
  IconData? _selectedIcon;

  static const List<({Color color, IconData? icon})> _avatarPresets = [
    (color: Color(0xFFD9D9D9), icon: null),
    (color: Color(0xFFE4CBBF), icon: Icons.sports_esports),
    (color: Color(0xFF64B5F6), icon: Icons.shield_outlined),
    (color: Color(0xFFFFD54F), icon: Icons.local_fire_department_outlined),
    (color: Color(0xFF81C784), icon: Icons.auto_awesome_outlined),
  ];

  @override
  void initState() {
    super.initState();
    final current = userProfileNotifier.value;
    _usernameController = TextEditingController(text: current.username);
    _bioController = TextEditingController(text: current.bio);
    _selectedColor = current.avatarColor;
    _selectedIcon = current.avatarIcon;
  }

  @override
  void dispose() {
    _usernameController.dispose();
    _bioController.dispose();
    super.dispose();
  }

  void _saveProfile() {
    final newUsername = _usernameController.text.trim();
    final newBio = _bioController.text.trim();
    final resolvedUsername = newUsername.isNotEmpty ? newUsername : 'username';

    final updatedProfile = userProfileNotifier.value.copyWith(
      username: resolvedUsername,
      bio: newBio.isNotEmpty
          ? newBio
          : 'Add a short bio about your gaming journey...',
      avatarColor: _selectedColor,
      avatarIcon: _selectedIcon,
      clearIcon: _selectedIcon == null,
    );

    userProfileNotifier.value = updatedProfile;

    final activeAccount = currentUserNotifier.value;
    if (activeAccount != null) {
      activeAccount.username = resolvedUsername;
      activeAccount.profile = updatedProfile;
      currentUserNotifier.value = activeAccount;
    }

    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return AppThemeLangBuilder(
      builder: (context, theme, _) {
        return Scaffold(
          backgroundColor: theme.scaffoldBg,
          resizeToAvoidBottomInset: false,
          body: SafeArea(
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 412),
                child: Column(
                  children: [
                    const SizedBox(height: 20),
                    Stack(
                      alignment: Alignment.center,
                      children: [
                        Align(
                          alignment: Alignment.centerLeft,
                          child: Padding(
                            padding: const EdgeInsets.only(left: 12.0),
                            child: IconButton(
                              icon: Icon(
                                Icons.arrow_back_ios_new,
                                color: theme.primaryText,
                                size: 18,
                              ),
                              onPressed: () => Navigator.pop(context),
                            ),
                          ),
                        ),
                        Text(
                          tr('Edit Profile', 'Profili Düzenle'),
                          style: TextStyle(
                            color: theme.primaryText,
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    const Spacer(flex: 1),
                    Stack(
                      clipBehavior: Clip.none,
                      children: [
                        Container(
                          width: 104,
                          height: 104,
                          decoration: BoxDecoration(
                            color: _selectedColor,
                            shape: BoxShape.circle,
                          ),
                          child: _selectedIcon != null
                              ? Icon(
                                  _selectedIcon,
                                  size: 48,
                                  color: const Color(0xFF2C0016),
                                )
                              : null,
                        ),
                        Positioned(
                          right: 0,
                          bottom: 0,
                          child: Container(
                            width: 30,
                            height: 30,
                            decoration: BoxDecoration(
                              color: theme.surface,
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: theme.scaffoldBg,
                                width: 2,
                              ),
                            ),
                            child: Icon(
                              Icons.camera_alt_outlined,
                              color: theme.primaryText,
                              size: 15,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: _avatarPresets.map((preset) {
                        final bool isSelected = preset.color == _selectedColor &&
                            preset.icon == _selectedIcon;
                        return GestureDetector(
                          onTap: () {
                            setState(() {
                              _selectedColor = preset.color;
                              _selectedIcon = preset.icon;
                            });
                          },
                          child: Container(
                            width: 34,
                            height: 34,
                            margin: const EdgeInsets.symmetric(horizontal: 6),
                            decoration: BoxDecoration(
                              color: preset.color,
                              shape: BoxShape.circle,
                              border: isSelected
                                  ? Border.all(
                                      color: theme.starColor,
                                      width: 2.2,
                                    )
                                  : null,
                            ),
                            child: preset.icon != null
                                ? Icon(
                                    preset.icon,
                                    size: 17,
                                    color: const Color(0xFF2C0016),
                                  )
                                : null,
                          ),
                        );
                      }).toList(),
                    ),
                    const Spacer(flex: 1),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 32.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            tr('Username', 'Kullanıcı Adı'),
                            style: TextStyle(
                              color: theme.secondaryText,
                              fontSize: 12,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Container(
                            height: 46,
                            decoration: BoxDecoration(
                              color: theme.surface,
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: TextField(
                              controller: _usernameController,
                              style: TextStyle(
                                color: theme.primaryText,
                                fontSize: 14,
                              ),
                              decoration: InputDecoration(
                                hintText: tr('Username', 'Kullanıcı Adı'),
                                hintStyle: TextStyle(
                                  color: theme.secondaryText,
                                  fontSize: 13,
                                ),
                                border: InputBorder.none,
                                contentPadding: const EdgeInsets.symmetric(
                                  horizontal: 16,
                                  vertical: 12,
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(height: 18),
                          Text(
                            tr('Bio', 'Biyografi'),
                            style: TextStyle(
                              color: theme.secondaryText,
                              fontSize: 12,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Container(
                            decoration: BoxDecoration(
                              color: theme.surface,
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: TextField(
                              controller: _bioController,
                              maxLines: 3,
                              style: TextStyle(
                                color: theme.primaryText,
                                fontSize: 13,
                              ),
                              decoration: InputDecoration(
                                hintText: tr(
                                  'Write a short bio...',
                                  'Kısa bir biyografi yaz...',
                                ),
                                hintStyle: TextStyle(
                                  color: theme.secondaryText,
                                  fontSize: 13,
                                ),
                                border: InputBorder.none,
                                contentPadding: const EdgeInsets.symmetric(
                                  horizontal: 16,
                                  vertical: 12,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const Spacer(flex: 1),
                    _buildSubmitButton(tr('Save', 'Kaydet'), _saveProfile),
                    const Spacer(flex: 2),
                  ],
                ),
              ),
            ),
          ),
          bottomNavigationBar: _buildSubScreenBottomNav(context, 2),
        );
      },
    );
  }
}

// 9. EKRAN: MY GAMES
class MyGamesScreen extends StatelessWidget {
  const MyGamesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AppThemeLangBuilder(
      builder: (context, theme, _) {
        return Scaffold(
          backgroundColor: theme.scaffoldBg,
          resizeToAvoidBottomInset: false,
          body: SafeArea(
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 412),
                child: ValueListenableBuilder<UserLibraryState>(
                  valueListenable: userLibraryNotifier,
                  builder: (context, library, _) {
                    final playedWithoutWishlist = library.playedGames
                        .where((game) => !library.isWishlist(game))
                        .toList();

                    return Column(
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
                                  icon: Icon(
                                    Icons.arrow_back_ios_new,
                                    color: theme.primaryText,
                                    size: 18,
                                  ),
                                  onPressed: () => Navigator.pop(context),
                                ),
                              ),
                            ),
                            Text(
                              tr('My Games', 'Oyunlarım'),
                              style: TextStyle(
                                color: theme.primaryText,
                                fontSize: 22,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                        const Spacer(flex: 1),
                        _buildGameCategorySection(
                          context: context,
                          theme: theme,
                          title: tr('Played', 'Oynananlar'),
                          games: playedWithoutWishlist,
                        ),
                        const Spacer(flex: 1),
                        _buildGameCategorySection(
                          context: context,
                          theme: theme,
                          title: tr('Wishlist', 'İstek Listesi'),
                          games: library.wishlistGames,
                        ),
                        const Spacer(flex: 1),
                        _buildGameCategorySection(
                          context: context,
                          theme: theme,
                          title: tr('Likes', 'Beğenilenler'),
                          games: library.likedGames,
                        ),
                        const Spacer(flex: 1),
                      ],
                    );
                  },
                ),
              ),
            ),
          ),
          bottomNavigationBar: _buildSubScreenBottomNav(context, 2),
        );
      },
    );
  }

  Widget _buildGameCategorySection({
    required BuildContext context,
    required AppThemePalette theme,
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
            style: TextStyle(
              color: theme.secondaryText,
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
              return _buildGamePosterCard(
                context: context,
                game: game,
                width: 104,
                height: 145,
                fontSize: _posterTitleFontSize(game.posterTitle, isSmall: true),
              );
            },
          ),
        ),
      ],
    );
  }
}

// 10. EKRAN: FOLLOWERS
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

    return AppThemeLangBuilder(
      builder: (context, theme, _) {
        return Scaffold(
          backgroundColor: theme.scaffoldBg,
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
                              icon: Icon(
                                Icons.arrow_back_ios_new,
                                color: theme.primaryText,
                                size: 18,
                              ),
                              onPressed: () => Navigator.pop(context),
                            ),
                          ),
                        ),
                        Text(
                          tr('Followers', 'Takipçiler'),
                          style: TextStyle(
                            color: theme.primaryText,
                            fontSize: 28,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 24),
                    Divider(
                      color: theme.secondaryText,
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
                                  decoration: BoxDecoration(
                                    color: theme.secondaryText
                                        .withValues(alpha: 0.45),
                                    shape: BoxShape.circle,
                                  ),
                                ),
                                const SizedBox(width: 22),
                                Text(
                                  user,
                                  style: TextStyle(
                                    color: theme.primaryText,
                                    fontSize: 13.5,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Divider(
                            color: theme.secondaryText,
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
      },
    );
  }
}

// 11. EKRAN: FOLLOWING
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

    return AppThemeLangBuilder(
      builder: (context, theme, _) {
        return Scaffold(
          backgroundColor: theme.scaffoldBg,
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
                              icon: Icon(
                                Icons.arrow_back_ios_new,
                                color: theme.primaryText,
                                size: 18,
                              ),
                              onPressed: () => Navigator.pop(context),
                            ),
                          ),
                        ),
                        Text(
                          tr('Following', 'Takip Edilenler'),
                          style: TextStyle(
                            color: theme.primaryText,
                            fontSize: 28,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 24),
                    Divider(
                      color: theme.secondaryText,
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
                                  decoration: BoxDecoration(
                                    color: theme.secondaryText
                                        .withValues(alpha: 0.45),
                                    shape: BoxShape.circle,
                                  ),
                                ),
                                const SizedBox(width: 22),
                                Text(
                                  user,
                                  style: TextStyle(
                                    color: theme.primaryText,
                                    fontSize: 13.5,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Divider(
                            color: theme.secondaryText,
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
      },
    );
  }
}

// 12. EKRAN: REVIEWS
class ReviewsScreen extends StatelessWidget {
  const ReviewsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AppThemeLangBuilder(
      builder: (context, theme, _) {
        return Scaffold(
          backgroundColor: theme.scaffoldBg,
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
                              icon: Icon(
                                Icons.arrow_back_ios_new,
                                color: theme.primaryText,
                                size: 18,
                              ),
                              onPressed: () => Navigator.pop(context),
                            ),
                          ),
                        ),
                        Text(
                          tr('Reviews', 'İncelemeler'),
                          style: TextStyle(
                            color: theme.primaryText,
                            fontSize: 28,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 24),
                    Expanded(
                      child: ValueListenableBuilder<List<UserReviewEntry>>(
                        valueListenable: userReviewsNotifier,
                        builder: (context, reviews, _) {
                          return ListView.separated(
                            physics: const BouncingScrollPhysics(),
                            padding: const EdgeInsets.fromLTRB(
                              24.0,
                              4.0,
                              24.0,
                              24.0,
                            ),
                            itemCount: reviews.length,
                            separatorBuilder: (_, _) =>
                                const SizedBox(height: 24),
                            itemBuilder: (context, index) {
                              final entry = reviews[index];
                              return _buildUserReviewCard(
                                context: context,
                                theme: theme,
                                entry: entry,
                                posterFontSize: _posterTitleFontSize(
                                  entry.game.posterTitle,
                                  isSmall: true,
                                ),
                              );
                            },
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          bottomNavigationBar: _buildSubScreenBottomNav(context, 2),
        );
      },
    );
  }

  Widget _buildUserReviewCard({
    required BuildContext context,
    required AppThemePalette theme,
    required UserReviewEntry entry,
    required double posterFontSize,
  }) {
    final game = entry.game;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => GameDetailScreen(game: game),
                    ),
                  );
                },
                child: Row(
                  children: [
                    Flexible(
                      child: Text(
                        game.title,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          color: theme.primaryText,
                          fontSize: 13.5,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    const SizedBox(width: 6),
                    Text(
                      game.year,
                      style: TextStyle(
                        color: theme.secondaryText,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            InkWell(
              borderRadius: BorderRadius.circular(8),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => LogScreen(
                      game: game,
                      existingReview: entry,
                    ),
                  ),
                );
              },
              child: Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 6.0, vertical: 4.0),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.edit_outlined,
                      color: theme.primaryText,
                      size: 15,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      tr('Edit', 'Düzenle'),
                      style: TextStyle(
                        color: theme.primaryText,
                        fontSize: 11.5,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 4),
        _buildStarRow(
          rating: entry.rating,
          size: 14,
          color: theme.starColor,
        ),
        const SizedBox(height: 10),
        GestureDetector(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => GameDetailScreen(game: game),
              ),
            );
          },
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 96,
                height: 140,
                decoration: BoxDecoration(
                  gradient: game.posterGradient,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Stack(
                  children: [
                    if (game.emblemIcon != null)
                      Center(
                        child: Padding(
                          padding: const EdgeInsets.only(bottom: 16.0),
                          child: Icon(
                            game.emblemIcon,
                            size: 36,
                            color: Colors.white.withValues(alpha: 0.25),
                          ),
                        ),
                      ),
                    Align(
                      alignment: Alignment.bottomCenter,
                      child: Container(
                        width: double.infinity,
                        padding: const EdgeInsets.symmetric(
                          vertical: 5,
                          horizontal: 3,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.black.withValues(alpha: 0.55),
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
                  ],
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.only(top: 4.0),
                  child: Text(
                    entry.comment,
                    style: TextStyle(
                      color: theme.primaryText,
                      fontSize: 12,
                      height: 1.45,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

// ALT NAVİGASYON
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

    return AppThemeLangBuilder(
      builder: (context, theme, _) {
        return ValueListenableBuilder<int>(
          valueListenable: mainTabNotifier,
          builder: (context, selectedIndex, _) {
            return Scaffold(
              backgroundColor: theme.scaffoldBg,
              resizeToAvoidBottomInset: false,
              body: pages[selectedIndex],
              bottomNavigationBar: BottomNavigationBar(
                backgroundColor: theme.scaffoldBg,
                selectedItemColor: theme.primaryText,
                unselectedItemColor: theme.secondaryText,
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
      },
    );
  }
}

Widget _buildSubScreenBottomNav(BuildContext context, int currentIndex) {
  final theme = appThemeNotifier.value;

  return BottomNavigationBar(
    backgroundColor: theme.scaffoldBg,
    selectedItemColor: theme.primaryText,
    unselectedItemColor: theme.secondaryText,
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

// ORTAK YILDIZ, POSTER, KUTU VE BUTON TASARIMLARI
Widget _buildStarRow({
  required double rating,
  required double size,
  required Color color,
}) {
  return Row(
    mainAxisSize: MainAxisSize.min,
    children: List.generate(5, (index) {
      final double fullValue = index + 1.0;
      final double halfValue = index + 0.5;
      IconData icon;
      if (rating >= fullValue) {
        icon = Icons.star;
      } else if (rating >= halfValue) {
        icon = Icons.star_half;
      } else {
        icon = Icons.star_border;
      }
      return Icon(icon, color: color, size: size);
    }),
  );
}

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
      child: Stack(
        children: [
          if (game.emblemIcon != null)
            Center(
              child: Padding(
                padding: const EdgeInsets.only(bottom: 16.0),
                child: Icon(
                  game.emblemIcon,
                  size: width * 0.36,
                  color: Colors.white.withValues(alpha: 0.24),
                ),
              ),
            ),
          Align(
            alignment: Alignment.bottomCenter,
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 4),
              decoration: BoxDecoration(
                color: Colors.black.withValues(alpha: 0.55),
                borderRadius: const BorderRadius.vertical(
                  bottom: Radius.circular(4),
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
                  fontSize: fontSize,
                  letterSpacing: 0.6,
                ),
              ),
            ),
          ),
        ],
      ),
    ),
  );
}

Widget _buildInputBox(
  String hint, {
  TextEditingController? controller,
  bool isPassword = false,
  bool obscureText = false,
  VoidCallback? onToggleVisibility,
  TextInputType? keyboardType,
  TextInputAction? textInputAction,
  ValueChanged<String>? onChanged,
  ValueChanged<String>? onSubmitted,
}) {
  final theme = appThemeNotifier.value;

  return Container(
    height: 46,
    decoration: BoxDecoration(
      color: theme.surface,
      borderRadius: BorderRadius.circular(10),
    ),
    child: TextField(
      controller: controller,
      obscureText: isPassword ? obscureText : false,
      keyboardType: keyboardType,
      textInputAction: textInputAction,
      onChanged: onChanged,
      onSubmitted: onSubmitted,
      style: TextStyle(color: theme.primaryText, fontSize: 14),
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: TextStyle(color: theme.secondaryText, fontSize: 13),
        border: InputBorder.none,
        suffixIcon: isPassword && onToggleVisibility != null
            ? IconButton(
                icon: Icon(
                  obscureText
                      ? Icons.visibility_off_outlined
                      : Icons.visibility_outlined,
                  color: theme.secondaryText,
                  size: 18,
                ),
                onPressed: onToggleVisibility,
              )
            : null,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 12,
        ),
      ),
    ),
  );
}

Widget _buildSubmitButton(String text, VoidCallback onPressed) {
  final theme = appThemeNotifier.value;

  return SizedBox(
    height: 36,
    child: ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: theme.surface,
        foregroundColor: theme.primaryText,
        padding: const EdgeInsets.symmetric(horizontal: 28),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        elevation: 0,
      ),
      child: Text(text, style: const TextStyle(fontSize: 13)),
    ),
  );
}
