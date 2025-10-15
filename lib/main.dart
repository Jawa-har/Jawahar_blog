// lib/main.dart
import 'dart:async';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:shimmer/shimmer.dart';
import 'package:flutter_markdown/flutter_markdown.dart';
import 'package:flutter/services.dart' show rootBundle;

void main() {
  runApp(PortfolioApp());
}

class PortfolioApp extends StatefulWidget {
  @override
  State<PortfolioApp> createState() => _PortfolioAppState();
}

class _PortfolioAppState extends State<PortfolioApp> {
  ThemeMode _themeMode = ThemeMode.light;
  final ScrollController _scrollController = ScrollController();

  // Section keys
  final _aboutKey = GlobalKey();
  final _projectsKey = GlobalKey();
  final _skillsKey = GlobalKey();
  final _educationKey = GlobalKey();
  final _contactKey = GlobalKey();

  // Contact / resume
  final String email = 'jawahar0613@gmail.com';
  final String location = 'Avadi, Chennai-54';
  final String phone = '+91 84388 74535';
  final String resumeWebPath = 'assets/images/resume.pdf';

  // Shimmer loading flag
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    // simulate data loading for 2 seconds
    Future.delayed(Duration(seconds: 2), () {
      setState(() {
        _isLoading = false;
      });
    });
  }

  void _scrollTo(GlobalKey key) {
    final ctx = key.currentContext;
    if (ctx != null) {
      Scrollable.ensureVisible(ctx,
          duration: Duration(milliseconds: 600), curve: Curves.easeInOut);
    }
  }

  Future<void> _openResume() async {
    final url = resumeWebPath;
    try {
      if (kIsWeb) {
        await launchUrl(Uri.parse(url), webOnlyWindowName: '_blank');
      } else {
        final uri = Uri.parse(url);
        if (await canLaunchUrl(uri)) {
          await launchUrl(uri);
        } else {
          final mailto = Uri(
            scheme: 'mailto',
            path: email,
            queryParameters: {
              'subject': 'Resume request',
              'body': 'Please send me your resume.'
            },
          );
          await launchUrl(mailto);
        }
      }
    } catch (e) {}
  }

  double horizontalPaddingForWidth(double w) {
    if (w > 1200) return 120;
    if (w > 900) return 80;
    if (w > 700) return 48;
    return 24;
  }

  @override
  Widget build(BuildContext context) {
    final primary = Colors.deepOrange;
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Jawahar — Flutter Developer',
      theme: ThemeData(
        brightness: Brightness.light,
        primarySwatch: Colors.deepOrange,
        textTheme: GoogleFonts.poppinsTextTheme(Theme.of(context).textTheme),
        scaffoldBackgroundColor: Color(0xFFF7F7FB),
      ),
      darkTheme: ThemeData(
        brightness: Brightness.dark,
        primarySwatch: Colors.deepOrange,
        textTheme: GoogleFonts.poppinsTextTheme(Theme.of(context).textTheme),
      ),
      themeMode: _themeMode,
      home: Builder(builder: (ctx) {
        final width = MediaQuery.of(ctx).size.width;
        final isSmall = width < 760;
        return Scaffold(
          drawer: isSmall ? _buildDrawer(ctx) : null,
          appBar: PreferredSize(
            preferredSize: Size.fromHeight(72),
            child: _buildAppBar(ctx, isSmall),
          ),
          body: LayoutBuilder(builder: (context, constraints) {
            final w = constraints.maxWidth;
            final paddingH = horizontalPaddingForWidth(w);
            return SingleChildScrollView(
              controller: _scrollController,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // HERO
                  Container(
                    padding: EdgeInsets.symmetric(
                        vertical: 48, horizontal: paddingH),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [primary.shade400, primary.shade200],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                    ),
                    child: _isLoading
                        ? HeroShimmer()
                        : w > 900
                            ? HeroWide(
                                openResume: _openResume,
                                email: email,
                                phone: phone,
                                location: location,
                              )
                            : HeroNarrow(
                                openResume: _openResume,
                                email: email,
                                phone: phone,
                                location: location,
                              ),
                  ),

                  // ABOUT
                  _buildAboutSection(w, paddingH),

                  // PROJECTS
                  _buildProjectsSection(w, paddingH),

                  // SKILLS
                  _buildSkillsSection(w, paddingH),

                  // EDUCATION
                  _buildEducationSection(w, paddingH),

                  // CONTACT
                  _buildContactSection(w, paddingH),
                ],
              ),
            );
          }),
        );
      }),
    );
  }

  // ---------------- Sections ---------------- //

  Widget _buildDrawer(BuildContext ctx) {
    return Drawer(
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ListTile(
                title: Text('Jawahar M',
                    style: TextStyle(fontWeight: FontWeight.bold)),
                subtitle: Text('Flutter Developer'),
              ),
              Divider(),
              _drawerButton(ctx, Icons.person, 'About', _aboutKey),
              _drawerButton(ctx, Icons.work, 'Projects', _projectsKey),
              _drawerButton(ctx, Icons.auto_graph, 'Skills', _skillsKey),
              _drawerButton(ctx, Icons.school, 'Education', _educationKey),
              _drawerButton(ctx, Icons.contact_mail, 'Contact', _contactKey),
              _drawerButton(ctx, Icons.article, 'Blog', null, openBlog: true),
              Spacer(),
              ListTile(
                leading: Icon(_themeMode == ThemeMode.light
                    ? Icons.dark_mode
                    : Icons.light_mode),
                title: Text('Toggle theme'),
                onTap: () => setState(() => _themeMode =
                    _themeMode == ThemeMode.light
                        ? ThemeMode.dark
                        : ThemeMode.light),
              ),
              ListTile(
                leading: Icon(Icons.download),
                title: Text('Download Resume'),
                onTap: () {
                  Navigator.pop(ctx);
                  _openResume();
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  ListTile _drawerButton(
      BuildContext ctx, IconData icon, String label, GlobalKey? key,
      {bool openBlog = false}) {
    return ListTile(
      leading: Icon(icon),
      title: Text(label),
      onTap: () {
        Navigator.pop(ctx);
        if (openBlog) {
          Navigator.push(
              ctx,
              MaterialPageRoute(
                  builder: (_) =>
                      BlogScreen(postPath: 'assets/posts/post1.md')));
        } else if (key != null) {
          _scrollTo(key);
        }
      },
    );
  }

  Widget _buildAppBar(BuildContext ctx, bool isSmall) {
    final primary = Colors.deepOrange;
    return PreferredSize(
      preferredSize: Size.fromHeight(72),
      child: AnimatedContainer(
        duration: Duration(milliseconds: 300),
        color: Theme.of(ctx).scaffoldBackgroundColor,
        child: SafeArea(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 18, vertical: 10),
            child: Row(
              children: [
                GestureDetector(
                  onTap: () => _scrollController.animateTo(0,
                      duration: Duration(milliseconds: 600),
                      curve: Curves.ease),
                  child: Row(
                    children: [
                      CircleAvatar(
                        radius: 22,
                        backgroundColor: primary,
                        child: Text('J',
                            style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold)),
                      ),
                      SizedBox(width: 12),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text('Jawahar M',
                              style: TextStyle(fontWeight: FontWeight.bold)),
                          Text('Flutter Developer',
                              style:
                                  TextStyle(fontSize: 12, color: Colors.grey)),
                        ],
                      ),
                    ],
                  ),
                ),
                Spacer(),
                if (!isSmall)
                  Row(children: [
                    _NavButton(
                        label: 'About', onTap: () => _scrollTo(_aboutKey)),
                    _NavButton(
                        label: 'Projects',
                        onTap: () => _scrollTo(_projectsKey)),
                    _NavButton(
                        label: 'Skills', onTap: () => _scrollTo(_skillsKey)),
                    _NavButton(
                        label: 'Education',
                        onTap: () => _scrollTo(_educationKey)),
                    _NavButton(
                        label: 'Contact', onTap: () => _scrollTo(_contactKey)),
                    _NavButton(
                        label: 'Blog',
                        onTap: () {
                          Navigator.push(
                              ctx,
                              MaterialPageRoute(
                                  builder: (_) => BlogScreen(
                                      postPath: 'assets/posts/post1.md')));
                        }),
                    SizedBox(width: 12),
                    IconButton(
                      tooltip: 'Toggle theme',
                      onPressed: () => setState(() => _themeMode =
                          _themeMode == ThemeMode.light
                              ? ThemeMode.dark
                              : ThemeMode.light),
                      icon: Icon(_themeMode == ThemeMode.light
                          ? Icons.dark_mode
                          : Icons.light_mode),
                    ),
                    SizedBox(width: 8),
                    ConstrainedBox(
                      constraints: BoxConstraints(maxWidth: 150),
                      child: ElevatedButton.icon(
                        onPressed: _openResume,
                        icon: Icon(Icons.download, size: 18),
                        label: Text('Resume', overflow: TextOverflow.ellipsis),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: primary,
                          padding: EdgeInsets.symmetric(
                              horizontal: 10, vertical: 10),
                          minimumSize: Size(0, 40),
                          tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                        ),
                      ),
                    ),
                  ])
                else
                  Builder(builder: (bctx) {
                    return Row(children: [
                      IconButton(
                        tooltip: 'Toggle theme',
                        onPressed: () => setState(() => _themeMode =
                            _themeMode == ThemeMode.light
                                ? ThemeMode.dark
                                : ThemeMode.light),
                        icon: Icon(_themeMode == ThemeMode.light
                            ? Icons.dark_mode
                            : Icons.light_mode),
                      ),
                      IconButton(
                        icon: Icon(Icons.menu),
                        onPressed: () => Scaffold.of(bctx).openDrawer(),
                      ),
                    ]);
                  }),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildAboutSection(double w, double paddingH) {
    return Container(
      key: _aboutKey,
      padding: EdgeInsets.symmetric(vertical: 36, horizontal: paddingH),
      child: _isLoading
          ? Column(
              children: List.generate(
                  4,
                  (_) => const Padding(
                        padding: EdgeInsets.only(bottom: 12),
                        child: ShimmerBox(width: double.infinity, height: 18),
                      )),
            )
          : Flex(
              direction: w > 900 ? Axis.horizontal : Axis.vertical,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  flex: w > 900 ? 6 : 1,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SectionTitle(title: 'About Me'),
                      SizedBox(height: 12),
                      const Text(
                        'Proactive Flutter developer with proven expertise in crafting high-performance cross-platform mobile applications. Adept at Flutter/Dart, API integration, and payment solutions. I build clean UIs, implement robust state management, and ship production-ready apps.',
                        style: TextStyle(fontSize: 16, height: 1.5),
                      ),
                      SizedBox(height: 14),
                      const Wrap(
                        spacing: 10,
                        runSpacing: 8,
                        children: [
                          Chip(
                              label: Text('Flutter'),
                              avatar: Icon(Icons.flutter_dash, size: 18)),
                          Chip(label: Text('Dart')),
                          Chip(label: Text('Firebase')),
                          Chip(label: Text('GetX / BloC')),
                          Chip(label: Text('Razorpay / UPI / Stripe')),
                          Chip(label: Text('SQLite & Firestore')),
                        ],
                      ),
                      const SizedBox(height: 16),
                      Wrap(
                        spacing: 12,
                        runSpacing: 8,
                        children: [
                          ElevatedButton.icon(
                              onPressed: _openResume,
                              icon: const Icon(Icons.download),
                              label: const Text('Download Resume')),
                          OutlinedButton.icon(
                              onPressed: () => _scrollTo(_projectsKey),
                              icon: const Icon(Icons.work),
                              label: const Text('View Projects')),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
    );
  }

  Widget _buildProjectsSection(double w, double paddingH) {
    return Container(
      key: _projectsKey,
      padding: EdgeInsets.symmetric(vertical: 36, horizontal: paddingH),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SectionTitle(title: 'Selected Projects'),
          const SizedBox(height: 16),
          LayoutBuilder(builder: (c, pc) {
            final maxW = pc.maxWidth;
            int columns = maxW > 1100 ? 2 : (maxW > 700 ? 2 : 1);
            const gutter = 24.0;
            final cardWidth = (maxW - (gutter * (columns - 1))) / columns;
            const cardHeight = 260.0;

            if (_isLoading) {
              return Wrap(
                spacing: gutter,
                runSpacing: gutter,
                children: List.generate(
                    4,
                    (_) => SizedBox(
                        width: cardWidth,
                        height: cardHeight,
                        child: ProjectCardShimmer())),
              );
            }

            final projects = [
              const ProjectCard(
                title: 'Book Local',
                subtitle: 'Real-time news & appointment bookings / healthcare',
                bullets: [
                  'Designed, developed, and deployed a real-time news & appointment app.',
                  'Video & in-person consultation booking flow.',
                  'Firebase Realtime & Firestore for data, push notifications.',
                ],
                tech: 'Flutter · Firebase · REST APIs · Stripe/Razorpay',
              ),
              const ProjectCard(
                title: 'Spot Fitness',
                subtitle: 'Social fitness discovery app',
                bullets: [
                  'Built social features to discover, join, and track local fitness events.',
                  'Realtime updates & location-based services.',
                ],
                tech: 'Flutter · Google Maps · Firebase',
              ),
              const ProjectCard(
                title: 'Hovee (Rental App)',
                subtitle: 'Advanced property search & nearby amenities',
                bullets: [
                  'Custom property search filters, bookmarking, and messaging.',
                  'Similar UX patterns to marketplace rental apps.',
                ],
                tech: 'Flutter · Provider · Cloud Firestore',
              ),
              const ProjectCard(
                title: 'Attendance Management',
                subtitle: 'School/College attendance tracking app',
                bullets: [
                  'Teacher-facing attendance tools and parent monitoring.',
                  'Detailed reports and exportable summaries.',
                ],
                tech: 'Flutter · Local DB · Firebase',
              ),
            ];

            return Wrap(
              spacing: gutter,
              runSpacing: gutter,
              children: projects
                  .map((p) =>
                      SizedBox(width: cardWidth, height: cardHeight, child: p))
                  .toList(),
            );
          }),
        ],
      ),
    );
  }

  Widget _buildSkillsSection(double w, double paddingH) {
    return Container(
      key: _skillsKey,
      padding: EdgeInsets.symmetric(vertical: 36, horizontal: paddingH),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        const SectionTitle(title: 'Skills'),
        const SizedBox(height: 14),
        LayoutBuilder(builder: (c, pc) {
          final maxW = pc.maxWidth;
          final isWide = maxW > 1000;
          final double availableForBar = isWide ? (maxW / 2) - 200 : maxW - 160;
          final safeBarWidth = availableForBar.clamp(120.0, 420.0);

          if (_isLoading) {
            return Column(
                children:
                    List.generate(6, (_) => SkillShimmer(width: safeBarWidth)));
          }

          return Wrap(spacing: 18, runSpacing: 18, children: [
            AnimatedSkill(name: 'Flutter', level: 0.95, barWidth: safeBarWidth),
            AnimatedSkill(name: 'Dart', level: 0.90, barWidth: safeBarWidth),
            AnimatedSkill(
                name: 'Firebase', level: 0.82, barWidth: safeBarWidth),
            AnimatedSkill(
                name: 'GetX / BloC', level: 0.85, barWidth: safeBarWidth),
            AnimatedSkill(
                name: 'REST APIs', level: 0.86, barWidth: safeBarWidth),
            AnimatedSkill(
                name: 'Payments integration',
                level: 0.75,
                barWidth: safeBarWidth),
          ]);
        }),
        const SizedBox(height: 18),
        SectionSubtitle(title: 'Soft Skills'),
        SizedBox(height: 10),
        const Wrap(spacing: 12, children: [
          Chip(label: Text('Problem-solving')),
          Chip(label: Text('Communication')),
          Chip(label: Text('Collaboration')),
          Chip(label: Text('Time Management')),
        ]),
      ]),
    );
  }

  Widget _buildEducationSection(double w, double paddingH) {
    return Container(
      key: _educationKey,
      padding: EdgeInsets.symmetric(vertical: 36, horizontal: paddingH),
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SectionTitle(title: 'Education'),
          SizedBox(height: 16),
          Text('B.Tech in Computer Science, SRM University (2016-2020)'),
          SizedBox(height: 8),
          Text(
              'High School: Jaigopal Garodia Vivekanda Vidyala School, Chennai (2014-2016)'),
        ],
      ),
    );
  }

  Widget _buildContactSection(double w, double paddingH) {
    return Container(
      key: _contactKey,
      padding: EdgeInsets.symmetric(vertical: 36, horizontal: paddingH),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        const SectionTitle(title: 'Contact Me'),
        const SizedBox(height: 14),
        Wrap(
          spacing: 24,
          runSpacing: 12,
          children: [
            ContactCard(
                icon: Icons.email,
                label: 'Email',
                value: email,
                onTap: () async {
                  await launchUrl(Uri.parse('mailto:$email'));
                }),
            ContactCard(
                icon: Icons.phone,
                label: 'Phone',
                value: phone,
                onTap: () async {
                  await launchUrl(Uri.parse('tel:$phone'));
                }),
            ContactCard(
                icon: Icons.location_pin, label: 'Location', value: location),
          ],
        ),
        const SizedBox(height: 16),
        ElevatedButton.icon(
          onPressed: _openResume,
          icon: Icon(Icons.download),
          label: Text('Download Resume'),
        ),
      ]),
    );
  }
}

