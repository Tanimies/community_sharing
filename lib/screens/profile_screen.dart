import 'package:flutter/material.dart';
import '../models.dart';

class ProfileScreen extends StatelessWidget {
  final UserProfile currentUser;
  final int donatedCount;
  final int claimedCount;

  const ProfileScreen({
    super.key,
    required this.currentUser,
    required this.donatedCount,
    required this.claimedCount,
  });

  @override
  Widget build(BuildContext context) {
    final double co2Savings = donatedCount * 1.8;

    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        // HEADER
        Container(
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [
                Color(0xFF059669),
                Color(0xFF047857),
              ],
            ),
            borderRadius: BorderRadius.circular(24),
          ),
          child: Column(
            children: [
              CircleAvatar(
                radius: 42,
                backgroundColor: Colors.white,
                child: Text(
                  currentUser.name[0],
                  style: const TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF059669),
                  ),
                ),
              ),
              const SizedBox(height: 14),
              Text(
                currentUser.name,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                currentUser.contact,
                style: const TextStyle(
                  color: Colors.white70,
                  fontSize: 12,
                ),
              ),
              const SizedBox(height: 12),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: Colors.white24,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  currentUser.location,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 11,
                  ),
                ),
              ),
            ],
          ),
        ),

        const SizedBox(height: 24),

        // STATS
        Row(
          children: [
            Expanded(
              child: _buildStatCard(
                'Points',
                '${currentUser.points}',
                Icons.stars,
                const Color(0xFF6366F1),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _buildStatCard(
                'Donated',
                '$donatedCount',
                Icons.favorite,
                const Color(0xFF059669),
              ),
            ),
          ],
        ),

        const SizedBox(height: 12),

        Row(
          children: [
            Expanded(
              child: _buildStatCard(
                'Claimed',
                '$claimedCount',
                Icons.inventory_2,
                const Color(0xFFF59E0B),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _buildStatCard(
                'CO₂ Saved',
                '${co2Savings.toStringAsFixed(1)}kg',
                Icons.eco,
                const Color(0xFF0EA5E9),
              ),
            ),
          ],
        ),

        const SizedBox(height: 28),

        // BADGES
        const Text(
          'Community Badges',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),

        const SizedBox(height: 14),

        Wrap(
          spacing: 10,
          runSpacing: 10,
          children: [
            _buildBadge(
              'Eco Hero',
              Icons.eco,
              const Color(0xFF059669),
            ),
            _buildBadge(
              'Top Donor',
              Icons.favorite,
              const Color(0xFFDC2626),
            ),
            _buildBadge(
              'Community Helper',
              Icons.people,
              const Color(0xFF7C3AED),
            ),
          ],
        ),

        const SizedBox(height: 28),

        // SETTINGS
        const Text(
          'Settings',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),

        const SizedBox(height: 12),

        _buildTile(
          Icons.notifications,
          'Notifications',
        ),

        _buildTile(
          Icons.lock,
          'Privacy',
        ),

        _buildTile(
          Icons.help,
          'Help & Support',
        ),

        _buildTile(
          Icons.logout,
          'Logout',
        ),
      ],
    );
  }

  Widget _buildStatCard(
    String title,
    String value,
    IconData icon,
    Color color,
  ) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        children: [
          Icon(
            icon,
            color: Colors.white,
            size: 28,
          ),
          const SizedBox(height: 10),
          Text(
            value,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 22,
              fontWeight: FontWeight.w900,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            title,
            style: const TextStyle(
              color: Colors.white70,
              fontSize: 11,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBadge(
    String label,
    IconData icon,
    Color color,
  ) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 14,
        vertical: 10,
      ),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            icon,
            size: 18,
            color: color,
          ),
          const SizedBox(width: 8),
          Text(
            label,
            style: TextStyle(
              color: color,
              fontWeight: FontWeight.bold,
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTile(
    IconData icon,
    String title,
  ) {
    return Card(
      elevation: 0,
      margin: const EdgeInsets.only(bottom: 10),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: ListTile(
        leading: Icon(icon),
        title: Text(title),
        trailing: const Icon(Icons.chevron_right),
      ),
    );
  }
}
