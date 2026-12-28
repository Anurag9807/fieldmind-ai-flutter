import 'package:material_ui/material_ui.dart';
import 'chat.dart';
import 'screens.dart';

class Shell extends StatefulWidget {
  const Shell({super.key});
  @override
  State<Shell> createState() => _ShellState();
}

class _ShellState extends State<Shell> {
  int index = 0;
  void go(int i) => setState(() => index = i);

  @override
  Widget build(BuildContext context) => Scaffold(
        body: SafeArea(
          child: Center(
            // Desktop par bhi mobile jaisa width
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 600),
              child: IndexedStack(index: index, children: [
                HomeScreen(onOpen: go),
                const DocsScreen(),
                const ChatScreen(),
                const InspectScreen(),
              ]),
            ),
          ),
        ),
        bottomNavigationBar: NavigationBar(
          selectedIndex: index,
          onDestinationSelected: go,
          destinations: const [
            NavigationDestination(icon: Icon(Icons.home_outlined), label: 'Home'),
            NavigationDestination(icon: Icon(Icons.description_outlined), label: 'Documents'),
            NavigationDestination(icon: Icon(Icons.auto_awesome_outlined), label: 'Ask AI'),
            NavigationDestination(icon: Icon(Icons.fact_check_outlined), label: 'Inspect'),
          ],
        ),
      );
}