// ---------------- Widgets ---------------- //

class _NavButton extends StatelessWidget {
  final String label;
  final VoidCallback onTap;
  const _NavButton({required this.label, required this.onTap});
  @override
  Widget build(BuildContext context) {
    return TextButton(
        onPressed: onTap,
        child: Text(label,
            style: TextStyle(
                fontWeight: FontWeight.w500,
                color: Theme.of(context).textTheme.bodyLarge?.color)));
  }
}

// Hero wide / narrow
class HeroWide extends StatelessWidget {
  final VoidCallback openResume;
  final String email, phone, location;
  const HeroWide(
      {required this.openResume,
      required this.email,
      required this.phone,
      required this.location});
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child:
              Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text('Hi! I am Jawahar',
                style: Theme.of(context)
                    .textTheme
                    .bodyMedium!
                    .copyWith(color: Colors.white)),
            SizedBox(height: 12),
            Text(
                'Flutter Developer | Cross-platform apps | Firebase | Payment integration',
                style: TextStyle(color: Colors.white70, fontSize: 16)),
            SizedBox(height: 20),
            ElevatedButton.icon(
              onPressed: openResume,
              icon: Icon(Icons.download),
              label: Text('Download Resume'),
              style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.white,
                  foregroundColor: Colors.deepOrange),
            ),
          ]),
        ),
        SizedBox(width: 40),
        CircleAvatar(
          radius: 80,
          backgroundColor: Colors.white,
          child: ClipOval(
            child: Image.asset(
              'assets/images/jawahar_pic.jpg',
              width: 160, // should be 2 * radius
              height: 160,
              fit: BoxFit.cover, // ensures full coverage
            ),
          ),
        ),
      ],
    );
  }
}

