import 'package:material_ui/material_ui.dart';

class ChatScreen extends StatefulWidget {
  const ChatScreen({super.key});
  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final input = TextEditingController();
  // (text, isUser, source)
  final messages = <(String, bool, String?)>[
    ('How do I prime the pump?', true, null),
    ('Close the outlet valve, fill the casing, then open the air vent.', false,
        'Sample answer, Pump manual p. 14'),
  ];

  void send() {
    final q = input.text.trim();
    if (q.isEmpty) return;
    setState(() {
      messages.add((q, true, null));
      messages.add(('AI is not connected yet. This is a UI preview.', false, null));
    });
    input.clear();
  }

  @override
  void dispose() {
    input.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final th = Theme.of(context);
    final c = th.colorScheme;
    return Column(children: [
      Expanded(
        child: ListView.builder(
          reverse: true,
          padding: const EdgeInsets.all(16),
          itemCount: messages.length,
          itemBuilder: (_, i) {
            final (text, user, source) = messages[messages.length - 1 - i];
            return Align(
              alignment: user ? Alignment.centerRight : Alignment.centerLeft,
              child: Container(
                constraints: const BoxConstraints(maxWidth: 300),
                margin: const EdgeInsets.only(top: 8),
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 9),
                decoration: BoxDecoration(
                  color: user ? c.primary : c.surfaceContainer,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(text,
                      style: th.textTheme.bodyMedium
                          ?.copyWith(color: user ? c.onPrimary : c.onSurface)),
                  if (source != null)
                    Padding(
                      padding: const EdgeInsets.only(top: 6),
                      child: Text(source, style: th.textTheme.bodySmall),
                    ),
                ]),
              ),
            );
          },
        ),
      ),
      Padding(
        padding: const EdgeInsets.fromLTRB(12, 4, 12, 12),
        child: TextField(
          controller: input,
          onSubmitted: (_) => send(),
          style: th.textTheme.bodyLarge,
          decoration: InputDecoration(
            hintText: 'Ask about your documents',
            filled: true,
            fillColor: c.surfaceContainer,
            isDense: true,
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(24)),
            suffixIcon: IconButton(
              tooltip: 'Send',
              onPressed: send,
              icon: const Icon(Icons.send_rounded, size: 18),
            ),
          ),
        ),
      ),
    ]);
  }
}
