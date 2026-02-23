import 'package:flutter/material.dart';
import '../models/service_data.dart';
import '../widgets/app_avatar.dart';
import 'provider_profile_screen.dart';

class MembersScreen extends StatefulWidget {
  const MembersScreen({super.key});

  @override
  State<MembersScreen> createState() => _MembersScreenState();
}

class _MembersScreenState extends State<MembersScreen> {
  // Combine all providers from database plus any locally added ones
  late List<Map<String, dynamic>> _allMembers;

  @override
  void initState() {
    super.initState();
    _loadMembers();
  }

  void _loadMembers() {
    _allMembers = [];
    final services = ServicesDatabase.getAllServices();

    // Add providers from the database
    int count = 0;
    for (var service in services) {
      for (var provider in service.providers) {
        count++;
        // randomly mark some as inactive for demo
        bool isActive = count % 4 != 0;

        _allMembers.add({
          'name': provider.name,
          'role': '${service.categoryTitle} Specialist',
          'image': provider.imageUrl, // internal ID like 'avatar_1'
          'active': isActive,
          'rating': provider.rating,
        });
      }
    }
  }

  void _navigateToProfile(Map<String, dynamic> member) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ProviderProfileScreen(
          name: member['name'],
          category: member['role'],
          rating: member['rating'],
          imagePath: member['image'],
        ),
      ),
    );
  }

  void _addMember(String name, String role) {
    setState(() {
      _allMembers.insert(0, {
        'name': name,
        'role': role,
        'image': 'avatar_${DateTime.now().millisecondsSinceEpoch}', // Unique ID
        'active': true,
        'rating': 5.0, // New members start with 5.0
      });
    });
  }

  void _showAddMemberDialog() {
    final nameController = TextEditingController();
    final roleController = TextEditingController();

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Add New Member'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: nameController,
              decoration: const InputDecoration(
                labelText: 'Name',
                hintText: 'e.g. Rajesh Kumar',
                prefixIcon: Icon(Icons.person),
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: roleController,
              decoration: const InputDecoration(
                labelText: 'Role',
                hintText: 'e.g. Security Guard',
                prefixIcon: Icon(Icons.badge),
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              if (nameController.text.isNotEmpty &&
                  roleController.text.isNotEmpty) {
                _addMember(nameController.text, roleController.text);
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('${nameController.text} added successfully'),
                  ),
                );
              }
            },
            child: const Text('Add'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Team Members'),
        actions: [
          IconButton(
            icon: const Icon(Icons.person_add_rounded),
            onPressed: _showAddMemberDialog,
          ),
        ],
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: _allMembers.length,
        itemBuilder: (context, index) {
          final member = _allMembers[index];
          return Card(
            margin: const EdgeInsets.only(bottom: 12),
            child: ListTile(
              onTap: () => _navigateToProfile(member),
              contentPadding: const EdgeInsets.all(16),
              leading: Stack(
                children: [
                  AppAvatar(radius: 28, imageUrl: member['image']),
                  if (member['active'])
                    Positioned(
                      right: 0,
                      bottom: 0,
                      child: Container(
                        width: 14,
                        height: 14,
                        decoration: BoxDecoration(
                          color: Colors.green,
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: theme.scaffoldBackgroundColor,
                            width: 2,
                          ),
                        ),
                      ),
                    ),
                ],
              ),
              title: Text(
                member['name'],
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 4),
                  Text(member['role']),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      Icon(Icons.star_rounded, size: 16, color: Colors.amber),
                      const SizedBox(width: 4),
                      Text(
                        member['rating'].toString(),
                        style: const TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: 12,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Text(
                        member['active'] ? 'Active' : 'Inactive',
                        style: TextStyle(
                          color: member['active'] ? Colors.green : Colors.grey,
                          fontWeight: FontWeight.w600,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              trailing: PopupMenuButton(
                icon: const Icon(Icons.more_vert_rounded),
                itemBuilder: (context) => [
                  const PopupMenuItem(
                    value: 'view',
                    child: Text('View Profile'),
                  ),
                  const PopupMenuItem(
                    value: 'message',
                    child: Text('Send Message'),
                  ),
                  const PopupMenuItem(
                    value: 'remove',
                    child: Text('Remove', style: TextStyle(color: Colors.red)),
                  ),
                ],
                onSelected: (value) {
                  if (value == 'view') {
                    _navigateToProfile(member);
                  } else if (value == 'message') {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text('Message sent to ${member['name']}'),
                      ),
                    );
                  } else if (value == 'remove') {
                    setState(() {
                      _allMembers.removeAt(index);
                    });
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Member removed')),
                    );
                  }
                },
              ),
            ),
          );
        },
      ),
    );
  }
}
