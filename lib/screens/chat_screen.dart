import 'dart:async';

import 'package:flutter/material.dart';

import '../theme/app_theme.dart';
import '../widgets/common_widgets.dart';

class _ChatMessage {
  const _ChatMessage({
    required this.text,
    required this.fromDoctor,
    required this.time,
  });

  final String text;
  final bool fromDoctor;
  final String time;
}

class ChatScreen extends StatefulWidget {
  const ChatScreen({super.key});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final TextEditingController _inputController = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  final List<_ChatMessage> _messages = [
    const _ChatMessage(
      text: 'Hello Willie! How are you feeling today?',
      fromDoctor: true,
      time: '09:41',
    ),
    const _ChatMessage(
      text: 'Hi Dr. Carter, I’ve had a mild headache since yesterday.',
      fromDoctor: false,
      time: '09:42',
    ),
    const _ChatMessage(
      text: 'Thanks for sharing. Any fever or changes in sleep?',
      fromDoctor: true,
      time: '09:43',
    ),
    const _ChatMessage(
      text: 'No fever. Sleeping a little less than usual.',
      fromDoctor: false,
      time: '09:44',
    ),
    const _ChatMessage(
      text:
          'Let’s keep monitoring it. Stay hydrated, and I can book a lab test if it continues.',
      fromDoctor: true,
      time: '09:45',
    ),
  ];
  bool _typing = false;
  Timer? _replyTimer;

