import 'package:material_ui/material_ui.dart';

class Panel extends StatelessWidget {
  const Panel({super.key, required this.child, this.onTap});
  final Widget child;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final c = Theme.of(context).colorScheme;
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Material(
        color: c.surfaceContainer,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
          side: BorderSide(color: c.outlineVariant),
        ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: Padding(padding: const EdgeInsets.all(12), child: child),
        ),
      ),
    );
  }
}

class Item extends StatelessWidget {
  const Item(this.icon, this.title, this.sub, {super.key, this.tag, this.onTap});
  final IconData icon;
  final String title, sub;
  final String? tag;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final th = Theme.of(context);
    return Panel(
      onTap: onTap,
      child: Row(children: [
        Icon(icon, size: 20, color: th.colorScheme.primary),
        const SizedBox(width: 12),
        Expanded(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(title, style: th.textTheme.titleSmall),
            Text(sub, style: th.textTheme.bodySmall),
          ]),
        ),
        if (tag != null) Text(tag!, style: th.textTheme.labelMedium),
      ]),
    );
  }
}

class AppPage extends StatelessWidget {
  const AppPage(this.title, this.children, {super.key});
  final String title;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) => ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(title, style: Theme.of(context).textTheme.headlineSmall),
          const SizedBox(height: 12),
          ...children,
        ],
      );
}