class HeroNarrow extends StatelessWidget {
  final VoidCallback openResume;
  final String email, phone, location;
  const HeroNarrow(
      {required this.openResume,
      required this.email,
      required this.phone,
      required this.location});
  @override
  Widget build(BuildContext context) {
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text('Hi! I am Jawahar',
          style: Theme.of(context)
              .textTheme
              .bodyMedium!
              .copyWith(color: Colors.white)),
      SizedBox(height: 12),
      Text(
          'Flutter Developer | Cross-platform apps | Firebase | Payment integration',
          style: TextStyle(color: Colors.white70, fontSize: 14)),
      SizedBox(height: 20),
      ElevatedButton.icon(
        onPressed: openResume,
        icon: Icon(Icons.download),
        label: Text('Download Resume'),
        style: ElevatedButton.styleFrom(
            backgroundColor: Colors.white, foregroundColor: Colors.deepOrange),
      ),
      SizedBox(height: 20),
      Center(
          child: CircleAvatar(
              radius: 60,
              backgroundColor: Colors.white,
              child: Icon(Icons.person, size: 60, color: Colors.deepOrange)))
    ]);
  }
}

// Shimmer
class HeroShimmer extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: Colors.white30,
      highlightColor: Colors.white60,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(height: 28, width: 180, color: Colors.white),
          SizedBox(height: 12),
          Container(height: 18, width: 320, color: Colors.white),
          SizedBox(height: 12),
          Container(height: 18, width: 280, color: Colors.white),
          SizedBox(height: 20),
          Container(height: 42, width: 140, color: Colors.white),
        ],
      ),
    );
  }
}

