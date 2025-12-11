import 'package:afnan_portfolio/snackbar.dart';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

void main() {
  runApp(const PortfolioApp());
}

class PortfolioApp extends StatelessWidget {
  const PortfolioApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Portfolio',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        primarySwatch: Colors.blue,
      ),
      home: const PortfolioHero(),
    );
  }
}

class PortfolioHero extends StatefulWidget {
  const PortfolioHero({Key? key}) : super(key: key);

  @override
  State<PortfolioHero> createState() => _PortfolioHeroState();
}

class _PortfolioHeroState extends State<PortfolioHero>
    with SingleTickerProviderStateMixin {
  late AnimationController _pulseController;
  String _selectedSkillFilter = 'All';
  String _selectedProjectFilter = 'All';

  @override
  void initState() {
    super.initState();
    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _pulseController.dispose();
    super.dispose();
  }

  // --------- RESPONSIVE HELPERS ----------

  bool get _isMobile {
    final w = MediaQuery.of(context).size.width;
    return w < 700;
  }

  double _horizontalPadding() {
    final w = MediaQuery.of(context).size.width;
    if (w < 600) return 16;
    if (w < 1000) return 24;
    return 80;
  }

  /// Helper method to launch external URLs
  Future<void> _launchUrl(String url) async {
    final uri = Uri.parse(url);
    if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Could not open $url')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFF1a1a1a), Color(0xFF000000), Color(0xFF1a1a1a)],
          ),
        ),
        child: SingleChildScrollView(
          child: Column(
            children: [
              _buildNavigation(),
              _buildHeroSection(),
              _buildAboutSection(),
              _buildWhatIDoSection(),
              _buildResumeSection(),
              _buildSkillsSection(),
              _buildProjectsSection(),
              _buildServicesSection(),
              _buildContactSection(),
            ],
          ),
        ),
      ),
    );
  }

  // ----------------- NAVIGATION BAR -----------------

  Widget _buildNavigation() {
    final isMobile = _isMobile;
    final padding = EdgeInsets.symmetric(
      horizontal: _horizontalPadding(),
      vertical: isMobile ? 12 : 24,
    );

    final navLinks = Wrap(
      spacing: 24,
      runSpacing: 8,
      alignment: WrapAlignment.center,
      children: [
        _buildNavLink(
          'LinkedIn',
          'https://www.linkedin.com/in/afnan-asnu0099',
        ),
        _buildNavLink(
          'GitHub',
          'https://github.com/afnxn099',
        ),
        _buildNavLink(
          'Indeed',
          'https://www.indeed.com/career/your-profile',
        ),
        _buildNavLink(
          'Figma',
          'https://www.figma.com/files/team/1218130360177908757/recents-and-sharing?fuid=1218130346032510957',
        ),
        _buildContactButton(),
      ],
    );

    return Padding(
      padding: padding,
      child: isMobile
          ? Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          SizedBox(
            height: 70,
            width: 90,
            child: Image.asset('assets/images/flutterlogo.png'),
          ),
          const SizedBox(height: 16),
          navLinks,
        ],
      )
          : Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          SizedBox(
            height: 100,
            width: 120,
            child: Image.asset('assets/images/flutterlogo.png'),
          ),
          navLinks,
        ],
      ),
    );
  }

  Widget _buildNavLink(String text, String url) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: () => _launchUrl(url),
        child: AnimatedDefaultTextStyle(
          duration: const Duration(milliseconds: 150),
          style: const TextStyle(
            color: Colors.grey,
            fontSize: 16,
          ),
          child: Text(text),
        ),
      ),
    );
  }

  Widget _buildContactButton() {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: InkWell(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (BuildContext context) {
                return MySnack();
              },
            ),
          );
        },
        borderRadius: BorderRadius.circular(25),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
          decoration: BoxDecoration(
            color: const Color(0xFFFFD700),
            borderRadius: BorderRadius.circular(25),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.3),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: const Text(
            'Contact',
            style: TextStyle(
              color: Colors.black,
              fontWeight: FontWeight.w600,
              fontSize: 14,
            ),
          ),
        ),
      ),
    );
  }

  // ----------------- HERO SECTION -----------------

  Widget _buildHeroSection() {
    final isMobile = _isMobile;
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: _horizontalPadding(),
        vertical: isMobile ? 40 : 60,
      ),
      child: LayoutBuilder(
        builder: (context, constraints) {
          if (constraints.maxWidth > 900) {
            return SizedBox(
              height: MediaQuery.of(context).size.height - 120,
              child: Row(
                children: [
                  Expanded(child: _buildLeftContent()),
                  const SizedBox(width: 40),
                  Expanded(child: _buildRightContent()),
                ],
              ),
            );
          } else {
            return Column(
              children: [
                _buildLeftContent(),
                const SizedBox(height: 40),
                _buildRightContent(),
              ],
            );
          }
        },
      ),
    );
  }

  Widget _buildLeftContent() {
    final width = MediaQuery.of(context).size.width;
    final isMobile = _isMobile;

    final nameFont = isMobile ? 40.0 : 92.0;
    final roleFont = isMobile ? 20.0 : 32.0;
    final countryFont = isMobile ? 22.0 : 36.0;
    final descriptionMaxWidth = isMobile ? double.infinity : 600.0;

    return Column(
      crossAxisAlignment:
      isMobile ? CrossAxisAlignment.center : CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Row(
          mainAxisSize: isMobile ? MainAxisSize.min : MainAxisSize.max,
          mainAxisAlignment:
          isMobile ? MainAxisAlignment.center : MainAxisAlignment.start,
          children: [
            FadeTransition(
              opacity: _pulseController,
              child: Container(
                width: 12,
                height: 12,
                decoration: const BoxDecoration(
                  color: Colors.red,
                  shape: BoxShape.circle,
                ),
              ),
            ),
            const SizedBox(width: 8),
            const Text(
              'Available For Work',
              style: TextStyle(color: Colors.grey, fontSize: 14),
            ),
          ],
        ),
        const SizedBox(height: 24),
        Text(
          'AFNAN A',
          textAlign: isMobile ? TextAlign.center : TextAlign.start,
          style: TextStyle(
            fontSize: nameFont,
            fontWeight: FontWeight.bold,
            letterSpacing: -1,
            height: 1.1,
          ),
        ),
        const SizedBox(height: 16),
        Wrap(
          crossAxisAlignment: WrapCrossAlignment.center,
          alignment: isMobile ? WrapAlignment.center : WrapAlignment.start,
          children: [
            Text('—', style: TextStyle(fontSize: roleFont, color: Colors.grey)),
            const SizedBox(width: 8),
            Text(
              'Flutter Developer',
              style: TextStyle(
                fontSize: roleFont,
                fontWeight: FontWeight.w600,
                color: const Color(0xFFFFD700),
              ),
            ),
            Text(
              ', India',
              style: TextStyle(
                fontSize: countryFont,
                fontWeight: FontWeight.w600,
                color: Colors.grey,
              ),
            ),
          ],
        ),
        const SizedBox(height: 24),
        ConstrainedBox(
          constraints: BoxConstraints(maxWidth: descriptionMaxWidth),
          child: const Text(
            'Creative UI/UX Designer & Flutter Developer specializing in modern app design, interactive layouts, and high-quality mobile application development using Flutter.',
            style: TextStyle(fontSize: 16, color: Colors.grey, height: 1.6),
            textAlign: TextAlign.start,
          ),
        ),
        const SizedBox(height: 24),
        Align(
          alignment:
          isMobile ? Alignment.center : Alignment.centerLeft,
          child: MouseRegion(
            cursor: SystemMouseCursors.click,
            child: GestureDetector(
              onTap: () {
                _launchUrl('mailto:your-email@example.com');
              },
              child: Container(
                padding:
                const EdgeInsets.symmetric(horizontal: 32, vertical: 12),
                decoration: BoxDecoration(
                  color: const Color(0xFFFFD700),
                  borderRadius: BorderRadius.circular(30),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFFFFD700).withOpacity(0.3),
                      blurRadius: 20,
                      offset: const Offset(0, 8),
                    ),
                  ],
                ),
                child: const Text(
                  'Hire Me',
                  style: TextStyle(
                    color: Colors.black,
                    fontWeight: FontWeight.w600,
                    fontSize: 16,
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildRightContent() {
    final isMobile = _isMobile;
    return Padding(
      padding: EdgeInsets.only(top: isMobile ? 16 : 0),
      child: Image.asset(
        'assets/images/pro.png',
        height: isMobile ? 300 : 400,
        fit: BoxFit.contain,
      ),
    );
  }

  // ----------------- ABOUT SECTION -----------------

  Widget _buildAboutSection() {
    final isMobile = _isMobile;
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(
        horizontal: _horizontalPadding(),
        vertical: isMobile ? 60 : 100,
      ),
      child: Column(
        crossAxisAlignment:
        isMobile ? CrossAxisAlignment.center : CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment:
            isMobile ? MainAxisAlignment.center : MainAxisAlignment.start,
            children: [
              Container(
                width: 8,
                height: 8,
                decoration: const BoxDecoration(
                  color: Color(0xFFFFD700),
                  shape: BoxShape.circle,
                ),
              ),
              const SizedBox(width: 12),
              const Text(
                'ABOUT ME',
                style: TextStyle(
                  color: Color(0xFFFFD700),
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 2,
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),
          Align(
            alignment:
            isMobile ? Alignment.center : Alignment.centerLeft,
            child: ConstrainedBox(
              constraints:
              BoxConstraints(maxWidth: isMobile ? 500 : 800),
              child:  RichText(
                textAlign: TextAlign.left,
                text: TextSpan(
                  style: TextStyle(
                    fontSize: 30,
                    fontWeight: FontWeight.w600,
                    height: 1.3,
                  ),
                  children: [
                    TextSpan(
                      text:
                      'My Experience And Expertise With\nDesign Tools Used ',
                      style: TextStyle(color: Colors.white),
                    ),
                    TextSpan(
                      text: 'Through Out My\nCareer',
                      style: TextStyle(color: Colors.grey),
                    ),
                    TextSpan(
                      text: '.',
                      style: TextStyle(color: Colors.white),
                    ),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(height: 40),
          LayoutBuilder(
            builder: (context, constraints) {
              if (constraints.maxWidth > 900) {
                return Row(
                  children: [
                    Expanded(
                      child: _buildSkillCard(
                        'Flutter',
                        'assets/images/flutterlogo.png',
                        75,
                        const Color(0xFFFFD700),
                      ),
                    ),
                    const SizedBox(width: 40),
                    Expanded(
                      child: _buildSkillCard(
                        'Ui Designing',
                        'assets/images/figma-logo.png',
                        98,
                        const Color(0xFF00FF00),
                      ),
                    ),
                  ],
                );
              } else {
                return Column(
                  children: [
                    _buildSkillCard(
                      'Flutter',
                      'assets/images/flutterlogo.png',
                      75,
                      const Color(0xFFFFD700),
                    ),
                    const SizedBox(height: 24),
                    _buildSkillCard(
                      'Ui Designing',
                      'assets/images/figma-logo.png',
                      98,
                      const Color(0xFF00FF00),
                    ),
                  ],
                );
              }
            },
          ),
        ],
      ),
    );
  }

  Widget _buildSkillCard(
      String title,
      String iconPath,
      int percentage,
      Color barColor,
      ) {
    final isMobile = _isMobile;
    return Container(
      padding: EdgeInsets.all(isMobile ? 24 : 40),
      decoration: BoxDecoration(
        color: const Color(0xFF1a1a1a),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: Colors.grey.withOpacity(0.1), width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: Colors.grey.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Icon(Icons.code, color: Colors.white, size: 24),
              ),
              const SizedBox(width: 16),
              Text(
                title,
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                ),
              ),
            ],
          ),
          const SizedBox(height: 40),
          Text(
            '$percentage%',
            style: const TextStyle(
              fontSize: 50,
              fontWeight: FontWeight.bold,
              color: Colors.white,
              height: 1,
            ),
          ),
          const SizedBox(height: 24),
          ClipRRect(
            borderRadius: BorderRadius.circular(50),
            child: Stack(
              children: [
                Container(
                  height: 40,
                  decoration: BoxDecoration(
                    color: Colors.grey.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(50),
                  ),
                ),
                FractionallySizedBox(
                  widthFactor: percentage / 100,
                  child: Container(
                    height: 40,
                    decoration: BoxDecoration(
                      color: barColor,
                      borderRadius: BorderRadius.circular(50),
                      boxShadow: [
                        BoxShadow(
                          color: barColor.withOpacity(0.5),
                          blurRadius: 20,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ----------------- WHAT I DO SECTION -----------------

  Widget _buildWhatIDoSection() {
    final isMobile = _isMobile;
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(
        horizontal: _horizontalPadding(),
        vertical: isMobile ? 60 : 100,
      ),
      child: LayoutBuilder(
        builder: (context, constraints) {
          if (constraints.maxWidth > 900) {
            return Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(flex: 1, child: _buildWhatIDoLeft()),
                const SizedBox(width: 60),
                Expanded(flex: 1, child: _buildWhatIDoRight()),
              ],
            );
          } else {
            return Column(
              children: [
                _buildWhatIDoLeft(),
                const SizedBox(height: 40),
                _buildWhatIDoRight(),
              ],
            );
          }
        },
      ),
    );
  }

  Widget _buildWhatIDoLeft() {
    final isMobile = _isMobile;
    return Column(
      crossAxisAlignment:
      isMobile ? CrossAxisAlignment.center : CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment:
          isMobile ? MainAxisAlignment.center : MainAxisAlignment.start,
          children: [
            Container(
              width: 8,
              height: 8,
              decoration: const BoxDecoration(
                color: Color(0xFFFFD700),
                shape: BoxShape.circle,
              ),
            ),
            const SizedBox(width: 12),
            const Text(
              'What I Do?',
              style: TextStyle(
                color: Color(0xFFFFD700),
                fontSize: 16,
                fontWeight: FontWeight.w600,
                letterSpacing: 1,
              ),
            ),
          ],
        ),
        const SizedBox(height: 24),
        _buildServiceItem('App Design'),
        _buildServiceItem('Web Design'),
        _buildServiceItem('UI/UX Research'),
        _buildServiceItem('App Development'),
        _buildServiceItem('Flutter Development'),
      ],
    );
  }

  Widget _buildServiceItem(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Text(
        text,
        style: const TextStyle(
          fontSize: 24,
          fontWeight: FontWeight.w400,
          color: Colors.grey,
          height: 1.4,
        ),
      ),
    );
  }

  Widget _buildWhatIDoRight() {
    final isMobile = _isMobile;
    return Transform.rotate(
      angle: isMobile ? 0 : -0.1,
      child: Container(
        width: double.infinity,
        height: isMobile ? 260 : 400,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: const Color(0xFFFFD700), width: 3),
          boxShadow: [
            BoxShadow(
              color: const Color(0xFFFFD700).withOpacity(0.3),
              blurRadius: 30,
              offset: const Offset(0, 10),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(16),
          child: Stack(
            children: [
              Container(
                decoration: BoxDecoration(
                  color: Colors.transparent,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Center(
                  child: Image.network(
                    'https://cdn.dribbble.com/userupload/44490319/file/ca6e49d3d435f4ee8d4dbef395ced55a.png?resize=752x&vertical=center',
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              Positioned(
                left: 0,
                top: 0,
                bottom: 0,
                width: 6,
                child: Container(
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [Colors.orange, Colors.transparent],
                    ),
                  ),
                ),
              ),
              Positioned(
                right: 0,
                top: 0,
                bottom: 0,
                width: 6,
                child: Container(
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [Colors.transparent, Color(0xFF00FF00)],
                    ),
                  ),
                ),
              ),
              Positioned(
                bottom: 0,
                left: 0,
                right: 0,
                height: 6,
                child: Container(
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.centerLeft,
                      end: Alignment.centerRight,
                      colors: [Colors.transparent, Color(0xFFFFD700)],
                    ),
                  ),
                ),
              ),
              Positioned(
                top: 0,
                left: 0,
                right: 0,
                height: 6,
                child: Container(
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.centerLeft,
                      end: Alignment.centerRight,
                      colors: [Colors.orange, Colors.blue, Colors.transparent],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ----------------- RESUME SECTION -----------------

  Widget _buildResumeSection() {
    final isMobile = _isMobile;
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(
        horizontal: _horizontalPadding(),
        vertical: isMobile ? 60 : 100,
      ),
      child: Column(
        crossAxisAlignment:
        isMobile ? CrossAxisAlignment.center : CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment:
            isMobile ? MainAxisAlignment.center : MainAxisAlignment.start,
            children: [
              Container(
                width: 8,
                height: 8,
                decoration: const BoxDecoration(
                  color: Color(0xFFFFD700),
                  shape: BoxShape.circle,
                ),
              ),
              const SizedBox(width: 12),
              const Text(
                'Resume',
                style: TextStyle(
                  color: Color(0xFFFFD700),
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 1,
                ),
              ),
            ],
          ),
          const SizedBox(height: 40),
          _buildResumeItem(
            icon: Icons.messenger_outline,
            title: 'Completed UI/UX design internship in Fluxfed',
            subtitle: 'Completed a 3-month internship at Fluxfed,',
            description:
            'Gained hands-on experience in writing clean code, collaborating with teams, and delivering user-focused mobile interfaces.',
          ),
          const SizedBox(height: 40),
          _buildResumeItem(
            icon: Icons.extension_outlined,
            title: '6-Month Internship at Luminar Technolab',
            subtitle: 'Completed a 6-month internship at Luminar Technolab,',
            description:
            'gaining hands-on experience in Flutter development, UI design, and building real-time mobile application features.',
          ),
          const SizedBox(height: 40),
          _buildResumeItem(
            icon: Icons.layers_outlined,
            title: 'Figma Developer & Flutter Integrator at El Graphico',
            subtitle:
            'Built comprehensive design systems in Figma, including reusable',
            description: 'componentsandstylelibrariesforbrandingprojects.',
          ),
        ],
      ),
    );
  }

  Widget _buildResumeItem({
    required IconData icon,
    required String title,
    required String subtitle,
    required String description,
  }) {
    final isMobile = _isMobile;
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Column(
          children: [
            Container(
              width: 50,
              height: 50,
              decoration: BoxDecoration(
                color: Colors.grey[800],
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, color: Colors.white, size: 24),
            ),
            Container(
              width: 2,
              height: 80,
              margin: const EdgeInsets.symmetric(vertical: 8),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [Colors.grey[600]!, Colors.transparent],
                ),
              ),
            ),
          ],
        ),
        const SizedBox(width: 24),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                  height: 1.4,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                subtitle,
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey[400],
                  height: 1.6,
                ),
              ),
              Text(
                description,
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey[400],
                  height: 1.6,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  // ----------------- SKILLS SECTION -----------------

  Widget _buildSkillsSection() {
    final isMobile = _isMobile;
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(
        horizontal: _horizontalPadding(),
        vertical: isMobile ? 60 : 100,
      ),
      child: Column(
        crossAxisAlignment:
        isMobile ? CrossAxisAlignment.center : CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment:
            isMobile ? MainAxisAlignment.center : MainAxisAlignment.start,
            children: [
              Container(
                width: 8,
                height: 8,
                decoration: const BoxDecoration(
                  color: Color(0xFFFFD700),
                  shape: BoxShape.circle,
                ),
              ),
              const SizedBox(width: 12),
              const Text(
                'Skills',
                style: TextStyle(
                  color: Color(0xFFFFD700),
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 1,
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),
          Wrap(
            spacing: 16,
            runSpacing: 8,
            alignment: isMobile ? WrapAlignment.center : WrapAlignment.start,
            children: [
              _buildFilterChip('All', _selectedSkillFilter == 'All'),
              _buildFilterChip('UI/UX', _selectedSkillFilter == 'UI/UX'),
              _buildFilterChip('Flutter', _selectedSkillFilter == 'Flutter'),
              _buildFilterChip('Dart', _selectedSkillFilter == 'Dart'),
            ],
          ),
          const SizedBox(height: 40),
          _buildFilteredSkills(),
        ],
      ),
    );
  }

  Widget _buildFilterChip(String label, bool isSelected) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: () {
          setState(() {
            _selectedSkillFilter = label;
          });
        },
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: isSelected ? const Color(0xFFFFD700) : Colors.grey,
              width: 1,
            ),
          ),
          child: Text(
            label,
            style: TextStyle(
              color: isSelected ? Colors.white : Colors.grey,
              fontSize: 14,
              fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildFilteredSkills() {
    if (_selectedSkillFilter == 'All') {
      return Column(
        children: [
          _buildDetailedSkillItem(
            icon: Icons.code,
            title: 'Flutter Mobile App Development',
            subtitle:
            'Complete design workflow: wireframes → mockups → interactive prototypes',
            percentage: 90,
            color: const Color(0xFF00FF00),
          ),
          const SizedBox(height: 20),
          _buildDetailedSkillItem(
            icon: Icons.manage_accounts,
            title: 'State Management (Provider / Riverpod / GetX)',
            subtitle: 'Shows you can handle real-world app architecture',
            percentage: 69,
            color: const Color(0xFFFF8C00),
          ),
          const SizedBox(height: 20),
          _buildDetailedSkillItem(
            icon: Icons.api,
            title: 'API & Firebase Integration',
            subtitle: 'Most required skill for functional apps',
            percentage: 75,
            color: const Color(0xFFFFD700),
          ),
        ],
      );
    } else if (_selectedSkillFilter == 'UI/UX') {
      return Column(
        children: [
          _buildDetailedSkillItem(
            icon: Icons.design_services,
            title: 'UI/UX Design & Prototyping',
            subtitle:
            'Complete design workflow: wireframes → mockups → interactive prototypes',
            percentage: 98,
            color: const Color(0xFF00FF00),
          ),
          const SizedBox(height: 20),
          _buildDetailedSkillItem(
            icon: Icons.code_rounded,
            title: 'Design Systems & Component Libraries',
            subtitle: 'Showing you can create consistent, scalable designs',
            percentage: 90,
            color: const Color(0xFFCCFF00),
          ),
          const SizedBox(height: 20),
          _buildDetailedSkillItem(
            icon: Icons.phone_android,
            title: 'User Flow & Interaction Design',
            subtitle: 'Shows you understand how users move inside the app',
            percentage: 90,
            color: const Color(0xFFCCFF00),
          ),
        ],
      );
    } else if (_selectedSkillFilter == 'Flutter') {
      return Column(
        children: [
          _buildDetailedSkillItem(
            icon: Icons.phone_iphone,
            title: 'Flutter Mobile App Development',
            subtitle:
            'Complete design workflow: wireframes → mockups → interactive prototypes',
            percentage: 90,
            color: const Color(0xFF00FF00),
          ),
          const SizedBox(height: 20),
          _buildDetailedSkillItem(
            icon: Icons.manage_accounts,
            title: 'State Management (Provider / Riverpod / GetX)',
            subtitle: 'Shows you can handle real-world app architecture',
            percentage: 69,
            color: const Color(0xFFFF8C00),
          ),
          const SizedBox(height: 20),
          _buildDetailedSkillItem(
            icon: Icons.api,
            title: 'API & Firebase Integration',
            subtitle: 'Most required skill for functional apps',
            percentage: 75,
            color: const Color(0xFFFFD700),
          ),
        ],
      );
    } else if (_selectedSkillFilter == 'Dart') {
      return Column(
        children: [
          _buildDetailedSkillItem(
            icon: Icons.code,
            title: 'Dart Programming',
            subtitle:
            'UI/UX Designer + Flutter Developer who builds visually clean, user-focused, and scalable mobile apps. I specialize in design-to-code conversion and responsive Flutter UI development.',
            percentage: 90,
            color: const Color(0xFF00FF00),
          ),
        ],
      );
    }
    return Container();
  }

  Widget _buildDetailedSkillItem({
    required IconData icon,
    required String title,
    required String subtitle,
    required int percentage,
    required Color color,
  }) {
    final isMobile = _isMobile;
    return Container(
      padding: EdgeInsets.all(isMobile ? 20 : 24),
      decoration: BoxDecoration(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.grey.withOpacity(0.2), width: 1),
      ),
      child: Column(
        children: [
          Row(
            children: [
              Container(
                width: 70,
                height: 70,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: Colors.grey.withOpacity(0.3),
                    width: 2,
                  ),
                ),
                child: Icon(icon, color: Colors.white, size: 32),
              ),
              const SizedBox(width: 24),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      subtitle,
                      style:
                      TextStyle(fontSize: 14, color: Colors.grey[400]),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 16),
              SizedBox(
                width: 80,
                height: 80,
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    SizedBox(
                      width: 80,
                      height: 80,
                      child: CircularProgressIndicator(
                        value: percentage / 100,
                        strokeWidth: 6,
                        backgroundColor: Colors.grey.withOpacity(0.2),
                        valueColor: AlwaysStoppedAnimation<Color>(color),
                      ),
                    ),
                    Text(
                      '$percentage%',
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // ----------------- PROJECTS SECTION -----------------

  Widget _buildProjectsSection() {
    final isMobile = _isMobile;
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(
        horizontal: _horizontalPadding(),
        vertical: isMobile ? 60 : 100,
      ),
      child: Column(
        crossAxisAlignment:
        isMobile ? CrossAxisAlignment.center : CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment:
            isMobile ? MainAxisAlignment.center : MainAxisAlignment.start,
            children: [
              Container(
                width: 8,
                height: 8,
                decoration: const BoxDecoration(
                  color: Color(0xFFFFD700),
                  shape: BoxShape.circle,
                ),
              ),
              const SizedBox(width: 12),
              const Text(
                'Projects',
                style: TextStyle(
                  color: Color(0xFFFFD700),
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 1,
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),
          Wrap(
            spacing: 16,
            runSpacing: 8,
            alignment: isMobile ? WrapAlignment.center : WrapAlignment.start,
            children: [
              _buildProjectFilterChip('All', _selectedProjectFilter == 'All'),
              _buildProjectFilterChip('UI/UX', _selectedProjectFilter == 'UI/UX'),
              _buildProjectFilterChip('Apps', _selectedProjectFilter == 'Apps'),
              _buildProjectFilterChip(
                  'Web Designing', _selectedProjectFilter == 'Web Designing'),
            ],
          ),
          const SizedBox(height: 40),
          _buildProjectItem1(),
          const SizedBox(height: 40),
          _buildProjectItem2(),
          const SizedBox(height: 24),
          Center(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _buildDotIndicator(true),
                const SizedBox(width: 8),
                _buildDotIndicator(false),
                const SizedBox(width: 8),
                _buildDotIndicator(false),
                const SizedBox(width: 8),
                _buildDotIndicator(false),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProjectFilterChip(String label, bool isSelected) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: () {
          setState(() {
            _selectedProjectFilter = label;
          });
        },
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 6),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: isSelected ? const Color(0xFFFFD700) : Colors.grey,
            ),
          ),
          child: Text(
            label,
            style: TextStyle(
              color: isSelected ? Colors.white : Colors.grey,
              fontSize: 14,
              fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildProjectItem1() {
    final isMobile = _isMobile;
    final image = Expanded(
      flex: 1,
      child: Container(
        height: isMobile ? 220 : 300,
        decoration: BoxDecoration(
          color: Colors.grey[900],
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: const Color(0xFFFFD700), width: 3),
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(16),
          child: Image.network(
            "https://cdn.dribbble.com/userupload/29809943/file/original-1a998ad4c2871c82cca80b3df7cc19c1.png?resize=752x&vertical=center",
            fit: BoxFit.cover,
          ),
        ),
      ),
    );

    final textContent = Expanded(
      flex: 1,
      child: Padding(
        padding: EdgeInsets.only(top: isMobile ? 16 : 0),
        child: Column(
          crossAxisAlignment:
          isMobile ? CrossAxisAlignment.center : CrossAxisAlignment.start,
          children: [
             RichText(
              textAlign: TextAlign.left,
              text: TextSpan(
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.w600,
                  height: 1.3,
                ),
                children: [
                  TextSpan(
                    text: 'SALON_APP: ',
                    style: TextStyle(color: Color(0xFFFFD700)),
                  ),
                  TextSpan(
                    text: 'Designed high-fidelity prototypes and',
                    style: TextStyle(color: Colors.white),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'interactive mockups in Figma, and developed the mobile application using Flutter for salon booking, including user flows and design systems. Collaborated with developers to ensure accurate implementation..',
              style: TextStyle(fontSize: 14, color: Colors.grey, height: 1.6),
            ),
            const SizedBox(height: 20),
            MouseRegion(
              cursor: SystemMouseCursors.click,
              child: GestureDetector(
                onTap: () {
                  _launchUrl(
                    'https://www.figma.com/file/your-salon-app-ui',
                  );
                },
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 32,
                    vertical: 10,
                  ),
                  decoration: BoxDecoration(
                    border: Border.all(
                      color: const Color(0xFFFFD700),
                      width: 2,
                    ),
                    borderRadius: BorderRadius.circular(30),
                  ),
                  child: const Text(
                    'Click Here',
                    style: TextStyle(
                      color: Color(0xFFFFD700),
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );

    if (isMobile) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          image,
          const SizedBox(height: 16),
          textContent,
        ],
      );
    }

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        image,
        const SizedBox(width: 40),
        textContent,
      ],
    );
  }

  Widget _buildProjectItem2() {
    final isMobile = _isMobile;

    final textContent = Expanded(
      flex: 1,
      child: Padding(
        padding: EdgeInsets.only(bottom: isMobile ? 16 : 0),
        child: Column(
          crossAxisAlignment:
          isMobile ? CrossAxisAlignment.center : CrossAxisAlignment.start,
          children: [
             RichText(
              textAlign: TextAlign.left,
              text: TextSpan(
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.w600,
                  height: 1.3,
                ),
                children: [
                  TextSpan(
                    text: 'MOBILE PET CARE: ',
                    style: TextStyle(color: Color(0xFFFFD700)),
                  ),
                  TextSpan(
                    text: 'Developed a comprehensive Figma UI',
                    style: TextStyle(color: Colors.white),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'kit with reusable components and design tokens for an online store, and created a Flutter based demo app to showcase the UI kit in action. Conducted usability tests to refine both the design and mobile experience.',
              style: TextStyle(fontSize: 14, color: Colors.grey, height: 1.6),
            ),
            const SizedBox(height: 20),
            MouseRegion(
              cursor: SystemMouseCursors.click,
              child: GestureDetector(
                onTap: () {
                  _launchUrl(
                    'https://github.com/your-github-username/pet-care-app',
                  );
                },
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 32,
                    vertical: 10,
                  ),
                  decoration: BoxDecoration(
                    border: Border.all(
                      color: const Color(0xFFFFD700),
                      width: 2,
                    ),
                    borderRadius: BorderRadius.circular(30),
                  ),
                  child: const Text(
                    'Click Here',
                    style: TextStyle(
                      color: Color(0xFFFFD700),
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );

    final image = Expanded(
      flex: 1,
      child: Container(
        height: isMobile ? 220 : 300,
        decoration: BoxDecoration(
          color: Colors.grey[900],
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: const Color(0xFF00FF00), width: 3),
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(16),
          child: Image.network(
            "https://cdn.dribbble.com/userupload/45761987/file/624d0e66eb87b8c1546ed6029e154483.png?resize=752x&vertical=center",
            fit: BoxFit.cover,
          ),
        ),
      ),
    );

    if (isMobile) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          image,
          const SizedBox(height: 16),
          textContent,
        ],
      );
    }

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        textContent,
        const SizedBox(width: 40),
        image,
      ],
    );
  }

  Widget _buildDotIndicator(bool isActive) {
    return Container(
      width: isActive ? 12 : 8,
      height: isActive ? 12 : 8,
      decoration: BoxDecoration(
        color: isActive ? const Color(0xFFFFD700) : Colors.grey,
        shape: BoxShape.circle,
      ),
    );
  }

  // ----------------- SERVICES SECTION -----------------

  Widget _buildServicesSection() {
    final isMobile = _isMobile;
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(
        horizontal: _horizontalPadding(),
        vertical: isMobile ? 60 : 100,
      ),
      child: Column(
        crossAxisAlignment:
        isMobile ? CrossAxisAlignment.center : CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment:
            isMobile ? MainAxisAlignment.center : MainAxisAlignment.start,
            children: [
              Container(
                width: 8,
                height: 8,
                decoration: const BoxDecoration(
                  color: Color(0xFFFFD700),
                  shape: BoxShape.circle,
                ),
              ),
              const SizedBox(width: 12),
              const Text(
                'Services',
                style: TextStyle(
                  color: Color(0xFFFFD700),
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 1,
                ),
              ),
            ],
          ),
          const SizedBox(height: 40),
          LayoutBuilder(
            builder: (context, constraints) {
              if (constraints.maxWidth > 900) {
                return Row(
                  children: [
                    Expanded(
                      child: _buildServiceCard(
                        icon: Icons.design_services_outlined,
                        title: 'Ui/Ux Designing',
                      ),
                    ),
                    const SizedBox(width: 24),
                    Expanded(
                      child: _buildServiceCard(
                        icon: Icons.phone_android_outlined,
                        title: 'Flutter App Creation',
                      ),
                    ),
                    const SizedBox(width: 24),
                    Expanded(
                      child: _buildServiceCard(
                        icon: Icons.sync_alt,
                        title: 'Design Conversion',
                      ),
                    ),
                    const SizedBox(width: 24),
                    Expanded(
                      child: _buildServiceCard(
                        icon: Icons.label_outline,
                        title: 'Brand Identity',
                      ),
                    ),
                  ],
                );
              } else {
                return Wrap(
                  spacing: 16,
                  runSpacing: 16,
                  alignment: WrapAlignment.center,
                  children: [
                    SizedBox(
                      width: 260,
                      child: _buildServiceCard(
                        icon: Icons.design_services_outlined,
                        title: 'Ui/Ux Designing',
                      ),
                    ),
                    SizedBox(
                      width: 260,
                      child: _buildServiceCard(
                        icon: Icons.phone_android_outlined,
                        title: 'Flutter App Creation',
                      ),
                    ),
                    SizedBox(
                      width: 260,
                      child: _buildServiceCard(
                        icon: Icons.sync_alt,
                        title: 'Design Conversion',
                      ),
                    ),
                    SizedBox(
                      width: 260,
                      child: _buildServiceCard(
                        icon: Icons.label_outline,
                        title: 'Brand Identity',
                      ),
                    ),
                  ],
                );
              }
            },
          ),
        ],
      ),
    );
  }

  Widget _buildServiceCard({required IconData icon, required String title}) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: const Color(0xFF1a1a1a),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey.withOpacity(0.2), width: 1),
      ),
      child: Column(
        children: [
          Icon(icon, color: Colors.white, size: 40),
          const SizedBox(height: 16),
          Text(
            title,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: Color(0xFFFFD700),
            ),
          ),
        ],
      ),
    );
  }

  // ----------------- CONTACT SECTION -----------------

  Widget _buildContactSection() {
    final isMobile = _isMobile;
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(
        horizontal: _horizontalPadding(),
        vertical: isMobile ? 60 : 100,
      ),
      decoration: BoxDecoration(
        border: Border(
          top: BorderSide(color: Colors.grey.withOpacity(0.1), width: 1),
        ),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment:
            isMobile ? MainAxisAlignment.center : MainAxisAlignment.start,
            children: [
              Container(
                width: 8,
                height: 8,
                decoration: const BoxDecoration(
                  color: Color(0xFFFFD700),
                  shape: BoxShape.circle,
                ),
              ),
              const SizedBox(width: 12),
              const Text(
                'Contact info',
                style: TextStyle(
                  color: Color(0xFFFFD700),
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 1,
                ),
              ),
            ],
          ),
          const SizedBox(height: 40),
          Wrap(
            spacing: 16,
            runSpacing: 16,
            alignment: WrapAlignment.center,
            children: [
              _buildSocialIcon(
                Icons.code,
                'https://github.com/afnxn099',
              ),
              _buildSocialIcon(
                Icons.business,
                'https://www.linkedin.com/in/afnan-asnu0099',
              ),
              _buildSocialIcon(
                Icons.camera_alt,
                'https://www.instagram.com/your-instagram-id',
              ),
              _buildSocialIcon(
                Icons.grid_view,
                'https://www.figma.com/files/team/1218130360177908757/recents-and-sharing?fuid=1218130346032510957',
              ),
            ],
          ),
          const SizedBox(height: 40),
          const Text(
            'Passionate about designing intuitive interfaces and building smooth Flutter apps.\nLet\'s collaborate @afnan0099_',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 16,
              height: 1.6,
              color: Color(0xFFFFD700),
            ),
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }

  Widget _buildSocialIcon(IconData icon, String url) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: () => _launchUrl(url),
        child: Container(
          width: 60,
          height: 60,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(
              color: Colors.grey.withOpacity(0.3),
              width: 2,
            ),
          ),
          child: Icon(icon, color: Colors.white, size: 28),
        ),
      ),
    );
  }
}
