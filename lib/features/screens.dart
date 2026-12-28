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
        padding: const EdgeInsets.all(16),
        margin: const EdgeInsets.only(bottom: 16),
        decoration: BoxDecoration(color: ink, borderRadius: BorderRadius.circular(16)),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(children: [
            const Icon(Icons.offline_bolt, size: 16, color: signal),
            const SizedBox(width: 6),
            Text('Offline ready', style: th.textTheme.labelMedium?.copyWith(color: signal)),
          ]),
          const SizedBox(height: 10),
          Text('What do you need to check on site?',
              style: th.textTheme.titleMedium?.copyWith(color: Colors.white)),
          const SizedBox(height: 12),
          FilledButton.icon(
            style: FilledButton.styleFrom(backgroundColor: signal, foregroundColor: ink),
            onPressed: () => onOpen(2),
            icon: const Icon(Icons.auto_awesome, size: 16),
            label: const Text('Ask AI'),
          ),
        ]),
      ),
      Text('Recent activity', style: th.textTheme.titleMedium),
      const SizedBox(height: 8),
      Item(Icons.description_outlined, 'Pump manual', '42 pages indexed',
          onTap: () => onOpen(1)),
      Item(Icons.warning_amber, 'Valve leak, Line 3', 'Inspection draft',
          tag: 'High', onTap: () => onOpen(3)),
    ]);
  }
}

class DocsScreen extends StatelessWidget {
  const DocsScreen({super.key});
  @override
  Widget build(BuildContext context) => const AppPage('Documents', [
        Item(Icons.picture_as_pdf_outlined, 'Pump manual', '42 pages', tag: 'Ready'),
        Item(Icons.picture_as_pdf_outlined, 'Safety checklist', '8 pages', tag: 'Ready'),
        Item(Icons.picture_as_pdf_outlined, 'Motor datasheet', '12 pages', tag: 'Indexing'),
      ]);
}

class InspectScreen extends StatelessWidget {
  const InspectScreen({super.key});
  @override
  Widget build(BuildContext context) => const AppPage('Inspections', [
        Item(Icons.warning_amber, 'Valve leak, Line 3', 'Today, 2 photos', tag: 'High'),
        Item(Icons.build_outlined, 'Motor vibration', 'Yesterday, voice note', tag: 'Medium'),
        Item(Icons.check_circle_outline, 'Panel check', '26 Dec', tag: 'Done'),
      ]);
}

