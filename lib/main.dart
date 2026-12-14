import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/physics.dart';

final ValueNotifier<int> mainTabNotifier = ValueNotifier<int>(0);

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
    username: 'username',
    bio: 'Add a short bio about your gaming journey...',
    avatarColor: Color(0xFFD9D9D9),
  ),
);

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
  final String timeAgo;

  const FriendFeedReview({
    required this.friendName,
    required this.avatarColor,
    required this.game,
    required this.rating,
    required this.comment,
    required this.timeAgo,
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

const GameInfo baldursGate3Game = GameInfo(
  title: "Baldur's Gate 3",
  posterTitle: "BALDUR'S GATE 3",
  year: '2023',
  company: 'Larian Studios',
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
    GameReview(
      username: 'user4',
      rating: 4.5,
      comment:
          'Over 150 hours on my first playthrough and I still missed whole storylines.',
    ),
    GameReview(
      username: 'user5',
      rating: 5,
      comment:
          'Co-op campaign with friends is pure chaos in the best possible way.',
    ),
  ],
);

const GameInfo witcher3Game = GameInfo(
  title: 'The Witcher 3: Wild Hunt',
  posterTitle: 'THE WITCHER 3',
  year: '2015',
  company: 'CD PROJEKT RED',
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
    GameReview(
      username: 'user4',
      rating: 5,
      comment:
          'Riding through Skellige with that soundtrack playing is unforgettable.',
    ),
    GameReview(
      username: 'user5',
      rating: 4.5,
      comment:
          'Timeless masterpiece that still holds up remarkably well today.',
    ),
  ],
);

const GameInfo godOfWarGame = GameInfo(
  title: 'God of War',
  posterTitle: 'GOD OF WAR',
  year: '2018',
  company: 'Santa Monica Studio',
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
    GameReview(
      username: 'user3',
      rating: 4.5,
      comment:
          'Sigrun Valkyrie fight tested every reflex I had. Incredible achievement.',
    ),
    GameReview(
      username: 'user4',
      rating: 5,
      comment:
          'Kratos and Atreus’s relationship develops naturally from start to finish.',
    ),
    GameReview(
      username: 'user5',
      rating: 4.5,
      comment:
          'Flawless PC port on Steam with crisp visuals and buttery frame rates.',
    ),
  ],
);

const GameInfo redDead2Game = GameInfo(
  title: 'Red Dead Redemption 2',
  posterTitle: 'RED DEAD 2',
  year: '2018',
  company: 'Rockstar Games',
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
    GameReview(
      username: 'user3',
      rating: 4.5,
      comment:
          'Slow-paced deliberately, and once you sink into it, nothing else compares.',
    ),
    GameReview(
      username: 'user4',
      rating: 5,
      comment:
          'Chapter 6 broke me completely. An unforgettable interactive western.',
    ),
    GameReview(
      username: 'user5',
      rating: 4.5,
      comment:
          'Hunting, fishing, and riding across the Heartlands is pure relaxation.',
    ),
  ],
);

const GameInfo blackMythWukongGame = GameInfo(
  title: 'Black Myth: Wukong',
  posterTitle: 'WUKONG',
  year: '2024',
  company: 'Game Science',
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
    GameReview(
      username: 'user3',
      rating: 4.5,
      comment:
          'Erlang and the Great Sage fights are among the best action bosses ever.',
    ),
    GameReview(
      username: 'user4',
      rating: 4,
      comment:
          'Gorgeous environments inspired by Journey to the West.',
    ),
    GameReview(
      username: 'user5',
      rating: 5,
      comment:
          'Steam Game of the Year winner for a reason—non-stop spectacle.',
    ),
  ],
);

