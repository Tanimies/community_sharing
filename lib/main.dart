import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';

import 'models.dart';

import 'screens/login_screen.dart';
import 'screens/explore_screen.dart';
import 'screens/donate_screen.dart';
import 'screens/activity_screen.dart';
import 'screens/profile_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Hive.initFlutter();

  await Hive.openBox('communityBox');

  runApp(const CommunityShelfApp());
}

class CommunityShelfApp extends StatelessWidget {
  const CommunityShelfApp({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Community Shelf',
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(
          0xFFF8FAFC,
        ),
      ),
      home: const RootScreen(),
    );
  }
}

class RootScreen extends StatefulWidget {
  const RootScreen({
    super.key,
  });

  @override
  State<RootScreen> createState() => _RootScreenState();
}

class _RootScreenState extends State<RootScreen> {
  final box = Hive.box('communityBox');

  String? _loggedUser;

  @override
  void initState() {
    super.initState();

    _loggedUser = box.get('loggedUser');
  }

  void _login(String username) {
    box.put(
      'loggedUser',
      username,
    );

    setState(() {
      _loggedUser = username;
    });
  }

  void _logout() {
    box.delete('loggedUser');

    setState(() {
      _loggedUser = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_loggedUser == null) {
      return LoginScreen(
        onLogin: _login,
      );
    }

    return MainNavigationFrame(
      username: _loggedUser!,
      onLogout: _logout,
    );
  }
}

class MainNavigationFrame extends StatefulWidget {
  final String username;

  final VoidCallback onLogout;

  const MainNavigationFrame({
    super.key,
    required this.username,
    required this.onLogout,
  });

  @override
  State<MainNavigationFrame> createState() => _MainNavigationFrameState();
}

class _MainNavigationFrameState extends State<MainNavigationFrame> {
  final box = Hive.box('communityBox');

  int _currentTabIdx = 0;

  late List<Item> _items;

  final List<RequestItem> _requests = [];

  final List<Message> _messages = [];

  late UserProfile _currentUser;

  @override
  void initState() {
    super.initState();

    _currentUser = UserProfile(
      id: widget.username,
      name: widget.username,
      contact: '',
      role: 'both',
      points: 0,
      location: '',
    );

    _loadItems();
  }

  void _loadItems() {
    final data = box.get('items');

    if (data != null) {
      _items = (data as List)
          .map(
            (e) => Item.fromJson(
              Map<String, dynamic>.from(
                e,
              ),
            ),
          )
          .toList();
    } else {
      _items = [];
      _saveItems();
    }
  }

  void _saveItems() {
    final jsonList = _items
        .map(
          (e) => e.toJson(),
        )
        .toList();

    box.put('items', jsonList);
  }

  void _handleAddItem(
    String name,
    ItemCategory category,
    String condition,
    String description,
    String location,
  ) {
    final newItem = Item(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      name: name,
      category: category,
      description: description,
      condition: condition,
      donorId: _currentUser.id,
      donorName: _currentUser.name,
      donorContact: _currentUser.contact,
      location: location,
      datePosted: DateTime.now().toString(),
      status: 'available',
    );

    setState(() {
      _items.insert(0, newItem);
    });

    _saveItems();
  }

  void _handleDeleteItem(String itemId) {
    setState(() {
      _items.removeWhere(
        (item) => item.id == itemId,
      );
    });

    _saveItems();
  }

  void _handleRequestItem(
    String itemId,
    String message,
    String name,
    String contact,
  ) {
    final item = _items.firstWhere(
      (e) => e.id == itemId,
    );

    final request = RequestItem(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      itemId: item.id,
      itemName: item.name,
      itemCategory: item.category,
      donorId: item.donorId,
      donorName: item.donorName,
      receiverId: _currentUser.id,
      receiverName: name,
      receiverContact: contact,
      message: message,
      status: 'pending',
      dateRequested: DateTime.now().toString(),
    );

    setState(() {
      _requests.insert(0, request);
    });
  }

  void _handleApproveRequest(
    String requestId,
    String instructions,
  ) {
    setState(() {
      for (var req in _requests) {
        if (req.id == requestId) {
          req.status = 'approved';

          req.pickupInstructions = instructions;
        }
      }
    });
  }

  void _handleDeclineRequest(String requestId) {
    setState(() {
      for (var req in _requests) {
        if (req.id == requestId) {
          req.status = 'declined';
        }
      }
    });
  }

  void _handleSendMessage(
    String requestId,
    String text,
  ) {
    final msg = Message(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      requestId: requestId,
      senderId: _currentUser.id,
      text: text,
      timestamp: TimeOfDay.now().format(context),
    );

    setState(() {
      _messages.add(msg);
    });
  }

  @override
  Widget build(BuildContext context) {
    final screens = [
      ExploreScreen(
        items: _items,
        currentUser: _currentUser,
        onRequestClaim: _handleRequestItem,
      ),
      DonateScreen(
        myItems: _items
            .where(
              (e) => e.donorId == _currentUser.id,
            )
            .toList(),
        currentUser: _currentUser,
        onPublishDonation: _handleAddItem,
        onDeleteItem: _handleDeleteItem,
      ),
      ActivityScreen(
        incomingRequests: _requests
            .where(
              (e) => e.donorId == _currentUser.id,
            )
            .toList(),
        outboundRequests: _requests
            .where(
              (e) => e.receiverId == _currentUser.id,
            )
            .toList(),
        messages: _messages,
        currentUser: _currentUser,
        onApproveRequest: _handleApproveRequest,
        onDeclineRequest: _handleDeclineRequest,
        onSendMessage: _handleSendMessage,
      ),
      ProfileScreen(
        currentUser: _currentUser,
        donatedCount: _items
            .where(
              (e) => e.donorId == _currentUser.id,
            )
            .length,
        claimedCount: _requests
            .where(
              (e) => e.receiverId == _currentUser.id && e.status == 'approved',
            )
            .length,
      ),
    ];

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Welcome ${widget.username}',
        ),
        actions: [
          IconButton(
            onPressed: widget.onLogout,
            icon: const Icon(
              Icons.logout,
            ),
          ),
        ],
      ),
      body: SafeArea(
        child: screens[_currentTabIdx],
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _currentTabIdx,
        onDestinationSelected: (index) {
          setState(() {
            _currentTabIdx = index;
          });
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(
              Icons.explore_outlined,
            ),
            selectedIcon: Icon(Icons.explore),
            label: 'Explore',
          ),
          NavigationDestination(
            icon: Icon(
              Icons.favorite_outline,
            ),
            selectedIcon: Icon(Icons.favorite),
            label: 'Donate',
          ),
          NavigationDestination(
            icon: Icon(
              Icons.forum_outlined,
            ),
            selectedIcon: Icon(Icons.forum),
            label: 'Activity',
          ),
          NavigationDestination(
            icon: Icon(
              Icons.person_outline,
            ),
            selectedIcon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}
