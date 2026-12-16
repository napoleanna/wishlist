import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:material_ui/material_ui.dart';

class VisibilityFriendsChecklist extends StatelessWidget {
  final List<String> selectedIds;
  final Color accentColor;
  final ValueChanged<List<String>> onChanged;

  const VisibilityFriendsChecklist({
    super.key,
    required this.selectedIds,
    required this.accentColor,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final currentUser = FirebaseAuth.instance.currentUser;
    if (currentUser == null) return const SizedBox.shrink();

    final colorScheme = Theme.of(context).colorScheme;

    return StreamBuilder<QuerySnapshot>(
      stream: FirebaseFirestore.instance
          .collection('users')
          .doc(currentUser.uid)
          .collection('friends')
          .snapshots(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Padding(
            padding: EdgeInsets.all(12),
            child: Center(child: CircularProgressIndicator()),
          );
        }

        final docs = snapshot.data?.docs ?? [];
        if (docs.isEmpty) {
          return Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: colorScheme.surface,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              'No friends found yet.',
              style: TextStyle(
                fontSize: 14,
                color: colorScheme.onSurfaceVariant,
              ),
            ),
          );
        }

        return Container(
          decoration: BoxDecoration(
            color: colorScheme.surface,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Column(
            children: List.generate(docs.length, (index) {
              final doc = docs[index];
              final data = doc.data() as Map<String, dynamic>;
              final friendId = (data['friendId'] as String?) ?? doc.id;
              final friendName = (data['name'] as String?) ?? 'Friend';
              final isChecked = selectedIds.contains(friendId);

              return Column(
                children: [
                  InkWell(
                    borderRadius: BorderRadius.vertical(
                      top: index == 0 ? const Radius.circular(20) : Radius.zero,
                      bottom: index == docs.length - 1
                          ? const Radius.circular(20)
                          : Radius.zero,
                    ),
                    onTap: () => _toggleFriend(friendId, isChecked),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 18,
                        vertical: 14,
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: Text(
                              friendName,
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w500,
                                color: colorScheme.onSurface,
                              ),
                            ),
                          ),
                          Checkbox(
                            value: isChecked,
                            activeColor: accentColor,
                            checkColor: colorScheme.onPrimary,
                            materialTapTargetSize:
                            MaterialTapTargetSize.shrinkWrap,
                            visualDensity: VisualDensity.compact,
                            onChanged: (checked) => _toggleFriend(
                              friendId,
                              !(checked ?? false),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  if (index < docs.length - 1)
                    Divider(
                      height: 1,
                      thickness: 1,
                      color: colorScheme.outlineVariant.withValues(alpha: 0.4),
                    ),
                ],
              );
            }),
          ),
        );
      },
    );
  }

  void _toggleFriend(String friendId, bool currentlyChecked) {
    final updated = List<String>.from(selectedIds);
    if (currentlyChecked) {
      updated.remove(friendId);
    } else if (!updated.contains(friendId)) {
      updated.add(friendId);
    }
    onChanged(updated);
  }
}