const GameInfo hadesGame = GameInfo(
  title: 'Hades',
  posterTitle: 'HADES',
  year: '2020',
  company: 'Supergiant Games',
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
    GameReview(
      username: 'user3',
      rating: 4.5,
      comment:
          'Darren Korb’s soundtrack goes insanely hard during boss fights.',
    ),
    GameReview(
      username: 'user4',
      rating: 5,
      comment:
          'Every weapon aspect completely transforms how you approach a run.',
    ),
    GameReview(
      username: 'user5',
      rating: 4.5,
      comment:
          'Perfect game on both desktop and handheld.',
    ),
  ],
);

const GameInfo cyberpunkGame = GameInfo(
  title: 'Cyberpunk 2077',
  posterTitle: 'CYBERPUNK 2077',
  year: '2020',
  company: 'CD PROJEKT RED',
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
    GameReview(
      username: 'user3',
      rating: 4.5,
      comment:
          'Sandevistan katana builds make you feel like an unstoppable cyber-ninja.',
    ),
    GameReview(
      username: 'user4',
      rating: 5,
      comment:
          'Incredible voice acting, music, and emotional story arcs.',
    ),
    GameReview(
      username: 'user5',
      rating: 4,
      comment:
          'Dogtown expansion alone rivals full AAA releases.',
    ),
  ],
);

const GameInfo hollowKnightGame = GameInfo(
  title: 'Hollow Knight',
  posterTitle: 'HOLLOW KNIGHT',
  year: '2017',
  company: 'Team Cherry',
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
    GameReview(
      username: 'user3',
      rating: 4.5,
      comment:
          'Mantis Lords and Nightmare King Grimm are unforgettable boss dances.',
    ),
    GameReview(
      username: 'user4',
      rating: 5,
      comment:
          'Massive amount of handcrafted content for an indie price.',
    ),
    GameReview(
      username: 'user5',
      rating: 4.5,
      comment:
          'Razor-sharp platforming and tight controls from the very first minute.',
    ),
  ],
);

const GameInfo portal2Game = GameInfo(
  title: 'Portal 2',
  posterTitle: 'PORTAL 2',
  year: '2011',
  company: 'Valve',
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
    GameReview(
      username: 'user3',
      rating: 5,
      comment:
          'Co-op campaign is mandatory gaming with a friend.',
    ),
    GameReview(
      username: 'user4',
      rating: 4.5,
      comment:
          'Over a decade later and still one of the highest-rated games on Steam.',
    ),
    GameReview(
      username: 'user5',
      rating: 5,
      comment:
          'Flawless pacing from start to that unforgettable ending.',
    ),
  ],
);

const List<GameInfo> allSteamGames = [
  fortniteGame,
  eldenRingGame,
  baldursGate3Game,
  sekiroGame,
  blackMythWukongGame,
  witcher3Game,
  itTakesTwoGame,
  godOfWarGame,
  redDead2Game,
  hadesGame,
  cyberpunkGame,
  hollowKnightGame,
  portal2Game,
  lolGame,
];