// Section title
class SectionTitle extends StatelessWidget {
  final String title;
  const SectionTitle({required this.title});
  @override
  Widget build(BuildContext context) {
    return Text(title,
        style: Theme.of(context)
            .textTheme
            .titleMedium!
            .copyWith(fontWeight: FontWeight.bold));
  }
}

class SectionSubtitle extends StatelessWidget {
  final String title;
  const SectionSubtitle({required this.title});
  @override
  Widget build(BuildContext context) {
    return Text(title,
        style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500));
  }
}

// Shimmer boxes
class ShimmerBox extends StatelessWidget {
  final double width, height;
  const ShimmerBox({required this.width, required this.height});
  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: Colors.grey[300]!,
      highlightColor: Colors.grey[100]!,
      child: Container(width: width, height: height, color: Colors.grey[300]),
    );
  }
}

// Projects
class ProjectCard extends StatelessWidget {
  final String title, subtitle, tech;
  final List<String> bullets;
  const ProjectCard(
      {required this.title,
      required this.subtitle,
      required this.bullets,
      required this.tech});
  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      child: Padding(
        padding: EdgeInsets.all(12),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(title,
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
          SizedBox(height: 4),
          Text(subtitle,
              style: TextStyle(fontSize: 13, color: Colors.grey[700])),
          SizedBox(height: 6),
          ...bullets.map((b) => Padding(
                padding: const EdgeInsets.only(bottom: 4),
                child: Row(children: [
                  Icon(Icons.check, size: 14),
                  SizedBox(width: 6),
                  Expanded(child: Text(b, style: TextStyle(fontSize: 12)))
                ]),
              )),
          Spacer(),
          Text(tech,
              style: TextStyle(
                  fontSize: 11,
                  fontStyle: FontStyle.italic,
                  color: Colors.grey[600])),
        ]),
      ),
    );
  }
}

