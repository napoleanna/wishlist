import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:material_ui/material_ui.dart';

class PrivateFriendsSelector extends StatelessWidget {
  final List<String> selectedIds;
  final Color accentColor;
  final Color textColor;
  final ValueChanged<List<String>> onChanged;

  const PrivateFriendsSelector({
    super.key,
    required this.selectedIds,
    required this.accentColor,
    required this.textColor,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final currentUser = FirebaseAuth.instance.currentUser;
    if (currentUser == null) return const SizedBox.shrink();

    return StreamBuilder<QuerySnapshot>(
      stream: FirebaseFirestore.instance
          .collection('users')
          .doc(currentUser.uid)
          .collection('friends')
          .snapshots(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Padding(
            padding: EdgeInsets.symmetric(vertical: 8),
            child: Center(child: CircularProgressIndicator()),
          );
        }

        final docs = snapshot.data?.docs ?? [];
        if (docs.isEmpty) {
          return Text(
            'You have no friends yet. Add friends to share private lists.',
            style: TextStyle(
              fontSize: 12,
              color: textColor.withValues(alpha: 0.65),
            ),
          );
        }

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Select friends who can view:',
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: textColor,
              ),
            ),
            const SizedBox(height: 8),
            ...docs.map((doc) {
              final data = doc.data() as Map<String, dynamic>;
              final friendId = (data['friendId'] as String?) ?? doc.id;
              final friendName = (data['name'] as String?) ?? 'Friend';
              final isChecked = selectedIds.contains(friendId);

              return CheckboxListTile(
                value: isChecked,
                activeColor: accentColor,
                contentPadding: EdgeInsets.zero,
                title: Text(
                  friendName,
                  style: TextStyle(color: textColor, fontSize: 14),
                ),
                onChanged: (checked) {
                  final updated = List<String>.from(selectedIds);
                  if (checked == true) {
                    if (!updated.contains(friendId)) updated.add(friendId);
                  } else {
                    updated.remove(friendId);
                  }
                  onChanged(updated);
                },
              );
            }),
          ],
        );
      },
    );
  }
}