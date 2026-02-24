import 'package:flutter/material.dart';

void main() {
  runApp(const MaterialApp(
    debugShowCheckedModeBanner: false,
    home: HomeScreen(),
  ));
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      // 1. INSTAGRAM STYLE APP BAR
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0.5,
        centerTitle: false,
        title: const Text(
          'Instagram',
          style: TextStyle(
            color: Colors.black,
            fontSize: 28,
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          IconButton(icon: const Icon(Icons.favorite_border, color: Colors.black), onPressed: () {}),
          IconButton(icon: const Icon(Icons.send_outlined, color: Colors.black), onPressed: () {}),
        ],
      ),

      // 2. MAIN BODY (Stories + Threads Posts)
      body: SingleChildScrollView(
        child: Column(
          children: [
            const StoryFeedSection(),
            const Divider(height: 1),
            // ListView with shrinkWrap to prevent "Vertical viewport" errors
            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: 10,
              itemBuilder: (context, index) => const ThreadsPostCard(),
            ),
          ],
        ),
      ),

      // 3. TELEGRAM STYLE EXPANDABLE FLOATING BAR
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      floatingActionButton: const ExpandableFloatingBar(),

      // 4. INSTAGRAM STYLE BOTTOM NAVIGATION
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: (index) => setState(() => _selectedIndex = index),
        type: BottomNavigationBarType.fixed,
        backgroundColor: Colors.white,
        selectedItemColor: Colors.black,
        unselectedItemColor: Colors.grey,
        showSelectedLabels: false,
        showUnselectedLabels: false,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home_filled), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.search), label: 'Search'),
          BottomNavigationBarItem(icon: Icon(Icons.add_box_outlined), label: 'Add'),
          BottomNavigationBarItem(icon: Icon(Icons.movie_outlined), label: 'Reels'),
          BottomNavigationBarItem(icon: Icon(Icons.person_outline), label: 'Profile'),
        ],
      ),
    );
  }
}

// --- COMPONENT: Expandable Floating Bar (Telegram Style) ---
class ExpandableFloatingBar extends StatefulWidget {
  const ExpandableFloatingBar({super.key});

  @override
  State<ExpandableFloatingBar> createState() => _ExpandableFloatingBarState();
}

class _ExpandableFloatingBarState extends State<ExpandableFloatingBar> {
  bool isExpanded = false;

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
      width: isExpanded ? 240 : 60, // Expands from 60 to 240
      height: 60,
      decoration: BoxDecoration(
        color: const Color(0xFF24A1DE), // Telegram Blue
        borderRadius: BorderRadius.circular(30),
        boxShadow: [
          BoxShadow(color: Colors.black26, blurRadius: 10, offset: const Offset(0, 4))
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          // Toggle Search/Close Button
          IconButton(
            icon: Icon(isExpanded ? Icons.close : Icons.search, color: Colors.white),
            onPressed: () => setState(() => isExpanded = !isExpanded),
          ),

          if (isExpanded) ...[
            const VerticalDivider(color: Colors.white54, indent: 15, endIndent: 15),
            // Posting Button
            IconButton(
              icon: const Icon(Icons.add_box_outlined, color: Colors.white),
              onPressed: () => print("Opening Post..."),
            ),
            // New Thread/Message Button
            IconButton(
              icon: const Icon(Icons.alternate_email, color: Colors.white),
              onPressed: () => print("Opening Threads..."),
            ),
          ],
        ],
      ),
    );
  }
}

// --- COMPONENT: Instagram Stories ---
class StoryFeedSection extends StatelessWidget {
  const StoryFeedSection({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 110,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 8),
        itemCount: 8,
        itemBuilder: (context, index) {
          return Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              children: [
                Container(
                  padding: const EdgeInsets.all(2.5),
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: LinearGradient(colors: [Colors.yellow, Colors.orange, Colors.red, Colors.purple]),
                  ),
                  child: Container(
                    padding: const EdgeInsets.all(2),
                    decoration: const BoxDecoration(color: Colors.white, shape: BoxShape.circle),
                    child: CircleAvatar(
                      radius: 30,
                      backgroundImage: NetworkImage('https://i.pravatar.cc/150?u=$index'),
                    ),
                  ),
                ),
                const SizedBox(height: 4),
                const Text('user_name', style: TextStyle(fontSize: 11)),
              ],
            ),
          );
        },
      ),
    );
  }
}

// --- COMPONENT: Threads Style Post Card ---
class ThreadsPostCard extends StatelessWidget {
  const ThreadsPostCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Column(
            children: [
              const CircleAvatar(
                radius: 20,
                backgroundImage: NetworkImage('https://i.pravatar.cc/150?u=thread'),
              ),
              Container(width: 2, height: 80, color: Colors.grey.shade200, margin: const EdgeInsets.symmetric(vertical: 8)),
              const CircleAvatar(
                radius: 10,
                backgroundImage: NetworkImage('https://i.pravatar.cc/150?u=reply'),
              ),
            ],
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('username', style: TextStyle(fontWeight: FontWeight.bold)),
                    Icon(Icons.more_horiz, color: Colors.grey),
                  ],
                ),
                const Text('Integrating Instagram feed with a Telegram floating menu and Threads post style!'),
                const SizedBox(height: 10),
                ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: Image.network('https://picsum.photos/400/250'),
                ),
                const SizedBox(height: 12),
                const Row(
                  children: [
                    Icon(Icons.favorite_border, size: 20),
                    SizedBox(width: 15),
                    Icon(Icons.chat_bubble_outline, size: 20),
                    SizedBox(width: 15),
                    Icon(Icons.repeat, size: 20),
                    SizedBox(width: 15),
                    Icon(Icons.send_outlined, size: 20),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}