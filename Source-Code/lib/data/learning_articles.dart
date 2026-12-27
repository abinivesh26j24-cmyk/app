import 'package:flutter/material.dart';

/// A structured section inside a Traceva educational article.
class ArticleSection {
  const ArticleSection({
    required this.heading,
    required this.body,
    this.bullets = const [],
  });

  final String heading;
  final String body;
  final List<String> bullets;
}

/// Complete readable educational article model.
class LearningArticle {
  const LearningArticle({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.category,
    required this.readTime,
    required this.icon,
    required this.keyTakeaway,
    required this.sections,
  });

  final String id;
  final String title;
  final String subtitle;
  final String category;
  final String readTime;
  final IconData icon;
  final String keyTakeaway;
  final List<ArticleSection> sections;
}

class LearningArticlesData {
  LearningArticlesData._();

  static const List<LearningArticle> articles = [
    LearningArticle(
      id: 'understanding_footprint',
      title: 'Understanding Your Digital Footprint',
      subtitle:
          'A calm, jargon-free look at the trail you leave online every day.',
      category: 'Know',
      readTime: '4 min read',
      icon: Icons.directions_walk_rounded,
      keyTakeaway:
          'You do not need to quit the internet to protect your privacy — small, consistent habits make the biggest difference.',
      sections: [
        ArticleSection(
          heading: 'Every click leaves a quiet clue',
          body:
              'Just like footsteps in wet sand, everyday online actions create a record. Some clues are easy to see, like a public photo. Others happen quietly in the background while you browse.',
        ),
        ArticleSection(
          heading: 'Active vs. passive trails',
          body:
              'Knowing the two types helps you focus your energy where it counts most:',
          bullets: [
            'Active footprint: posts, comments, likes, reviews, and sign-up forms you submit on purpose.',
            'Passive footprint: IP addresses, browser cookies, device details, and visit history logged automatically.',
          ],
        ),
        ArticleSection(
          heading: 'Easy first steps',
          body:
              'Start by searching your own name online once, tightening audience settings on social media, and deleting one old account you no longer use.',
        ),
      ],
    ),
    LearningArticle(
      id: 'how_data_collected',
      title: 'How Websites & Apps Collect Data',
      subtitle:
          'Why free apps ask for permissions and how trackers connect the dots.',
      category: 'Know',
      readTime: '5 min read',
      icon: Icons.hub_rounded,
      keyTakeaway:
          'Most data collection happens through small, routine signals combined over time — not a single dramatic moment.',
      sections: [
        ArticleSection(
          heading: 'Cookies and cross-site trackers',
          body:
              'Essential cookies keep you signed in and remember your cart. Third-party trackers, however, follow you across different websites to build an interest profile for targeted ads.',
        ),
        ArticleSection(
          heading: 'Permissions you grant once',
          body:
              'Many apps ask for broad access during onboarding and keep it indefinitely unless you review it later:',
          bullets: [
            'Set Location to "While using the app" or approximate.',
            'Turn off Contacts, Microphone, or Camera for apps that do not need them.',
            'Uninstall apps you have not opened in several months.',
          ],
        ),
        ArticleSection(
          heading: 'Choosing what feels right',
          body:
              'Tapping "Reject non-essential" on cookie banners and keeping browser tracking protection turned on cuts passive collection immediately.',
        ),
      ],
    ),
    LearningArticle(
      id: 'social_media_privacy',
      title: 'Making Social Media More Private',
      subtitle:
          'Simple adjustments that keep your posts with the people you trust.',
      category: 'Control',
      readTime: '4 min read',
      icon: Icons.visibility_off_rounded,
      keyTakeaway:
          'Treat every public post as permanent — share private moments only with trusted circles.',
      sections: [
        ArticleSection(
          heading: 'Check who can see your profile',
          body:
              'Switch default post visibility from Public to Friends or Close Friends. Review past posts occasionally if you have had the account for years.',
        ),
        ArticleSection(
          heading: 'Smart sharing habits',
          body:
              'A few quick habits prevent accidental oversharing:',
          bullets: [
            'Turn on manual approval before tagged photos appear on your profile.',
            'Post travel photos after you return rather than sharing live locations.',
            'Avoid photos showing boarding passes, ID cards, or home addresses.',
          ],
        ),
        ArticleSection(
          heading: 'Limit search indexing',
          body:
              'Most platforms include a setting to hide your profile from external search engines. Turning it off gives you immediate extra breathing room.',
        ),
      ],
    ),
    LearningArticle(
      id: 'passwords_and_2fa',
      title: 'Passwords, 2FA, and Safer Logins',
      subtitle:
          'Build stronger account protection without memorizing dozens of codes.',
      category: 'Protect',
      readTime: '5 min read',
      icon: Icons.password_rounded,
      keyTakeaway:
          'Enabling 2FA on your primary email is the single highest-impact security step most people can take.',
      sections: [
        ArticleSection(
          heading: 'Why unique passwords matter',
          body:
              'When one website suffers a data breach, leaked passwords are automatically tested on other popular services. Unique passwords stop that domino effect instantly.',
        ),
        ArticleSection(
          heading: 'Practical login upgrades',
          body:
              'Focus on simplicity so your security habits stick:',
          bullets: [
            'Use passphrases of 3–4 random words (12+ characters total).',
            'Use a trusted password manager to generate and store logins.',
            'Enable Two-Factor Authentication (2FA) using an authenticator app.',
          ],
        ),
        ArticleSection(
          heading: 'Watch for urgent scams',
          body:
              'Even strong passwords can be tricked by fake login links. Pause when a message pressures you to act fast, and open the official app directly instead.',
        ),
      ],
    ),
  ];
}
