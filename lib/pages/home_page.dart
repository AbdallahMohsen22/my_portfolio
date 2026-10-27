import 'package:flutter/material.dart';

import '../constants/sns_links.dart';
import '../theme/app_theme.dart';
import '../utils/open_url.dart';
import '../widgets/about_section.dart';
import '../widgets/background_layer.dart';
import '../widgets/contact_section.dart';
import '../widgets/footer.dart';
import '../widgets/hero_section.dart';
import '../widgets/nav_bar.dart';
import '../widgets/projects_section.dart';
import '../widgets/skills_section.dart';
import '../widgets/tech_marquee.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final scrollController = ScrollController();
  final pointer = ValueNotifier<Offset?>(null);

  /// One key per entry in [navTitles]: About, Skills, Projects, Contact.
  final List<GlobalKey> sectionKeys =
      List.generate(navTitles.length, (_) => GlobalKey());

  int activeIndex = -1;

  @override
  void initState() {
    super.initState();
    scrollController.addListener(_updateActiveSection);
  }

  @override
  void dispose() {
    scrollController.dispose();
    pointer.dispose();
    super.dispose();
  }

  void _updateActiveSection() {
    var index = -1;
    final probe = MediaQuery.sizeOf(context).height * 0.35;
    for (int i = 0; i < sectionKeys.length; i++) {
      final box = sectionKeys[i].currentContext?.findRenderObject();
      if (box is RenderBox && box.attached) {
        if (box.localToGlobal(Offset.zero).dy <= probe) index = i;
      }
    }
    if (scrollController.position.extentAfter < 40) {
      index = sectionKeys.length - 1;
    }
    if (index != activeIndex) setState(() => activeIndex = index);
  }

  void scrollToSection(int index) {
    final ctx = sectionKeys[index].currentContext;
    if (ctx == null) return;
    Scrollable.ensureVisible(
      ctx,
      duration: const Duration(milliseconds: 900),
      curve: Curves.easeInOutCubic,
    );
  }

  void scrollToTop() {
    scrollController.animateTo(
      0,
      duration: const Duration(milliseconds: 900),
      curve: Curves.easeInOutCubic,
    );
  }

  @override
  Widget build(BuildContext context) {
    final projectsIndex = navTitles.indexOf('Projects');
    final contactIndex = navTitles.indexOf('Contact');

    return Scaffold(
      body: MouseRegion(
        onHover: (e) => pointer.value = e.position,
        onExit: (_) => pointer.value = null,
        child: Stack(
          children: [
            Positioned.fill(child: BackgroundLayer(pointer: pointer)),
            Positioned.fill(
              child: SingleChildScrollView(
                controller: scrollController,
                child: Column(
                  children: [
                    HeroSection(
                      pointer: pointer,
                      onProjectsTap: () => scrollToSection(projectsIndex),
                      onContactTap: () => scrollToSection(contactIndex),
                    ),
                    const TechMarquee(),
                    AboutSection(key: sectionKeys[0]),
                    SkillsSection(key: sectionKeys[1]),
                    ProjectsSection(key: sectionKeys[2]),
                    ContactSection(key: sectionKeys[3]),
                    Footer(onBackToTop: scrollToTop),
                  ],
                ),
              ),
            ),
            Positioned(
              top: 0,
              left: 0,
              right: 0,
              child: NavBar(
                controller: scrollController,
                activeIndex: activeIndex,
                onNavTap: scrollToSection,
                onLogoTap: scrollToTop,
                onMenuTap: () =>
                    showMobileMenu(context, onNavTap: scrollToSection),
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: _TelegramButton(controller: scrollController),
    );
  }
}

/// Quick-chat shortcut that slides in once the visitor scrolls past the hero.
class _TelegramButton extends StatelessWidget {
  const _TelegramButton({required this.controller});

  final ScrollController controller;

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: controller,
      builder: (context, child) {
        final show = controller.hasClients &&
            controller.offset > MediaQuery.sizeOf(context).height * 0.6;
        return AnimatedSlide(
          offset: show ? Offset.zero : const Offset(0, 2),
          duration: const Duration(milliseconds: 400),
          curve: Curves.easeOutCubic,
          child: AnimatedOpacity(
            opacity: show ? 1 : 0,
            duration: const Duration(milliseconds: 300),
            child: IgnorePointer(ignoring: !show, child: child),
          ),
        );
      },
      child: Tooltip(
        message: 'Chat on Telegram',
        child: InkWell(
          onTap: () => openUrl(SnsLinks.telegram),
          customBorder: const CircleBorder(),
          child: Container(
            width: 58,
            height: 58,
            padding: const EdgeInsets.all(13),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: AppColors.surfaceHi,
              border: Border.all(color: AppColors.lineStrong),
              boxShadow: const [
                BoxShadow(
                  color: Color(0x80000000),
                  blurRadius: 24,
                  offset: Offset(0, 10),
                ),
              ],
            ),
            child: Image.asset('assets/images/telegram.png'),
          ),
        ),
      ),
    );
  }
}
