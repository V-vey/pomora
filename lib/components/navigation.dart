import 'package:material_ui/material_ui.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

class Navigation extends StatefulWidget {
  final int selectedPage;
  final ValueChanged<int> onSelectPage;
  const Navigation({
    super.key,
    required this.selectedPage,
    required this.onSelectPage,
  });

  @override
  State<Navigation> createState() => _NavigationState();
}

// int selectedPage = 0;
final List<({IconData icon, String label})> _navItems = const [
  (icon: LucideIcons.home, label: "Home"),
  (icon: LucideIcons.bookOpen, label: "Subjects"),
  (icon: LucideIcons.target, label: "Goals"),
  (icon: LucideIcons.barChart2, label: "Progress"),
  (icon: LucideIcons.settings, label: "Settings"),
];

class _NavigationState extends State<Navigation> {
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(16),
      height: 72,
      decoration: BoxDecoration(
        color: const Color(0xfffefefe),
        borderRadius: BorderRadius.circular(16),
        boxShadow: const [
          BoxShadow(
            color: Color(0x14000000), // Soft subtle shadow
            blurRadius: 16,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: Row(
          children: List.generate(_navItems.length, (index) {
            final item = _navItems[index];
            final isSelected = widget.selectedPage == index;
            const activeColor = Color(0xff2563eb); // Crisp blue
            const inactiveColor = Color(0xff64748b); // Slate grey

            return Expanded(
              child: GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: () => widget.onSelectPage(index),
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    // top indicator
                    Positioned(
                      top: 0,
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 200),
                        width: isSelected ? 34 : 0,
                        height: 3.5,
                        decoration: BoxDecoration(
                          color: isSelected ? activeColor : Colors.transparent,
                          borderRadius: BorderRadius.circular(4),
                        ),
                      ),
                    ),
                    // Centered Icon & Label
                    Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          item.icon,
                          size: 24,
                          color: isSelected ? activeColor : inactiveColor,
                        ),
                        const SizedBox(height: 5),
                        Text(
                          item.label,
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: isSelected
                                ? FontWeight.w600
                                : FontWeight.w500,
                            color: isSelected ? activeColor : inactiveColor,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            );
          }),
        ),
      ),
    );
  }
}
