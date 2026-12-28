import 'package:firebase_ai/firebase_ai.dart';
import 'package:material_ui/material_ui.dart';

class ChatScreen extends StatefulWidget {
  const ChatScreen({super.key});
  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final input = TextEditingController();
  final messages = <(String, bool)>[];
  ChatSession? session;
  bool busy = false;

  ChatSession newSession() => FirebaseAI.googleAI()
      .generativeModel(
        model: 'gemini-helium',
        systemInstruction: Content.system(
            'You are FieldMind, an assistant for field technicians. Reply in the '
            "user's language, briefly, in plain text without markdown. You have "
            'not read any of their documents. Mention safety steps when relevant.'),
      )
      .startChat();

  Future<void> send([String? preset]) async {
    final q = (preset ?? input.text).trim();
    if (q.isEmpty || busy) return;
    input.clear();
    setState(() {
      busy = true;
      messages..add((q, true))..add(('', false));
    });
    var answer = '';
    try {
      session ??= newSession();
      await for (final part in session!.sendMessageStream(Content.text(q))) {
        answer += part.text ?? '';
        if (!mounted) return;
        setState(() => messages.last = (answer, false));
      }
      if (answer.isEmpty) answer = 'No answer came back. Try rephrasing.';
    } catch (e) {
      debugPrint('AI error: $e');
      answer = 'Could not get an answer. Check your internet and try again.';
    }
    if (!mounted) return;
    setState(() {
      messages.last = (answer, false);
      busy = false;
    });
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
      Padding(
        padding: const EdgeInsets.fromLTRB(16, 8, 8, 0),
        child: Row(children: [
          Image.asset('assets/icon.png', width: 28, height: 28),
          const SizedBox(width: 10),
          Expanded(child: Text('Ask FieldMind', style: th.textTheme.titleMedium)),
          IconButton(
            tooltip: 'New chat',
            icon: const Icon(Icons.add_comment_outlined, size: 20),
            onPressed: busy
                ? null
                : () => setState(() {
                      messages.clear();
                      session = null;
                    }),
          ),
        ]),
      ),
      Expanded(
        child: messages.isEmpty
            ? Center(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(16),
                  child: Column(children: [
                    Text('What are you working on?', style: th.textTheme.titleMedium),
                    const SizedBox(height: 12),
                    Wrap(spacing: 8, alignment: WrapAlignment.center, children: [
                      for (final s in const [
                        'How do I prime a pump?',
                        'Causes of motor vibration',
                        'Electrical panel safety checklist',
                      ])
                        ActionChip(
                            label: Text(s, style: th.textTheme.labelMedium),
                            onPressed: () => send(s)),
                    ]),
                  ]),
                ),
              )
            : ListView.builder(
                reverse: true,
                padding: const EdgeInsets.all(16),
                itemCount: messages.length,
                itemBuilder: (_, i) {
                  final (text, user) = messages[messages.length - 1 - i];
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
                      child: SelectableText(text.isEmpty ? 'Thinking...' : text,
                          style: th.textTheme.bodyMedium
                              ?.copyWith(color: user ? c.onPrimary : c.onSurface)),
                    ),
                  );
                },
              ),
      ),
      Padding(
        padding: const EdgeInsets.fromLTRB(12, 4, 12, 4),
        child: TextField(
          controller: input,
          onSubmitted: (_) => send(),
          minLines: 1,
          maxLines: 4,
          textInputAction: TextInputAction.send,
          style: th.textTheme.bodyLarge,
          decoration: InputDecoration(
            hintText: 'Ask a field question',
            filled: true,
            fillColor: c.surfaceContainer,
            isDense: true,
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(24)),
            suffixIcon: IconButton(
              tooltip: 'Send',
              onPressed: busy ? null : send,
              icon: const Icon(Icons.send_rounded, size: 18),
            ),
          ),
        ),
      ),
      Padding(
        padding: const EdgeInsets.only(bottom: 6),
        child: Text('AI can be wrong. Verify safety-critical steps.',
            style: th.textTheme.bodySmall),
      ),
    ]);
  }
}
