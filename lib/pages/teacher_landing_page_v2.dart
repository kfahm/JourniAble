import 'package:flutter/material.dart';
import '../widgets/hover_button.dart';
import '../widgets/page_scaffold.dart';
import '../widgets/logout_button_image.dart';

class TeacherLandingPageV2 extends StatelessWidget {
  const TeacherLandingPageV2({super.key});

  @override
  Widget build(BuildContext context) {
    return PageScaffold(
      showBackButton: false,
      topLeftWidget: const LogoutButtonImage(),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final bool isWide = constraints.maxWidth >= 1100;
          final bool isTablet = constraints.maxWidth >= 800;

          final double topButtonWidth = isWide
              ? constraints.maxWidth * 0.42
              : isTablet
                  ? constraints.maxWidth * 0.55
                  : constraints.maxWidth * 0.82;

          final double topButtonHeight = isTablet ? 78 : 68;

          final double cardGap = isTablet ? 20 : 14;
          final double sectionSpacing = isTablet ? 24 : 18;

          return SingleChildScrollView(
            padding: EdgeInsets.symmetric(
              horizontal: isTablet ? 40 : 20,
              vertical: 24,
            ),
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 1200),
                child: Column(
                  children: [
                    SizedBox(height: constraints.maxHeight * 0.03),

                    _SectionHeader(
                      title: "Teacher Dashboard",
                      width: isWide
                          ? 420
                          : isTablet
                              ? 360
                              : constraints.maxWidth * 0.72,
                    ),

                    SizedBox(height: sectionSpacing),

                    // Status row
                    if (isTablet)
                      Row(
                        children: [
                          Expanded(
                            child: _StatCard(
                              value: "3",
                              label: "Total Students",
                              icon: Icons.group_rounded,
                            ),
                          ),
                            
                          SizedBox(width: cardGap),

                          Expanded(
                            child: Column(
                              children: [
                                const _StatusCard(
                                  value: "1",
                                  label: "On Track",
                                  color: const Color(0xFF78BE20),
                                ),
                                
                                SizedBox(height: cardGap/2),

                                  const _StatusCard(
                                    value: "1",
                                    label: "Near Goal",
                                    color: const Color(0xFFF4A623),
                                  ),

                                SizedBox(height: cardGap/2),

                                  const _StatusCard(
                                    value: "1",
                                    label: "Needs Help",
                                    color: const Color(0xFFE96B4C),
                                  ),
                              ],
                            ),
                          ),
                        ],
                      )
                    else
                      Column(
                        children: [
                          _StatusCard(
                            value: "5",
                            label: "On Track",
                            color: const Color(0xFF78BE20),
                          ),
                          SizedBox(height: cardGap),
                          _StatusCard(
                            value: "10",
                            label: "Near Goal",
                            color: const Color(0xFFF4A623),
                          ),
                          SizedBox(height: cardGap),
                          _StatusCard(
                            value: "5",
                            label: "Needs Help",
                            color: const Color(0xFFE96B4C),
                          ),
                        ],
                      ),

                    SizedBox(height: sectionSpacing),

                    // Student cards
                    _StudentCard(
                      name: "Sabine Klein",
                      progress: 0.23,
                      progressText: "23%",
                      statusText: "Needs Attention",
                      statusColor: const Color(0xFFE96B4C),
                      accentColor: const Color(0xFFE96B4C),
                      isTablet: isTablet,
                    ),

                    SizedBox(height: cardGap),

                    _StudentCard(
                      name: "Damaris Podierzema",
                      progress: 0.53,
                      progressText: "53%",
                      statusText: "Near Goal",
                      statusColor: const Color(0xFFF4A623),
                      accentColor: const Color(0xFFF4A623),
                      isTablet: isTablet,
                    ),

                    SizedBox(height: cardGap),

                    _StudentCard(
                      name: "Susan Chan",
                      progress: 0.82,
                      progressText: "82%",
                      statusText: "On Track",
                      statusColor: const Color(0xFF78BE20),
                      accentColor: const Color(0xFF78BE20),
                      isTablet: isTablet,
                    ),

                    SizedBox(height: sectionSpacing),

                    // Bottom action buttons
                    if (isTablet)
                      Row(
                        children: [
                          Expanded(
                            child: HoverButton(
                              label: "Settings",
                              width: double.infinity,
                              height: topButtonHeight,
                              color: const Color(0xFF449EAE),
                              onTap: () {},
                            ),
                          ),
                          SizedBox(width: cardGap),
                          Expanded(
                            child: HoverButton(
                              label: "Help",
                              width: double.infinity,
                              height: topButtonHeight,
                              color: const Color(0xFF449EAE),
                              onTap: () {},
                            ),
                          ),
                        ],
                      )
                    else
                      Column(
                        children: [
                          HoverButton(
                            label: "Scan play area",
                            width: topButtonWidth,
                            height: topButtonHeight,
                            color: const Color(0xFF449EAE),
                            onTap: () {},
                          ),
                          SizedBox(height: cardGap),
                          HoverButton(
                            label: "Settings",
                            width: topButtonWidth,
                            height: topButtonHeight,
                            color: const Color(0xFF449EAE),
                            onTap: () {},
                          ),
                          SizedBox(height: cardGap),
                          HoverButton(
                            label: "Help",
                            width: topButtonWidth,
                            height: topButtonHeight,
                            color: const Color(0xFF449EAE),
                            onTap: () {},
                          ),
                        ],
                      ),

                    const SizedBox(height: 20),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  final String title;
  final double width;

  const _SectionHeader({
    required this.title,
    required this.width,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
      decoration: BoxDecoration(
        color: const Color(0xFF449EAE),
        borderRadius: BorderRadius.circular(22),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.18),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
        border: Border.all(
          color: const Color(0xFF449EAE),
          width: 2.5,
        ),
      ),
      child: Text(
        title,
        textAlign: TextAlign.center,
        style: const TextStyle(
          fontSize: 30,
          fontWeight: FontWeight.w800,
          color: Colors.white,
          shadows: [
            Shadow(
              blurRadius: 4,
              color: Colors.black26,
              offset: Offset(1, 2),
            ),
          ],
        ),
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  final String value;
  final String label;
  final IconData icon;

  const _StatCard({
    required this.value,
    required this.label,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 270,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: const Color(0xFF449EAE),
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.16),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
        border: Border.all(
          color: const Color(0xFF449EAE),
          width: 2.5,
        ),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: Colors.white, size: 28),
          const SizedBox(height: 10),
          Text(
            value,
            style: const TextStyle(
              fontSize: 38,
              fontWeight: FontWeight.w900,
              color: Colors.white,
              height: 1,
              shadows: [
                Shadow(
                  blurRadius: 4,
                  color: Colors.black26,
                  offset: Offset(1, 2),
                ),
              ],
            ),
          ),
          const SizedBox(height: 8),
          Text(
            label,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w700,
              color: Colors.white,
            ),
          ),
        ],
      ),
    );
  }
}

class _StatusCard extends StatelessWidget {
  final String value;
  final String label;
  final Color color;

