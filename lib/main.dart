import 'package:material_ui/material_ui.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

int selectedPage = 0; // Starts on "Goals" like your screenshot
bool hasNotification = true;

final List<({IconData icon, String label})> _navItems = const [
  (icon: LucideIcons.home, label: "Home"),
  (icon: LucideIcons.bookOpen, label: "Subjects"),
  (icon: LucideIcons.target, label: "Goals"),
  (icon: LucideIcons.barChart2, label: "Progress"),
  (icon: LucideIcons.settings, label: "Settings"),
];

class _MyAppState extends State<MyApp> {
  @override
  Widget build(BuildContext context) {
    int selectedPage = 0;
    bool hasNotification = true;
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Color(0xfffbfafd)),
      ),
      home: Scaffold(
        extendBody: true,
        appBar: AppBar(
          title: Image.asset(
            'assets/logo.png',
            width: 150,
            height: 150,
            // fit: BoxFit.cover,
          ),
          centerTitle: true,
          actions: [
            Padding(
              padding: const EdgeInsets.only(
                right: 16.0,
              ), // Adjust this number to move it further left
              child: IconButton(
                onPressed: () {},
                icon: Badge(
                  // this should only have if there an notification
                  // green if have
                  isLabelVisible: hasNotification,
                  backgroundColor: Color(0xff3b7ffa),
                  smallSize: 10,
                  child: const Icon(
                    Icons.notifications_none_rounded,
                    size: 28,
                    color: Color(0xff4c6ca2),
                  ),
                ),
              ),
            ),
          ],
        ),
        bottomNavigationBar: Container(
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
                final isSelected = selectedPage == index;
                const activeColor = Color(0xff2563eb); // Crisp blue
                const inactiveColor = Color(0xff64748b); // Slate grey

                return Expanded(
                  child: GestureDetector(
                    behavior: HitTestBehavior.opaque,
                    onTap: () {
                      setState(() {
                        selectedPage = index;
                      });
                    },
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        // 1. Short pill-shaped top indicator
                        Positioned(
                          top: 0,
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 200),
                            width: isSelected ? 34 : 0,
                            height: 3.5,
                            decoration: BoxDecoration(
                              color: isSelected
                                  ? activeColor
                                  : Colors.transparent,
                              borderRadius: BorderRadius.circular(4),
                            ),
                          ),
                        ),
                        // 2. Centered Icon & Label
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
        ),
      ),
    );
  }
}
