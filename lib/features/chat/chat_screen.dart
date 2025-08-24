
import 'package:flutter/material.dart';

class ChatScreen extends StatefulWidget {
  const ChatScreen({super.key});
  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final messages = <Map<String,String>>[{'role':'bot','text':'Hi! I am your wellness companion. How are you feeling today?'}];
  final ctrl = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(child: ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: messages.length,
          itemBuilder: (c,i) {
            final m = messages[i]; final isUser = m['role']=='user';
            return Align(
              alignment: isUser ? Alignment.centerRight : Alignment.centerLeft,
              child: Container(
                margin: const EdgeInsets.symmetric(vertical: 6),
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: isUser ? Theme.of(context).colorScheme.primaryContainer : Theme.of(context).colorScheme.surfaceVariant,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Text(m['text']!),
              ),
            );
          },
        )),
        Padding(
          padding: const EdgeInsets.all(8),
          child: Row(children: [
            Expanded(child: TextField(controller: ctrl, decoration: const InputDecoration(hintText: 'Type a message...'))),
            const SizedBox(width: 8),
            FilledButton(onPressed: (){
              final t = ctrl.text.trim(); if (t.isEmpty) return;
              setState((){
                messages.add({'role':'user','text':t});
                messages.add({'role':'bot','text':'Thanks for sharing. Try a 2-minute breathing exercise. You are not alone.'});
              });
              ctrl.clear();
            }, child: const Icon(Icons.send))
          ]),
        )
      ],
    );
  }
}
