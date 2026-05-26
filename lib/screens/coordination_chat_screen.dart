import 'package:flutter/material.dart';
import '../models.dart';

class CoordinationChatScreen extends StatefulWidget {
  final RequestItem request;
  final UserProfile currentUser;
  final List<Message> messages;
  final Function(String messageText) onSendMessage;

  const CoordinationChatScreen({
    super.key,
    required this.request,
    required this.currentUser,
    required this.messages,
    required this.onSendMessage,
  });

  @override
  State<CoordinationChatScreen> createState() => _CoordinationChatScreenState();
}

class _CoordinationChatScreenState extends State<CoordinationChatScreen> {
  final _textController = TextEditingController();
  final _scrollController = ScrollController();

  void _submitMessage() {
    final text = _textController.text.trim();
    if (text.isEmpty) return;

    widget.onSendMessage(text);
    _textController.clear();

    // Scroll to bottom
    Future.delayed(const Duration(milliseconds: 100), () {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 200),
          curve: Curves.easeOut,
        );
      }
    });
  }

  @override
  void dispose() {
    _textController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final correspondentName = widget.request.donorId == widget.currentUser.id
        ? widget.request.receiverName
        : widget.request.donorName;

    return Scaffold(
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Coordination: ${widget.request.itemName}',
              style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
            ),
            Text(
              'With $correspondentName',
              style: const TextStyle(fontSize: 10, color: Colors.grey),
            ),
          ],
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 14),
            child: Chip(
              label: Text(
                widget.request.status.toUpperCase(),
                style: const TextStyle(fontSize: 8, color: Colors.pink, fontWeight: FontWeight.bold),
              ),
              backgroundColor: const Color(0xFFFFF1F2),
              materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          // Banner tip
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(12),
            color: const Color(0xFFEEF2F6),
            child: const Text(
              '💬 Please arrange physical pickup coordinates. Refrain from scheduling deliveries outside the community locker hotspots.',
              style: TextStyle(fontSize: 9.5, color: Colors.slate, height: 1.3),
            ),
          ),

          // Messages Stream
          Expanded(
            child: ListView(
              controller: _scrollController,
              padding: const EdgeInsets.all(16),
              physics: const BouncingScrollPhysics(),
              children: [
                // Sender original note description card
                Center(
                  child: Padding(
                    padding: const EdgeInsets.only(bottom: 16),
                    child: Text(
                      'Request Initiated (${widget.request.dateRequested})',
                      style: const TextStyle(fontSize: 9, color: Colors.grey, fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
                Align(
                  alignment: Alignment.centerLeft,
                  child: Container(
                    margin: const EdgeInsets.only(bottom: 16, right: 32),
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      border: Border.all(color: Colors.grey.shade100),
                      borderRadius: const BorderRadius.only(
                        topRight: Radius.circular(16),
                        bottomLeft: Radius.circular(16),
                        bottomRight: Radius.circular(16),
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'INITIAL REQUEST NOTE:',
                          style: TextStyle(fontSize: 8, fontWeight: FontWeight.bold, color: Colors.grey),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          widget.request.message,
                          style: const TextStyle(fontSize: 11.5, color: Colors.black87),
                        ),
                      ],
                    ),
                  ),
                ),

                // Pickup instructions if approved
                if (widget.request.status == 'approved' && widget.request.pickupInstructions != null)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 16),
                    child: Container(
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: const Color(0xFFECFDF5),
                        border: Border.all(color: const Color(0xFFA7F3D0)),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Column(
                        children: [
                          const Icon(Icons.check_circle, color: Colors.teal, size: 20),
                          const SizedBox(height: 6),
                          const Text(
                            'Request Approved (Hotspot Lockbox Ready)',
                            style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: Color(0xFF065F46)),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            widget.request.pickupInstructions!,
                            style: const TextStyle(fontSize: 11, color: Color(0xFF047857), height: 1.4),
                          ),
                        ],
                      ),
                    ),
                  ),

                // Interactive replies list stream
                ...widget.messages.map((msg) {
                  final isMe = msg.senderId == widget.currentUser.id;
                  final isAuto = msg.text.startsWith('[Automated');
                  return Align(
                    alignment: isMe ? Alignment.centerRight : Alignment.centerLeft,
                    child: Container(
                      margin: EdgeInsets.only(
                        bottom: 12,
                        left: isMe ? 32 : 0,
                        right: isMe ? 0 : 32,
                      ),
                      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                      decoration: BoxDecoration(
                        color: isMe
                            ? const Color(0xFF059669)
                            : isAuto
                                ? const Color(0xFFE2E8F0)
                                : Colors.white,
                        borderRadius: BorderRadius.only(
                          topLeft: const Radius.circular(14),
                          topRight: const Radius.circular(14),
                          bottomLeft: isMe ? const Radius.circular(14) : Radius.zero,
                          bottomRight: isMe ? Radius.zero : const Radius.circular(14),
                        ),
                        border: isMe
                            ? null
                            : Border.all(color: Colors.grey.shade100),
                      ),
                      child: Column(
                        crossAxisAlignment: isMe ? CrossAxisAlignment.end : CrossAxisAlignment.start,
                        children: [
                          Text(
                            msg.text,
                            style: TextStyle(
                              fontSize: 12,
                              color: isMe ? Colors.white : Colors.black87,
                              fontStyle: isAuto ? FontStyle.italic : FontStyle.normal,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            msg.timestamp,
                            style: TextStyle(
                              fontSize: 8,
                              color: isMe ? Colors.white70 : Colors.grey,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                }),
              ],
            ),
          ),

          // Message write line
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            decoration: const BoxDecoration(
              color: Colors.white,
              border: Border(top: BorderSide(color: Color(0xFFEEF2F6))),
            ),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _textController,
                    style: const TextStyle(fontSize: 12),
                    decoration: InputDecoration(
                      hintText: 'Type physical coordinates message...',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(20),
                        borderSide: BorderSide.none,
                      ),
                      filled: true,
                      fillColor: const Color(0xFFF1F5F9),
                      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                IconButton(
                  icon: const Icon(Icons.send, color: Color(0xFF059669)),
                  onPressed: _submitMessage,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