  const _StatusCard({
    required this.value,
    required this.label,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 82,
      padding: const EdgeInsets.symmetric(horizontal: 20),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(22),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.14),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
        border: Border.all(
          color: Colors.white.withOpacity(0.25),
          width: 2,
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            value,
            style: const TextStyle(
              fontSize: 34,
              fontWeight: FontWeight.w900,
              color: Colors.white,
              height: 1,
            ),
          ),
          const SizedBox(width: 12),
          Flexible(
            child: Text(
              label,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.w800,
                color: Colors.white,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _StudentCard extends StatelessWidget {
  final String name;
  final double progress;
  final String progressText;
  final String statusText;
  final Color statusColor;
  final Color accentColor;
  final bool isTablet;

  const _StudentCard({
    required this.name,
    required this.progress,
    required this.progressText,
    required this.statusText,
    required this.statusColor,
    required this.accentColor,
    required this.isTablet,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(isTablet ? 20 : 16),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.9),
        borderRadius: BorderRadius.circular(26),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.12),
            blurRadius: 12,
            offset: const Offset(0, 5),
          ),
        ],
        border: Border.all(
          color: const Color(0xFFE5DCCF),
          width: 2,
        ),
      ),
      child: isTablet
          ? Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _StudentAvatar(accentColor: accentColor),
                const SizedBox(width: 18),
                Expanded(
                  child: _StudentCardContent(
                    name: name,
                    progress: progress,
                    progressText: progressText,
                    statusText: statusText,
                    statusColor: statusColor,
                  ),
                ),
              ],
            )
          : Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    _StudentAvatar(accentColor: accentColor),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Text(
                        name,
                        style: const TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.w800,
                          color: Color(0xFF3D3D3D),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                _StudentCardContent(
                  name: null,
                  progress: progress,
                  progressText: progressText,
                  statusText: statusText,
                  statusColor: statusColor,
                ),
              ],
            ),
    );
  }
}

