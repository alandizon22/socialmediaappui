import 'package:flutter/material.dart';

class ThreadsPostCard extends StatelessWidget {
  const ThreadsPostCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Left Column: Profile Picture and the Connecting Line
          Column(
            children: [
              const CircleAvatar(
                radius: 20,
                backgroundImage: NetworkImage('https://i.pravatar.cc/150?u=1'),
              ),
              // The "Thread" line connecting to the bottom
              Container(
                width: 2,
                height: 80, // Adjust this or use Expanded in a constrained box
                color: Colors.grey.shade300,
                margin: const EdgeInsets.symmetric(vertical: 8),
              ),
              // Small overlapping avatar (Typical Threads UI)
              const SizedBox(
                height: 20,
                width: 20,
                child: CircleAvatar(
                  radius: 10,
                  backgroundImage: NetworkImage('https://i.pravatar.cc/150?u=2'),
                ),
              ),
            ],
          ),
          const SizedBox(width: 12),

          // Right Column: Content
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header: Username and Time
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'username_here',
                      style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
                    ),
                    Row(
                      children: [
                        Text(
                          '2h',
                          style: TextStyle(color: Colors.grey.shade600),
                        ),
                        const SizedBox(width: 8),
                        const Icon(Icons.more_horiz, size: 18),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 4),

                // Post Text Content
                const Text(
                  'This is a Threads-style post. It handles long text without overflowing because it is wrapped in an Expanded widget.',
                  style: TextStyle(fontSize: 15),
                ),
                const SizedBox(height: 12),

                // Post Image (Optional/Conditional)
                ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: Image.network(
                    'https://picsum.photos/500/300',
                    fit: BoxFit.cover,
                  ),
                ),
                const SizedBox(height: 12),

                // Action Buttons (Like, Reply, Repost, Share)
                Row(
                  children: [
                    _ActionButton(icon: Icons.favorite_border),
                    _ActionButton(icon: Icons.chat_bubble_outline),
                    _ActionButton(icon: Icons.repeat),
                    _ActionButton(icon: Icons.send_outlined),
                  ],
                ),
                const SizedBox(height: 8),

                // Footer: Replies and Likes
                Text(
                  '12 replies • 45 likes',
                  style: TextStyle(color: Colors.grey.shade600, fontSize: 13),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// Helper Widget for Action Buttons to keep code clean
class _ActionButton extends StatelessWidget {
  final IconData icon;
  const _ActionButton({required this.icon});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 16.0),
      child: Icon(icon, size: 22, color: Colors.black87),
    );
  }
}