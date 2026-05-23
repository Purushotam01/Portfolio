class SiteData {
  String name;
  String title;
  String shortIntro;
  String email;
  String phone;
  String github;
  String linkedin;
  List<Map<String, String>> projects;

  SiteData({
    required this.name,
    required this.title,
    required this.shortIntro,
    required this.email,
    required this.phone,
    required this.github,
    required this.linkedin,
    required this.projects,
  });

  // Create from a simple Map (useful later if loading JSON)
  factory SiteData.fromMap(Map<String, dynamic> m) => SiteData(
        name: m['name'] ?? '',
        title: m['title'] ?? '',
        shortIntro: m['shortIntro'] ?? '',
        email: m['email'] ?? '',
        phone: m['phone'] ?? '',
        github: m['github'] ?? '',
        linkedin: m['linkedin'] ?? '',
        projects: (m['projects'] as List<dynamic>?)
                ?.map((e) => Map<String, String>.from(e))
                .toList() ??
            [],
      );
}

// Central, mutable site data instance. Edit the values below to change the whole site.
final siteData = SiteData(
  name: "Purushotam Kumar",
  title: "Flutter Developer | Mobile App Specialist",
  shortIntro:
      "Building real-time voice chat apps, music apps and WebGL gaming modules using Flutter, Firebase, and WebRTC.",
  email: "purushotam608@gmail.com",
  phone: "+91 9060463811",
  github: "https://github.com/Purushotam01",
  linkedin: "https://www.linkedin.com/in/purushotam-kumar-572543211/",
  projects: [
    {
      "title": "My Muze (Music App) [Play Store]",
      "desc":
          "• Music streaming app with playlist creation and offline playback.\n• Integrated Firebase for user data and audio file handling."
    },
    {
      "title": "Buddie Beatz (Music App) [Play Store]",
      "desc":
          "• Social music app enabling users to share and discover tracks.\n• Implemented real-time chat and collaborative playlists."
    },
    {
      "title": "PrabhuBhakti (Astrology App) [Play Store]",
      "desc":
          "• Astrology-based mobile application providing daily horoscopes and spiritual content.\n• Integrated REST APIs with clean Flutter UI and smooth animations."
    },
    {
      "title": "YI App (Member Directory) [Play Store]",
      "desc":
          "• Smart and secure member directory app for managing teams, events, and championships.\n• Allows users to manage member directories and view complete profiles with contact details.\n• Provides access to past and upcoming events, annual championships, and team activities.\n• Displays member birthdays and important dates for better engagement.\n• Features a clean, intuitive, and user-friendly interface."
    },
  ],
);
