import 'package:flutter/material.dart';
import '../models.dart';

class ActivityScreen extends StatefulWidget {
  final List<RequestItem> incomingRequests;
  final List<RequestItem> outboundRequests;
  final List<Message> messages;
  final UserProfile currentUser;

  final Function(String requestId, String instructions) onApproveRequest;

  final Function(String requestId) onDeclineRequest;

  final Function(String requestId, String messageText) onSendMessage;

  const ActivityScreen({
    super.key,
    required this.incomingRequests,
    required this.outboundRequests,
    required this.messages,
    required this.currentUser,
    required this.onApproveRequest,
    required this.onDeclineRequest,
    required this.onSendMessage,
  });

  @override
  State<ActivityScreen> createState() => _ActivityScreenState();
}

class _ActivityScreenState extends State<ActivityScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();

    _tabController = TabController(
      length: 2,
      vsync: this,
    );
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          color: Colors.white,
          child: Column(
            children: [
              const SizedBox(height: 10),
              const Row(
                children: [
                  SizedBox(width: 16),
                  Icon(
                    Icons.forum,
                    color: Colors.teal,
                  ),
                  SizedBox(width: 8),
                  Text(
                    'Requests & Activity',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              TabBar(
                controller: _tabController,
                labelColor: Colors.teal,
                unselectedLabelColor: Colors.grey,
                indicatorColor: Colors.teal,
                tabs: [
                  Tab(
                    text: 'Received (${widget.incomingRequests.length})',
                  ),
                  Tab(
                    text: 'Sent (${widget.outboundRequests.length})',
                  ),
                ],
              ),
            ],
          ),
        ),
        Expanded(
          child: TabBarView(
            controller: _tabController,
            children: [
              _buildIncoming(),
              _buildOutgoing(),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildIncoming() {
    if (widget.incomingRequests.isEmpty) {
      return const Center(
        child: Text(
          'No incoming requests',
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: widget.incomingRequests.length,
      itemBuilder: (context, index) {
        final req = widget.incomingRequests[index];

        return Card(
          elevation: 0,
          margin: const EdgeInsets.only(
            bottom: 12,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(
              16,
            ),
            side: BorderSide(
              color: Colors.grey.shade200,
            ),
          ),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 6,
                        vertical: 2,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(
                          0xFFEFF6FF,
                        ),
                        borderRadius: BorderRadius.circular(
                          4,
                        ),
                      ),
                      child: Text(
                        req.itemCategory.displayName,
                        style: const TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                          color: Colors.blue,
                        ),
                      ),
                    ),
                    Text(
                      req.status.toUpperCase(),
                      style: TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                        color: req.status == 'approved'
                            ? Colors.green
                            : Colors.orange,
                      ),
                    ),
                  ],
                ),
                const SizedBox(
                  height: 10,
                ),
                Text(
                  req.itemName,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                  ),
                ),
                const SizedBox(
                  height: 10,
                ),
                Text(
                  req.message,
                  style: const TextStyle(
                    fontSize: 12,
                    color: Color(
                      0xFF64748B,
                    ),
                  ),
                ),
                const SizedBox(
                  height: 12,
                ),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () {
                          widget.onDeclineRequest(
                            req.id,
                          );
                        },
                        child: const Text(
                          'Decline',
                        ),
                      ),
                    ),
                    const SizedBox(
                      width: 10,
                    ),
                    Expanded(
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.teal,
                          foregroundColor: Colors.white,
                        ),
                        onPressed: () {
                          widget.onApproveRequest(
                            req.id,
                            'Pickup approved',
                          );
                        },
                        child: const Text(
                          'Approve',
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildOutgoing() {
    if (widget.outboundRequests.isEmpty) {
      return const Center(
        child: Text(
          'No outgoing requests',
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: widget.outboundRequests.length,
      itemBuilder: (context, index) {
        final req = widget.outboundRequests[index];

        return Card(
          elevation: 0,
          margin: const EdgeInsets.only(
            bottom: 12,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(
              16,
            ),
            side: BorderSide(
              color: Colors.grey.shade200,
            ),
          ),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      req.itemName,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                      ),
                    ),
                    Text(
                      req.status.toUpperCase(),
                      style: TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                        color: req.status == 'approved'
                            ? Colors.green
                            : Colors.orange,
                      ),
                    ),
                  ],
                ),
                const SizedBox(
                  height: 8,
                ),
                Text(
                  req.message,
                  style: const TextStyle(
                    fontSize: 12,
                    color: Color(
                      0xFF64748B,
                    ),
                  ),
                ),
                if (req.pickupInstructions != null) ...[
                  const SizedBox(
                    height: 12,
                  ),
                  Container(
                    padding: const EdgeInsets.all(
                      12,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(
                        0xFFECFDF5,
                      ),
                      borderRadius: BorderRadius.circular(
                        12,
                      ),
                    ),
                    child: Text(
                      req.pickupInstructions!,
                      style: const TextStyle(
                        fontSize: 11,
                        color: Color(
                          0xFF065F46,
                        ),
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
        );
      },
    );
  }
}
