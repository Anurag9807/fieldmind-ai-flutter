import 'package:material_ui/material_ui.dart';
import '../core/theme.dart';
import 'widgets.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key, required this.onOpen});
  final ValueChanged<int> onOpen;

  @override
  Widget build(BuildContext context) {
    final th = Theme.of(context);
    return AppPage('FieldMind AI', [
      Container(
        padding: const EdgeInsets.all(18),
        margin: const EdgeInsets.only(bottom: 16),
        decoration: BoxDecoration(color: ink, borderRadius: BorderRadius.circular(20)),
        child: Row(children: [
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text('Stuck on site? Ask before you act.',
                  style: th.textTheme.headlineSmall?.copyWith(color: Colors.white)),
              const SizedBox(height: 12),
              FilledButton.icon(
                style: FilledButton.styleFrom(backgroundColor: signal, foregroundColor: ink),
                onPressed: () => onOpen(2),
                icon: const Icon(Icons.auto_awesome, size: 16),
                label: const Text('Ask AI'),
              ),
            ]),
          ),
          const SizedBox(width: 8),
          Image.asset('assets/icon.png', width: 76, height: 76),
        ]),
      ),
      Text('Workspace', style: th.textTheme.titleMedium),
      const SizedBox(height: 8),
      Item(Icons.description_outlined, 'Documents', 'Manuals and checklists (sample)',
          onTap: () => onOpen(1)),
      Item(Icons.fact_check_outlined, 'Inspections', 'Site issues (sample)',
          onTap: () => onOpen(3)),
    ]);
  }
}

class DocsScreen extends StatelessWidget {
  const DocsScreen({super.key});
  @override
  Widget build(BuildContext context) => const AppPage('Documents (sample)', [
        Item(Icons.picture_as_pdf_outlined, 'Pump manual', '42 pages'),
        Item(Icons.picture_as_pdf_outlined, 'Safety checklist', '8 pages'),
        Item(Icons.picture_as_pdf_outlined, 'Motor datasheet', '12 pages'),
      ]);
}

class InspectScreen extends StatelessWidget {
  const InspectScreen({super.key});
  @override
  Widget build(BuildContext context) => const AppPage('Inspections (sample)', [
        Item(Icons.warning_amber, 'Valve leak, Line 3', 'Today, 2 photos', tag: 'High'),
        Item(Icons.build_outlined, 'Motor vibration', 'Yesterday, voice note', tag: 'Medium'),
        Item(Icons.check_circle_outline, 'Panel check', '26 Dec', tag: 'Done'),
      ]);
}
