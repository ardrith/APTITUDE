import 'package:flutter/material.dart';
import '../../core/constants/app_constants.dart';
import '../../core/services/app_state.dart';

class ChatOverlay extends StatefulWidget {
  final AppStateNotifier appState;

  const ChatOverlay({super.key, required this.appState});

  @override
  State<ChatOverlay> createState() => _ChatOverlayState();
}

class _ChatOverlayState extends State<ChatOverlay> with SingleTickerProviderStateMixin {
  bool _isOpen = false;
  final TextEditingController _messageController = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  late AnimationController _animationController;
  late Animation<double> _expandAnimation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 350),
    );
    _expandAnimation = CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeInOutCubic,
    );
  }

  @override
  void dispose() {
    _messageController.dispose();
    _scrollController.dispose();
    _animationController.dispose();
    super.dispose();
  }

  void _toggleChat() {
    setState(() {
      _isOpen = !_isOpen;
      if (_isOpen) {
        _animationController.forward();
        _scrollToBottom();
      } else {
        _animationController.reverse();
      }
    });
  }

  void _scrollToBottom() {
    Future.delayed(const Duration(milliseconds: 100), () {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  void _sendMessage() {
    if (_messageController.text.trim().isEmpty) return;
    widget.appState.sendMessage(_messageController.text);
    _messageController.clear();
    _scrollToBottom();
    
    // Scroll again after response delay
    Future.delayed(const Duration(milliseconds: 1100), _scrollToBottom);
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final isMobile = size.width < 600;

    return Stack(
      alignment: Alignment.bottomRight,
      children: [
        // Slide Out Chat Panel
        Positioned(
          bottom: 90,
          right: isMobile ? 16 : 24,
          child: AnimatedBuilder(
            animation: _expandAnimation,
            builder: (context, child) {
              return Opacity(
                opacity: _expandAnimation.value,
                child: Visibility(
                  visible: _expandAnimation.value > 0.01,
                  child: Transform.translate(
                    offset: Offset(0, 50 * (1 - _expandAnimation.value)),
                    child: child,
                  ),
                ),
              );
            },
            child: Container(
              width: isMobile ? size.width - 32 : 380,
              height: 480,
              decoration: BoxDecoration(
                color: AppConstants.bgCard.withOpacity(0.95),
                borderRadius: BorderRadius.circular(24),
                border: Border.all(
                  color: Colors.white.withOpacity(0.08),
                  width: 1.5,
                ),
                boxShadow: [
                  BoxShadow(
                    color: AppConstants.bgDarker.withOpacity(0.5),
                    blurRadius: 25,
                    spreadRadius: 5,
                  ),
                ],
              ),
              child: Column(
                children: [
                  // Chat Header
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                    decoration: BoxDecoration(
                      gradient: AppConstants.primaryGradient,
                      borderRadius: const BorderRadius.vertical(top: Radius.circular(22)),
                    ),
                    child: Row(
                      children: [
                        CircleAvatar(
                          backgroundColor: Colors.white.withOpacity(0.2),
                          foregroundColor: Colors.white,
                          child: const Icon(Icons.school),
                        ),
                        const SizedBox(width: 12),
                        const Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "Academy Assistant",
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white,
                                  fontSize: 16,
                                ),
                              ),
                              Text(
                                "Online • Ready to Guide You",
                                style: TextStyle(
                                  color: Colors.white70,
                                  fontSize: 11,
                                ),
                              ),
                            ],
                          ),
                        ),
                        IconButton(
                          icon: const Icon(Icons.close, color: Colors.white),
                          onPressed: _toggleChat,
                        )
                      ],
                    ),
                  ),

                  // Chat Message Feed
                  Expanded(
                    child: Container(
                      color: AppConstants.bgDarker.withOpacity(0.2),
                      child: ListView.builder(
                        controller: _scrollController,
                        padding: const EdgeInsets.all(16),
                        itemCount: widget.appState.chatMessages.length,
                        itemBuilder: (context, index) {
                          final msg = widget.appState.chatMessages[index];
                          final isUser = msg['isUser'] as bool;
                          return Align(
                            alignment: isUser ? Alignment.centerRight : Alignment.centerLeft,
                            child: Container(
                              margin: const EdgeInsets.only(bottom: 12),
                              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                              constraints: BoxConstraints(
                                maxWidth: (isMobile ? size.width - 32 : 380) * 0.75,
                              ),
                              decoration: BoxDecoration(
                                color: isUser
                                    ? AppConstants.accentCyan.withOpacity(0.15)
                                    : AppConstants.bgCard,
                                borderRadius: BorderRadius.only(
                                  topLeft: const Radius.circular(16),
                                  topRight: const Radius.circular(16),
                                  bottomLeft: Radius.circular(isUser ? 16 : 0),
                                  bottomRight: Radius.circular(isUser ? 0 : 16),
                                ),
                                border: Border.all(
                                  color: isUser
                                      ? AppConstants.accentCyan.withOpacity(0.3)
                                      : Colors.white.withOpacity(0.04),
                                  width: 1.2,
                                ),
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    msg['text'] as String,
                                    style: TextStyle(
                                      color: isUser ? AppConstants.accentCyan : AppConstants.textPrimary,
                                      fontSize: 14,
                                      height: 1.35,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Align(
                                    alignment: Alignment.bottomRight,
                                    child: Text(
                                      msg['timestamp'] as String,
                                      style: TextStyle(
                                        color: AppConstants.textSecondary.withOpacity(0.5),
                                        fontSize: 9,
                                      ),
                                    ),
                                  )
                                ],
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                  ),

                  // Chat Quick Options
                  Container(
                    height: 40,
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    color: AppConstants.bgDarker.withOpacity(0.3),
                    child: ListView(
                      scrollDirection: Axis.horizontal,
                      children: [
                        _buildQuickChip("Tell me about course fees"),
                        _buildQuickChip("How long are courses?"),
                        _buildQuickChip("Do you help with placements?"),
                      ],
                    ),
                  ),

                  // Chat Footer Inputs
                  Padding(
                    padding: const EdgeInsets.all(12.0),
                    child: Row(
                      children: [
                        Expanded(
                          child: TextField(
                            controller: _messageController,
                            style: const TextStyle(fontSize: 14, color: AppConstants.textPrimary),
                            decoration: InputDecoration(
                              hintText: "Type your query...",
                              filled: true,
                              fillColor: AppConstants.bgDarker.withOpacity(0.4),
                              contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(30),
                                borderSide: BorderSide.none,
                              ),
                            ),
                            onSubmitted: (_) => _sendMessage(),
                          ),
                        ),
                        const SizedBox(width: 8),
                        GestureDetector(
                          onTap: _sendMessage,
                          child: Container(
                            padding: const EdgeInsets.all(12),
                            decoration: const BoxDecoration(
                              shape: BoxShape.circle,
                              gradient: AppConstants.primaryGradient,
                            ),
                            child: const Icon(Icons.send, color: Colors.white, size: 18),
                          ),
                        ),
                      ],
                    ),
                  )
                ],
              ),
            ),
          ),
        ),

        // Sticky Floating Circular Bubble
        Positioned(
          bottom: 24,
          right: isMobile ? 16 : 24,
          child: GestureDetector(
            onTap: _toggleChat,
            child: Container(
              width: 58,
              height: 58,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: AppConstants.primaryGradient,
                boxShadow: [
                  BoxShadow(
                    color: AppConstants.accentCyan.withOpacity(0.35),
                    blurRadius: 15,
                    spreadRadius: 2,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: AnimatedSwitcher(
                duration: const Duration(milliseconds: 250),
                transitionBuilder: (child, animation) {
                  return RotationTransition(
                    turns: animation,
                    child: ScaleTransition(scale: animation, child: child),
                  );
                },
                child: _isOpen
                    ? const Icon(Icons.close, color: Colors.white, size: 28, key: ValueKey('close'))
                    : const Icon(Icons.forum, color: Colors.white, size: 28, key: ValueKey('chat')),
              ),
            ),
          ),
        )
      ],
    );
  }

  Widget _buildQuickChip(String label) {
    return Container(
      margin: const EdgeInsets.only(right: 8, top: 8, bottom: 8),
      child: ActionChip(
        label: Text(
          label,
          style: const TextStyle(fontSize: 10, color: AppConstants.accentCyan),
        ),
        backgroundColor: AppConstants.accentCyan.withOpacity(0.08),
        side: BorderSide(color: AppConstants.accentCyan.withOpacity(0.2)),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        onPressed: () {
          _messageController.text = label;
          _sendMessage();
        },
      ),
    );
  }
}