const List<FriendFeedReview> friendFeedReviews = [
  FriendFeedReview(
    friendName: 'mertcan',
    avatarColor: Color(0xFFFFD54F),
    game: baldursGate3Game,
    rating: 5.0,
    comment:
        'Finished Act 3 after 130 hours. Every choice actually reshapes the story—easily my favorite RPG.',
    timeAgo: '2h ago',
  ),
  FriendFeedReview(
    friendName: 'selin_gg',
    avatarColor: Color(0xFF64B5F6),
    game: sekiroGame,
    rating: 5.0,
    comment:
        'Finally beat Sword Saint Isshin! Nothing beats the rhythm of parrying in this game.',
    timeAgo: '5h ago',
  ),
  FriendFeedReview(
    friendName: 'caner99',
    avatarColor: Color(0xFF81C784),
    game: redDead2Game,
    rating: 4.5,
    comment:
        'Replaying Chapter 2 just to explore the mountains and hunt. Still looks better than most new releases.',
    timeAgo: '1d ago',
  ),
  FriendFeedReview(
    friendName: 'zeynep_dev',
    avatarColor: Color(0xFFE4CBBF),
    game: hadesGame,
    rating: 5.0,
    comment:
        'Cleared 32 Heat with the Twin Fists! Tightest combat loop ever put into a roguelike.',
    timeAgo: '1d ago',
  ),
  FriendFeedReview(
    friendName: 'emre_k',
    avatarColor: Color(0xFFFF8A65),
    game: cyberpunkGame,
    rating: 4.5,
    comment:
        'Phantom Liberty spy-thriller vibe in Dogtown is incredible. Night City feels completely alive now.',
    timeAgo: '2d ago',
  ),
  FriendFeedReview(
    friendName: 'deniz_rpg',
    avatarColor: Color(0xFFBA68C8),
    game: hollowKnightGame,
    rating: 5.0,
    comment:
        'Reached the Path of Pain and City of Tears soundtrack still gives me goosebumps every single time.',
    timeAgo: '3d ago',
  ),
  FriendFeedReview(
    friendName: 'kaan_co',
    avatarColor: Color(0xFF4DD0E1),
    game: portal2Game,
    rating: 5.0,
    comment:
        'Co-op campaign with a friend is pure comedy gold and genius puzzle design from start to finish.',
    timeAgo: '4d ago',
  ),
];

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

// 4. EKRAN: FEED / HOME (412x917 - Üstte yan yana sekme butonları + Ekranı kaplayan dikey kaydırmalı container)
class FeedHomeScreen extends StatefulWidget {
  const FeedHomeScreen({super.key});

  @override
  State<FeedHomeScreen> createState() => _FeedHomeScreenState();
}

class _FeedHomeScreenState extends State<FeedHomeScreen> {
  int _selectedSection = 0;

