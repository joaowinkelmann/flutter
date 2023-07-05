import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  static const routeName = '/home';

  const HomePage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Home'),
        actions: [
          IconButton(
            icon: const Icon(Icons.person),
            onPressed: () {
              // TODO: Implement user icon onPressed functionality
            },
          ),
        ],
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: TextField(
              decoration: InputDecoration(
                hintText: 'Search...',
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12.0),
                ),
              ),
            ),
          ),
          Expanded(
            child: GridView.count(
              crossAxisCount: 2,
              children: [
                _buildActionBlock(
                  icon: Icons.add,
                  description: 'Add',
                  onPressed: () {
                    // TODO: Implement add button onPressed functionality
                  },
                ),
                _buildActionBlock(
                  icon: Icons.edit,
                  description: 'Edit',
                  onPressed: () {
                    // TODO: Implement edit button onPressed functionality
                  },
                ),
                _buildActionBlock(
                  icon: Icons.delete,
                  description: 'Delete',
                  onPressed: () {
                    // TODO: Implement delete button onPressed functionality
                  },
                ),
                _buildActionBlock(
                  icon: Icons.settings,
                  description: 'Settings',
                  onPressed: () {
                    // TODO: Implement settings button onPressed functionality
                  },
                ),
              ],
            ),
          ),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.all(8.0),
            child: Row(
              children: [
                _buildToolButton(
                  icon: Icons.palette,
                  label: 'Color',
                  onPressed: () {
                    // TODO: Implement color button onPressed functionality
                  },
                ),
                _buildToolButton(
                  icon: Icons.brush,
                  label: 'Brush',
                  onPressed: () {
                    // TODO: Implement brush button onPressed functionality
                  },
                ),
                _buildToolButton(
                  icon: Icons.text_format,
                  label: 'Text',
                  onPressed: () {
                    // TODO: Implement text button onPressed functionality
                  },
                ),
                _buildToolButton(
                  icon: Icons.insert_photo,
                  label: 'Photo',
                  onPressed: () {
                    // TODO: Implement photo button onPressed functionality
                  },
                ),
                _buildToolButton(
                  icon: Icons.music_note,
                  label: 'Music',
                  onPressed: () {
                    // TODO: Implement music button onPressed functionality
                  },
                ),
                _buildToolButton(
                  icon: Icons.video_library,
                  label: 'Video',
                  onPressed: () {
                    // TODO: Implement video button onPressed functionality
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildActionBlock({
    required IconData icon,
    required String description,
    required VoidCallback onPressed,
  }) {
    return GestureDetector(
      onTap: onPressed,
      child: Card(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12.0),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              size: 64.0,
            ),
            const SizedBox(height: 8.0),
            Text(
              description,
              style: const TextStyle(
                fontSize: 16.0,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildToolButton({
    required IconData icon,
    required String label,
    required VoidCallback onPressed,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4.0),
      child: ElevatedButton.icon(
        onPressed: onPressed,
        icon: Icon(icon),
        label: Text(label),
        style: ElevatedButton.styleFrom(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20.0),
          ),
        ),
      ),
    );
  }
}