  static const _quickReplies = [
    'Book a lab test',
    'It’s getting better',
    'Ask about medication',
  ];

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _jumpToBottom());
  }

  @override
  void dispose() {
    _replyTimer?.cancel();
    _inputController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _jumpToBottom() {
    if (!_scrollController.hasClients) return;
    _scrollController.jumpTo(_scrollController.position.maxScrollExtent);
  }

  void _scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!_scrollController.hasClients) return;
      _scrollController.animateTo(
        _scrollController.position.maxScrollExtent,
        duration: const Duration(milliseconds: 260),
        curve: Curves.easeOutCubic,
      );
    });
  }

  String _replyFor(String text) {
    final lower = text.toLowerCase();
    if (lower.contains('lab')) {
      return 'Of course — I’ve added a lab test booking option to your visit summary. You can choose a nearby Harmony lab at your convenience.';
    }
    if (lower.contains('better')) {
      return 'That’s great to hear. Keep resting and stay hydrated, and message me if the headache returns.';
    }
    if (lower.contains('medication')) {
      return 'For a mild headache, hydration and rest usually help first. I’d avoid new medication until we review your history — is there something specific you’re considering?';
    }
    return 'Thanks for the update, Willie. I’ve noted that in your visit record. Let me know if anything changes before our consultation on June 10.';
  }

  void _send([String? preset]) {
    if (_typing) return;
    final text = (preset ?? _inputController.text).trim();
    if (text.isEmpty) return;
    if (preset == null) _inputController.clear();

    setState(() {
      _messages.add(_ChatMessage(text: text, fromDoctor: false, time: '09:46'));
      _typing = true;
    });
    _scrollToBottom();

    _replyTimer?.cancel();
    _replyTimer = Timer(const Duration(milliseconds: 950), () {
      if (!mounted) return;
      setState(() {
        _messages.add(
          _ChatMessage(text: _replyFor(text), fromDoctor: true, time: '09:47'),
        );
        _typing = false;
      });
      _scrollToBottom();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bg,
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 14, 20, 0),
              child: AppTopBar(
                title: 'Chat with Doctor',
                subtitle: 'Dr. Emily Carter · Usually replies in 5 min',
                onBack: () => navigateBack(context),
                trailing: Container(
                  width: 38,
                  height: 38,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.white, width: 2),
                    image: const DecorationImage(
                      image: AssetImage('assets/images/doctor_emily.jpg'),
                      fit: BoxFit.cover,
                      alignment: Alignment(0, -0.35),
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 12),
            Expanded(
              child: ListView(
                controller: _scrollController,
                physics: const BouncingScrollPhysics(),
                padding: const EdgeInsets.fromLTRB(20, 12, 20, 14),
                children: [
                  Center(
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 11,
                        vertical: 5,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFFEAEAE7),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        'Today · June 09',
                        style: appText(
                          size: 9.8,
                          weight: FontWeight.w600,
                          color: AppColors.muted,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  for (final message in _messages)
                    _MessageBubble(message: message),
                  if (_typing) const _TypingBubble(),
                ],
              ),
            ),
            SizedBox(
              height: 38,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                physics: const BouncingScrollPhysics(),
                padding: const EdgeInsets.symmetric(horizontal: 20),
                itemCount: _quickReplies.length,
                separatorBuilder: (_, _) => const SizedBox(width: 8),
                itemBuilder: (context, index) {
                  final reply = _quickReplies[index];
                  return Pressable(
                    onTap: () => _send(reply),
                    semanticLabel: reply,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 14),
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: const Color(0xFFFEFEFD),
                        borderRadius: BorderRadius.circular(19),
                        border: Border.all(color: const Color(0xFFE8E8E5)),
                      ),
                      child: Text(
                        reply,
                        style: appText(
                          size: 11,
                          weight: FontWeight.w600,
                          color: AppColors.inkSoft,
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 10, 20, 12),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Expanded(
                    child: Container(
                      decoration: BoxDecoration(
                        color: const Color(0xFFFEFEFD),
                        borderRadius: BorderRadius.circular(24),
                        border: Border.all(color: const Color(0xFFE9E9E6)),
                        boxShadow: [
                          BoxShadow(
                            color: AppColors.ink.withValues(alpha: 0.04),
                            blurRadius: 14,
                            offset: const Offset(0, 6),
                          ),
                        ],
                      ),
                      child: TextField(
                        controller: _inputController,
                        minLines: 1,
                        maxLines: 4,
                        textInputAction: TextInputAction.send,
                        onSubmitted: (_) => _send(),
                        style: appText(
                          size: 12.5,
                          weight: FontWeight.w500,
                          color: AppColors.ink,
                        ),
                        cursorColor: AppColors.accent,
                        decoration: InputDecoration(
                          hintText: 'Message Dr. Emily Carter…',
                          hintStyle: appText(
                            size: 12.2,
                            weight: FontWeight.w500,
                            color: AppColors.mutedLight,
                          ),
                          border: InputBorder.none,
                          isDense: true,
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 14,
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Pressable(
                    onTap: _send,
                    semanticLabel: 'Send message',
                    child: Container(
                      width: 46,
                      height: 46,
                      decoration: BoxDecoration(
                        color: AppColors.darkPill,
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: AppColors.ink.withValues(alpha: 0.22),
                            blurRadius: 16,
                            offset: const Offset(0, 8),
                          ),
                        ],
                      ),
                      alignment: Alignment.center,
                      child: const Icon(
                        Icons.arrow_upward_rounded,
                        color: Colors.white,
                        size: 20,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _MessageBubble extends StatelessWidget {
  const _MessageBubble({required this.message});

  final _ChatMessage message;

  @override
  Widget build(BuildContext context) {
    final fromDoctor = message.fromDoctor;
    final bubble = Container(
      constraints: const BoxConstraints(maxWidth: 274),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 11),
      decoration: BoxDecoration(
        color: fromDoctor ? const Color(0xFFFEFEFD) : AppColors.darkPill,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(fromDoctor ? 7 : 19),
          topRight: Radius.circular(fromDoctor ? 19 : 7),
          bottomLeft: const Radius.circular(19),
          bottomRight: const Radius.circular(19),
        ),
        border: fromDoctor ? Border.all(color: const Color(0xFFEDEDEA)) : null,
        boxShadow: [
          BoxShadow(
            color: AppColors.ink.withValues(alpha: 0.045),
            blurRadius: 16,
            offset: const Offset(0, 7),
          ),
        ],
      ),
      child: Text(
        message.text,
        style: appText(
          size: 12.2,
          weight: FontWeight.w500,
          color: fromDoctor ? AppColors.ink : Colors.white,
          height: 1.46,
        ),
      ),
    );

    return Padding(
      padding: const EdgeInsets.only(bottom: 13),
      child: Row(
        mainAxisAlignment: fromDoctor
            ? MainAxisAlignment.start
            : MainAxisAlignment.end,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          if (fromDoctor) ...[
            Container(
              width: 26,
              height: 26,
              margin: const EdgeInsets.only(right: 8, bottom: 17),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: Colors.white, width: 1.5),
                image: const DecorationImage(
                  image: AssetImage('assets/images/doctor_emily.jpg'),
                  fit: BoxFit.cover,
                  alignment: Alignment(0, -0.35),
                ),
              ),
            ),
          ],
          Column(
            crossAxisAlignment: fromDoctor
                ? CrossAxisAlignment.start
                : CrossAxisAlignment.end,
            children: [
              bubble,
              const SizedBox(height: 4),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 4),
                child: Text(
                  message.time,
                  style: appText(
                    size: 9,
                    weight: FontWeight.w500,
                    color: AppColors.mutedLight,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _TypingBubble extends StatelessWidget {
  const _TypingBubble();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 13),
      child: Row(
        children: [
          Container(
            width: 26,
            height: 26,
            margin: const EdgeInsets.only(right: 8, bottom: 2),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: Colors.white, width: 1.5),
              image: const DecorationImage(
                image: AssetImage('assets/images/doctor_emily.jpg'),
                fit: BoxFit.cover,
                alignment: Alignment(0, -0.35),
              ),
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 11),
            decoration: BoxDecoration(
              color: const Color(0xFFFEFEFD),
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(7),
                topRight: Radius.circular(19),
                bottomLeft: Radius.circular(19),
                bottomRight: Radius.circular(19),
              ),
              border: Border.all(color: const Color(0xFFEDEDEA)),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                for (var i = 0; i < 3; i++)
                  Container(
                    width: 5.5,
                    height: 5.5,
                    margin: EdgeInsets.only(right: i == 2 ? 0 : 4),
                    decoration: BoxDecoration(
                      color: AppColors.muted.withValues(
                        alpha: i == 1 ? 0.85 : 0.5,
                      ),
                      shape: BoxShape.circle,
                    ),
                  ),
                const SizedBox(width: 6),
                Text(
                  'Dr. Carter is typing',
                  style: appText(
                    size: 10.2,
                    weight: FontWeight.w500,
                    color: AppColors.muted,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