class ProjectCardShimmer extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return ShimmerBox(width: double.infinity, height: double.infinity);
  }
}

// Skills
class AnimatedSkill extends StatelessWidget {
  final String name;
  final double level;
  final double barWidth;
  const AnimatedSkill(
      {required this.name, required this.level, required this.barWidth});
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        SizedBox(width: 80, child: Text(name)),
        SizedBox(width: 8),
        Stack(
          children: [
            Container(width: barWidth, height: 8, color: Colors.grey[300]),
            Container(
                width: barWidth * level, height: 8, color: Colors.deepOrange),
          ],
        ),
        SizedBox(width: 6),
        Text('${(level * 100).toInt()}%'),
      ],
    );
  }
}

class SkillShimmer extends StatelessWidget {
  final double width;
  const SkillShimmer({required this.width});
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: ShimmerBox(width: width, height: 12),
    );
  }
}

// Contact Card
class ContactCard extends StatelessWidget {
  final IconData icon;
  final String label, value;
  final VoidCallback? onTap;
  const ContactCard(
      {required this.icon,
      required this.label,
      required this.value,
      this.onTap});
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Card(
        child: Padding(
          padding: EdgeInsets.symmetric(vertical: 14, horizontal: 16),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, size: 20),
              SizedBox(width: 8),
              Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(label,
                    style: TextStyle(fontSize: 12, color: Colors.grey[600])),
                SizedBox(height: 2),
                Text(value, style: TextStyle(fontWeight: FontWeight.w500)),
              ])
            ],
          ),
        ),
      ),
    );
  }
}

// ---------------- Blog Screen ----------------
class BlogScreen extends StatelessWidget {
  final String postPath;
  const BlogScreen({required this.postPath});

  Future<String> _loadPost() async => await rootBundle.loadString(postPath);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Blog')),
      body: FutureBuilder<String>(
        future: _loadPost(),
        builder: (context, snapshot) {
          if (!snapshot.hasData)
            return Center(child: CircularProgressIndicator());
          return Markdown(
            data: snapshot.data!,
            styleSheet: MarkdownStyleSheet.fromTheme(Theme.of(context)),
          );
        },
      ),
    );
  }
}