  static const List<GameInfo> _trendingGames = [
    baldursGate3Game,
    eldenRingGame,
    sekiroGame,
    blackMythWukongGame,
    itTakesTwoGame,
    godOfWarGame,
    redDead2Game,
    witcher3Game,
    cyberpunkGame,
    hadesGame,
    fortniteGame,
    lolGame,
  ];

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 412),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24.0),
            child: Column(
              children: [
                const SizedBox(height: 16),
                const Text(
                  'played',
                  style: TextStyle(
                    color: Color(0xFFE4CBBF),
                    fontSize: 30,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 1.2,
                  ),
                ),
                const SizedBox(height: 14),
                Row(
                  children: [
                    Expanded(
                      child: _buildSectionTabButton(
                        label: 'Trending',
                        isSelected: _selectedSection == 0,
                        onTap: () => setState(() => _selectedSection = 0),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: _buildSectionTabButton(
                        label: 'Reviews from friends',
                        isSelected: _selectedSection == 1,
                        onTap: () => setState(() => _selectedSection = 1),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Expanded(
                  child: Container(
                    margin: const EdgeInsets.only(bottom: 12),
                    decoration: BoxDecoration(
                      color: const Color(0xFF4F4E80).withValues(alpha: 0.18),
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(
                        color: const Color(0xFF4F4E80).withValues(alpha: 0.45),
                        width: 0.8,
                      ),
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(14),
                      child: _selectedSection == 0
                          ? _buildTrendingGrid()
                          : _buildFriendsReviewsList(),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSectionTabButton({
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
              ? const Color(0xFF4F4E80)
              : const Color(0xFF4F4E80).withValues(alpha: 0.22),
          borderRadius: BorderRadius.circular(10),
          border: Border.all(
            color: isSelected
                ? const Color(0xFFE4CBBF).withValues(alpha: 0.45)
                : const Color(0xFF4F4E80).withValues(alpha: 0.45),
            width: 0.8,
          ),
        ),
        alignment: Alignment.center,
        child: Text(
          label,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(
            color: isSelected
                ? const Color(0xFFE4CBBF)
                : const Color(0xFF938282),
            fontSize: 12.5,
            fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
          ),
        ),
      ),
    );
  }

  Widget _buildTrendingGrid() {
    return GridView.builder(
      physics: const BouncingScrollPhysics(),
      padding: const EdgeInsets.all(12),
      itemCount: _trendingGames.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        childAspectRatio: 0.66,
      ),
      itemBuilder: (context, index) {
        final game = _trendingGames[index];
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
                      Positioned(
                        top: 7,
                        left: 7,
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 6,
                            vertical: 2,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.black.withValues(alpha: 0.55),
                            borderRadius: BorderRadius.circular(5),
                          ),
                          child: Text(
                            '#${index + 1}',
                            style: const TextStyle(
                              color: Color(0xFFE4CBBF),
                              fontSize: 10,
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
                            color: Colors.black.withValues(alpha: 0.55),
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
                            color: Colors.black.withValues(alpha: 0.48),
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
                style: const TextStyle(
                  color: Color(0xFFE4CBBF),
                  fontSize: 12.5,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                '${game.year} · ${game.company}',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  color: Color(0xFF938282),
                  fontSize: 10.5,
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildFriendsReviewsList() {
    return ListView.separated(
      physics: const BouncingScrollPhysics(),
      padding: const EdgeInsets.all(12),
      itemCount: friendFeedReviews.length,
      separatorBuilder: (_, _) => Divider(
        color: const Color(0xFF4F4E80).withValues(alpha: 0.4),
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
                          color: Color(0xFF2C0016),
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
                              style: const TextStyle(
                                color: Color(0xFFE4CBBF),
                                fontSize: 12.5,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                          const SizedBox(width: 6),
                          Text(
                            item.timeAgo,
                            style: const TextStyle(
                              color: Color(0xFF938282),
                              fontSize: 10.5,
                            ),
                          ),
                        ],
                      ),
                    ),
                    _buildStarRow(
                      rating: item.rating,
                      size: 13,
                      color: const Color(0xFFFFD54F),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: 66,
                      height: 94,
                      decoration: BoxDecoration(
                        gradient: game.posterGradient,
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Align(
                        alignment: Alignment.bottomCenter,
                        child: Container(
                          width: double.infinity,
                          padding: const EdgeInsets.symmetric(
                            vertical: 4,
                            horizontal: 2,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.black.withValues(alpha: 0.5),
                            borderRadius: const BorderRadius.vertical(
                              bottom: Radius.circular(6),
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
                              fontSize: 7.5,
                              letterSpacing: 0.4,
                            ),
                          ),
                        ),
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
                                  game.title,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(
                                    color: Color(0xFFE4CBBF),
                                    fontSize: 13,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 6),
                              Text(
                                game.year,
                                style: const TextStyle(
                                  color: Color(0xFF938282),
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
                            style: const TextStyle(
                              color: Color(0xFFE4CBBF),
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

// 5. EKRAN: SEARCH (412x917 - Önce oyun adı, sonra yayıncı adı öncelikli akıllı sıralama)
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
    final year = game.year.toLowerCase();

    final titleWords = title.split(RegExp(r"[\s:\-']+"));
    final companyWords = company.split(RegExp(r"[\s:\-']+"));

    // 1. Öncelik: Oyun adı
    if (title == query) return 0;
    if (title.startsWith(query)) return 1;
    if (titleWords.any((w) => w.startsWith(query))) return 2;
    if (title.contains(query)) return 3;

    // 2. Öncelik: Yapımcı / Yayıncı adı
    if (company == query) return 4;
    if (company.startsWith(query)) return 5;
    if (companyWords.any((w) => w.startsWith(query))) return 6;
    if (company.contains(query)) return 7;

    // 3. Öncelik: Çıkış yılı
    if (year.startsWith(query)) return 8;
    if (year.contains(query)) return 9;

    return -1;
  }

  List<GameInfo> _searchAndRankGames(String query) {
    final scored = <({GameInfo game, int priority})>[];
    for (final game in allSteamGames) {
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
    final trimmed = _query.trim().toLowerCase();
    final List<GameInfo> displayedGames = trimmed.isEmpty
        ? _recentlySearchedGames
        : _searchAndRankGames(trimmed);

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
                    color: const Color(0xFF4F4E80),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: TextField(
                    controller: _searchController,
                    onChanged: (value) => setState(() => _query = value),
                    style: const TextStyle(
                      color: Color(0xFFE4CBBF),
                      fontSize: 14,
                    ),
                    decoration: InputDecoration(
                      prefixIcon: const Icon(
                        Icons.search,
                        color: Color(0xFF938282),
                        size: 20,
                      ),
                      suffixIcon: _query.isNotEmpty
                          ? IconButton(
                              icon: const Icon(
                                Icons.close,
                                color: Color(0xFF938282),
                                size: 18,
                              ),
                              onPressed: () {
                                _searchController.clear();
                                setState(() => _query = '');
                              },
                            )
                          : null,
                      hintText: 'Search',
                      hintStyle: const TextStyle(
                        color: Color(0xFF938282),
                        fontSize: 14,
                      ),
                      border: InputBorder.none,
                      contentPadding: const EdgeInsets.symmetric(vertical: 11),
                    ),
                  ),
                ),
                const SizedBox(height: 18),
                Text(
                  trimmed.isEmpty
                      ? 'Recently searched'
                      : 'Results (${displayedGames.length})',
                  style: const TextStyle(
                    color: Color(0xFF938282),
                    fontSize: 13,
                    fontWeight: FontWeight.w500,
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
                      child: displayedGames.isEmpty
                          ? const Center(
                              child: Text(
                                'No matching games found.',
                                style: TextStyle(
                                  color: Color(0xFF938282),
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
                                color: const Color(0xFF4F4E80)
                                    .withValues(alpha: 0.35),
                                height: 14,
                                thickness: 0.6,
                              ),
                              itemBuilder: (context, index) {
                                final game = displayedGames[index];
                                return _buildSearchGameRow(game);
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
  }

  Widget _buildSearchGameRow(GameInfo game) {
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
              child: Align(
                alignment: Alignment.bottomCenter,
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(
                    vertical: 3,
                    horizontal: 2,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.black.withValues(alpha: 0.5),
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
                    style: const TextStyle(
                      color: Color(0xFFE4CBBF),
                      fontSize: 13.5,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '${game.year} · ${game.company}',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: Color(0xFF938282),
                      fontSize: 11.5,
                    ),
                  ),
                  const SizedBox(height: 5),
                  Row(
                    children: [
                      const Icon(
                        Icons.star,
                        color: Color(0xFFFFD54F),
                        size: 13,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        game.averageRating.toStringAsFixed(1),
                        style: const TextStyle(
                          color: Color(0xFFE4CBBF),
                          fontSize: 11.5,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const Icon(
              Icons.chevron_right,
              color: Color(0xFF938282),
              size: 20,
            ),
          ],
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
                              UserReviewEntry? existing;
                              for (final item in userReviewsNotifier.value) {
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
                            color:
                                const Color(0xFF4F4E80).withValues(alpha: 0.18),
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(
                              color: const Color(0xFF4F4E80)
                                  .withValues(alpha: 0.45),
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
                    _buildStarRow(
                      rating: rating,
                      size: 13,
                      color: const Color(0xFFE4CBBF),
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

// 7. EKRAN: LOG / EDIT REVIEW SCREEN (412x917 - No scrolling, Played / Like / Wishlist)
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
    _isPlayed = existing?.isPlayed ?? false;
    _isLiked = existing?.isLiked ?? false;
    _isWishlist = existing?.isWishlist ?? false;
    _selectedRating = existing?.rating ?? 0.0;
    _reviewController = TextEditingController(text: existing?.comment ?? '');
  }

  @override
  void dispose() {
    _reviewController.dispose();
    super.dispose();
  }

  void _saveLog() {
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
    final game = widget.game;
    final bool isEditing = widget.existingReview != null;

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
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24.0),
                child: TextField(
                  controller: _reviewController,
                  maxLines: 4,
                  style: const TextStyle(color: Color(0xFFE4CBBF), fontSize: 13),
                  decoration: const InputDecoration(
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
              _buildSubmitButton(isEditing ? 'Save' : 'Submit', _saveLog),
              const Spacer(flex: 2),
            ],
          ),
        ),
      ),
      bottomNavigationBar: _buildSubScreenBottomNav(context, isEditing ? 2 : 0),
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

// 8. EKRAN: PROFILE (412x1319 - Vertical Scrolling, Favorite games & Played recently GOTY oyunlarla dolu)
class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  static const List<GameInfo> _favoriteGames = [
    sekiroGame,
    eldenRingGame,
    baldursGate3Game,
    witcher3Game,
    fortniteGame,
    lolGame,
  ];

  static const List<GameInfo> _playedRecentlyGames = [
    blackMythWukongGame,
    sekiroGame,
    hadesGame,
    cyberpunkGame,
    lolGame,
    hollowKnightGame,
  ];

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
                Padding(
                  padding: const EdgeInsets.only(top: 12.0, right: 16.0),
                  child: Align(
                    alignment: Alignment.topRight,
                    child: IconButton(
                      tooltip: 'Edit Profile',
                      icon: const Icon(
                        Icons.edit_outlined,
                        color: Color(0xFFE4CBBF),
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
                        final int totalReviewsCount = 51 + reviews.length;
                        return Center(
                          child: Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 24.0),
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
                                          color: const Color(0xFF2C0016),
                                        )
                                      : null,
                                ),
                                const SizedBox(height: 16),
                                Text(
                                  profile.username,
                                  style: const TextStyle(
                                    color: Color(0xFFE4CBBF),
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                const SizedBox(height: 6),
                                Text(
                                  profile.bio,
                                  textAlign: TextAlign.center,
                                  style: const TextStyle(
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
                                    _buildStatChip('$totalReviewsCount reviews'),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    );
                  },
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
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    physics: const BouncingScrollPhysics(),
                    padding: const EdgeInsets.symmetric(horizontal: 24.0),
                    itemCount: _favoriteGames.length,
                    separatorBuilder: (_, _) => const SizedBox(width: 12),
                    itemBuilder: (context, index) {
                      final game = _favoriteGames[index];
                      return _buildGamePosterCard(
                        context: context,
                        game: game,
                        fontSize: _posterTitleFontSize(game.posterTitle),
                      );
                    },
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
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    physics: const BouncingScrollPhysics(),
                    padding: const EdgeInsets.symmetric(horizontal: 24.0),
                    itemCount: _playedRecentlyGames.length,
                    separatorBuilder: (_, _) => const SizedBox(width: 12),
                    itemBuilder: (context, index) {
                      final game = _playedRecentlyGames[index];
                      return _buildGamePosterCard(
                        context: context,
                        game: game,
                        fontSize: _posterTitleFontSize(game.posterTitle),
                      );
                    },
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

// PROFİL DÜZENLEME EKRANI (Edit Profile)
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

    userProfileNotifier.value = userProfileNotifier.value.copyWith(
      username: newUsername.isNotEmpty ? newUsername : 'username',
      bio: newBio.isNotEmpty
          ? newBio
          : 'Add a short bio about your gaming journey...',
      avatarColor: _selectedColor,
      avatarIcon: _selectedIcon,
      clearIcon: _selectedIcon == null,
    );
    Navigator.pop(context);
  }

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
                      'Edit Profile',
                      style: TextStyle(
                        color: Color(0xFFE4CBBF),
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
                          color: const Color(0xFF4F4E80),
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: const Color(0xFF2C0016),
                            width: 2,
                          ),
                        ),
                        child: const Icon(
                          Icons.camera_alt_outlined,
                          color: Color(0xFFE4CBBF),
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
                                  color: const Color(0xFFFFD54F),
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
                      const Text(
                        'Username',
                        style: TextStyle(
                          color: Color(0xFF938282),
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Container(
                        height: 46,
                        decoration: BoxDecoration(
                          color: const Color(0xFF4F4E80),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: TextField(
                          controller: _usernameController,
                          style: const TextStyle(
                            color: Color(0xFFE4CBBF),
                            fontSize: 14,
                          ),
                          decoration: const InputDecoration(
                            hintText: 'Username',
                            hintStyle: TextStyle(
                              color: Color(0xFF938282),
                              fontSize: 13,
                            ),
                            border: InputBorder.none,
                            contentPadding: EdgeInsets.symmetric(
                              horizontal: 16,
                              vertical: 12,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 18),
                      const Text(
                        'Bio',
                        style: TextStyle(
                          color: Color(0xFF938282),
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Container(
                        decoration: BoxDecoration(
                          color: const Color(0xFF4F4E80),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: TextField(
                          controller: _bioController,
                          maxLines: 3,
                          style: const TextStyle(
                            color: Color(0xFFE4CBBF),
                            fontSize: 13,
                          ),
                          decoration: const InputDecoration(
                            hintText: 'Write a short bio...',
                            hintStyle: TextStyle(
                              color: Color(0xFF938282),
                              fontSize: 13,
                            ),
                            border: InputBorder.none,
                            contentPadding: EdgeInsets.symmetric(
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
                _buildSubmitButton('Save', _saveProfile),
                const Spacer(flex: 2),
              ],
            ),
          ),
        ),
      ),
      bottomNavigationBar: _buildSubScreenBottomNav(context, 2),
    );
  }
}

// 9. EKRAN: MY GAMES (412x917 - Played / Wishlist / Likes tamamen dolu)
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
                  games: const [
                    fortniteGame,
                    sekiroGame,
                    eldenRingGame,
                    baldursGate3Game,
                    witcher3Game,
                    godOfWarGame,
                    lolGame,
                  ],
                ),
                const Spacer(flex: 1),
                _buildGameCategorySection(
                  context: context,
                  title: 'Wishlist',
                  games: const [
                    blackMythWukongGame,
                    redDead2Game,
                    itTakesTwoGame,
                    cyberpunkGame,
                    hollowKnightGame,
                    hadesGame,
                  ],
                ),
                const Spacer(flex: 1),
                _buildGameCategorySection(
                  context: context,
                  title: 'Likes',
                  games: const [
                    sekiroGame,
                    eldenRingGame,
                    baldursGate3Game,
                    witcher3Game,
                    hadesGame,
                    portal2Game,
                  ],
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

// 12. EKRAN: REVIEWS (412x917 - Yorumları editleme butonu ile)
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
                  child: ValueListenableBuilder<List<UserReviewEntry>>(
                    valueListenable: userReviewsNotifier,
                    builder: (context, reviews, _) {
                      return ListView.separated(
                        physics: const BouncingScrollPhysics(),
                        padding:
                            const EdgeInsets.fromLTRB(24.0, 4.0, 24.0, 24.0),
                        itemCount: reviews.length,
                        separatorBuilder: (_, _) => const SizedBox(height: 24),
                        itemBuilder: (context, index) {
                          final entry = reviews[index];
                          return _buildUserReviewCard(
                            context: context,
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
  }

  Widget _buildUserReviewCard({
    required BuildContext context,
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
              child: const Padding(
                padding: EdgeInsets.symmetric(horizontal: 6.0, vertical: 4.0),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.edit_outlined,
                      color: Color(0xFFE4CBBF),
                      size: 15,
                    ),
                    SizedBox(width: 4),
                    Text(
                      'Edit',
                      style: TextStyle(
                        color: Color(0xFFE4CBBF),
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
          color: const Color(0xFFE4CBBF),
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
                    entry.comment,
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
        ),
      ],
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