class _StudentAvatar extends StatelessWidget {
  final Color accentColor;

  const _StudentAvatar({
    required this.accentColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 74,
      height: 74,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: accentColor.withOpacity(0.16),
        border: Border.all(
          color: accentColor.withOpacity(0.7),
          width: 2,
        ),
      ),
      child: Icon(
        Icons.person_rounded,
        size: 40,
        color: accentColor,
      ),
    );
  }
}

class _StudentCardContent extends StatelessWidget {
  final String? name;
  final double progress;
  final String progressText;
  final String statusText;
  final Color statusColor;

  const _StudentCardContent({
    required this.name,
    required this.progress,
    required this.progressText,
    required this.statusText,
    required this.statusColor,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (name != null) ...[
          Text(
            name!,
            style: const TextStyle(
              fontSize: 26,
              fontWeight: FontWeight.w800,
              color: Color(0xFF3D3D3D),
            ),
          ),
          const SizedBox(height: 12),
        ],
        Row(
          children: [
            const Text(
              "Progress: ",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: Color(0xFF555555),
              ),
            ),
            Text(
              progressText,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w900,
                color: Color(0xFF3D3D3D),
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        _SegmentedProgressBar(progress: progress),
        const SizedBox(height: 14),
        Row(
          children: [
            Container(
              width: 16,
              height: 16,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: statusColor,
              ),
            ),
            const SizedBox(width: 10),
            Text(
              statusText,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w800,
                color: statusColor,
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _SegmentedProgressBar extends StatelessWidget {
  final double progress;

  const _SegmentedProgressBar({
    required this.progress,
  });

  @override
  Widget build(BuildContext context) {
    const int totalSegments = 20;
    final int filledSegments =
        (progress * totalSegments).round().clamp(0, totalSegments);

    return SizedBox(
      height: 24,
      child: Row(
        children: List.generate(totalSegments, (index) {
          final bool isFilled = index < filledSegments;

          Color segmentColor;
          if (index < 8) {
            segmentColor = const Color(0xFFF4C542);
          } else if (index < 15) {
            segmentColor = const Color(0xFFF0A32F);
          } else {
            segmentColor = const Color(0xFF7CCB3A);
          }

          return Expanded(
            child: Container(
              margin: EdgeInsets.only(right: index == totalSegments - 1 ? 0 : 3),
              decoration: BoxDecoration(
                color: isFilled ? segmentColor : const Color(0xFFF1E7D8),
                borderRadius: BorderRadius.circular(5),
                border: Border.all(
                  color: isFilled ? segmentColor : const Color(0xFFE1D7C8),
                  width: 1,
                ),
              ),
            ),
          );
        }),
      ),
    );
  }
}