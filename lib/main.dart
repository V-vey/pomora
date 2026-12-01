import 'package:material_ui/material_ui.dart';

import 'components/navigation.dart';

import 'Page/home.dart';
import 'Page/subjects.dart';
import 'Page/goals.dart';
import 'Page/progress.dart';
import 'Page/settings.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

bool hasNotification = true;
int selectedPage = 0;

class _MyAppState extends State<MyApp> {
  @override
  Widget build(BuildContext context) {
    bool hasNotification = true;

    final List<Widget> pages = const [
      Home(),
      Subjects(),
      Goals(),
      Progress(),
      Settings(),
    ];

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
        body: IndexedStack(index: selectedPage, children: pages),

        bottomNavigationBar: Navigation(
          selectedPage: selectedPage,
          onSelectPage: (index) {
            setState(() {
              selectedPage = index;
            });
          },
        ),
      ),
    );
  }
}
