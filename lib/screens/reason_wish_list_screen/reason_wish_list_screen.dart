import 'package:material_ui/material_ui.dart';
import 'package:wishlist/models/wish.dart';
import 'package:wishlist/screens/reason_wish_list_screen/widgets/reason_wish_list_dialogs.dart';

import '../../firebase_data/firestore_service.dart';
import '../../widgets/wish_card.dart';
import '../wish_creation_screen/wish_creation_screen.dart';
import 'widgets/add_wish_button.dart';
import 'widgets/reason_wish_list_header.dart';

class ReasonWishListScreen extends StatefulWidget {
  final String listId;
  final String title;
  final String userId;
  final String? initialImage;

  const ReasonWishListScreen({
    super.key,
    required this.listId,
    required this.title,
    required this.userId,
    this.initialImage,
  });

  @override
  State<ReasonWishListScreen> createState() => _ReasonWishListScreenState();
}

class _ReasonWishListScreenState extends State<ReasonWishListScreen> {
  final _firestoreService = FirestoreService();
  late String _currentTitle;
  late String? _currentImage;

  @override
  void initState() {
    super.initState();
    _currentTitle = widget.title;
    _currentImage = widget.initialImage;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF0EEFF),
      body: SafeArea(
        child: StreamBuilder<List<Wish>>(
          stream: _firestoreService.getWishesByListId(
            widget.userId,
            widget.listId,
          ),
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(child: CircularProgressIndicator());
            }

            final wishes = snapshot.data ?? [];

            return Column(
              children: [
                ReasonWishListHeader(
                  title: _currentTitle,
                  wishCount: wishes.length,
                  onEditName: () => ReasonWishListDialogs.showEditNameDialog(
                    context: context,
                    firestoreService: _firestoreService,
                    userId: widget.userId,
                    listId: widget.listId,
                    currentTitle: _currentTitle,
                    currentImage: _currentImage,
                    isMounted: mounted,
                    onUpdated: (newTitle) =>
                        setState(() => _currentTitle = newTitle),
                  ),
                  onEditPhoto: () => ReasonWishListDialogs.showEditPhotoDialog(
                    context: context,
                    firestoreService: _firestoreService,
                    userId: widget.userId,
                    listId: widget.listId,
                    currentTitle: _currentTitle,
                    currentImage: _currentImage,
                    isMounted: mounted,
                    onUpdated: (newImage) =>
                        setState(() => _currentImage = newImage),
                  ),
                  onSelectWishes: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Selection mode coming next')),
                    );
                  },
                  onDelete: () => ReasonWishListDialogs.showDeleteWishlistDialog(
                    context: context,
                    firestoreService: _firestoreService,
                    userId: widget.userId,
                    listId: widget.listId,
                    currentTitle: _currentTitle,
                  ),
                ),
                Expanded(
                  child: wishes.isEmpty
                      ? _buildEmptyState()
                      : _buildWishList(context, wishes),
                ),
              ],
            );
          },
        ),
      ),
      floatingActionButton: AddWishButton(
        userId: widget.userId,
        listId: widget.listId,
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
    );
  }

  Widget _buildWishList(BuildContext context, List<Wish> wishes) {
    return ListView.builder(
      padding: const EdgeInsets.fromLTRB(10, 10, 10, 100),
      itemCount: wishes.length,
      itemBuilder: (context, index) {
        final wish = wishes[index];
        return WishCard(
          wish: wish,
          onEdit: () => _openEditWish(context, wish),
          onDelete: () => _firestoreService.deleteWish(widget.userId, wish.id),
        );
      },
    );
  }

  Widget _buildEmptyState() {
    return const Center(
      child: Padding(
        padding: EdgeInsets.only(bottom: 80),
        child: Text(
          'No wishes yet',
          style: TextStyle(color: Color(0xFF8E79A8), fontSize: 17),
        ),
      ),
    );
  }

  void _openEditWish(BuildContext context, Wish wish) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => WishCreationScreen(
          userId: widget.userId,
          existingWish: wish,
        ),
      ),
    );
  }
}