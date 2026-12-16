import 'package:material_ui/material_ui.dart';
import 'package:wishlist/models/wish.dart';
import 'package:wishlist/screens/reason_wish_list_screen/widgets/reason_wish_list_bulk_actions.dart';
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
  final bool initialIsPublic;
  final List<String> initialAllowedUserIds;

  const ReasonWishListScreen({
    super.key,
    required this.listId,
    required this.title,
    required this.userId,
    this.initialImage,
    this.initialIsPublic = true,
    this.initialAllowedUserIds = const [],
  });

  @override
  State<ReasonWishListScreen> createState() => _ReasonWishListScreenState();
}

class _ReasonWishListScreenState extends State<ReasonWishListScreen> {
  final _firestoreService = FirestoreService();
  late String _currentTitle;
  late String? _currentImage;
  late bool _currentIsPublic;
  late List<String> _currentAllowedUserIds;

  bool _isSelectionMode = false;
  final Set<String> _selectedWishIds = {};

  @override
  void initState() {
    super.initState();
    _currentTitle = widget.title;
    _currentImage = widget.initialImage;
    _currentIsPublic = widget.initialIsPublic;
    _currentAllowedUserIds = List<String>.from(widget.initialAllowedUserIds);
  }

  void _enterSelectionMode() {
    setState(() {
      _isSelectionMode = true;
      _selectedWishIds.clear();
    });
  }

  void _exitSelectionMode() {
    setState(() {
      _isSelectionMode = false;
      _selectedWishIds.clear();
    });
  }

  void _toggleWishSelection(String wishId) {
    setState(() {
      if (_selectedWishIds.contains(wishId)) {
        _selectedWishIds.remove(wishId);
      } else {
        _selectedWishIds.add(wishId);
      }
    });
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
            final selectedWishes =
            wishes.where((w) => _selectedWishIds.contains(w.id)).toList();

            return Column(
              children: [
                if (_isSelectionMode)
                  _buildSelectionBar(wishes)
                else
                  ReasonWishListHeader(
                    title: _currentTitle,
                    wishCount: wishes.length,
                    isPublic: _currentIsPublic,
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
                    onEditPhoto: () =>
                        ReasonWishListDialogs.showEditPhotoDialog(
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
                    onSelectWishes: _enterSelectionMode,
                    onEditVisibility: () =>
                        ReasonWishListDialogs.showEditVisibilityDialog(
                          context: context,
                          firestoreService: _firestoreService,
                          userId: widget.userId,
                          listId: widget.listId,
                          currentTitle: _currentTitle,
                          currentImage: _currentImage,
                          currentIsPublic: _currentIsPublic,
                          currentAllowedUserIds: _currentAllowedUserIds,
                          isMounted: mounted,
                          onUpdated: (newIsPublic, newAllowedUserIds) {
                            setState(() {
                              _currentIsPublic = newIsPublic;
                              _currentAllowedUserIds = newAllowedUserIds;
                            });
                          },
                        ),
                    onDelete: () =>
                        ReasonWishListDialogs.showDeleteWishlistDialog(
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
                if (_isSelectionMode)
                  _buildBulkActionBar(context, selectedWishes),
              ],
            );
          },
        ),
      ),
      floatingActionButton: _isSelectionMode
          ? null
          : AddWishButton(
        userId: widget.userId,
        listId: widget.listId,
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
    );
  }

  Widget _buildSelectionBar(List<Wish> wishes) {
    final allSelected =
        wishes.isNotEmpty && _selectedWishIds.length == wishes.length;

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
      child: Row(
        children: [
          IconButton(
            onPressed: _exitSelectionMode,
            icon: const Icon(Icons.close, color: Color(0xFF76539F)),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              '${_selectedWishIds.length} selected',
              style: const TextStyle(
                color: Color(0xFF604580),
                fontSize: 18,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          if (wishes.isNotEmpty)
            TextButton(
              onPressed: () {
                setState(() {
                  if (allSelected) {
                    _selectedWishIds.clear();
                  } else {
                    _selectedWishIds
                      ..clear()
                      ..addAll(wishes.map((w) => w.id));
                  }
                });
              },
              child: Text(
                allSelected ? 'Clear' : 'Select all',
                style: const TextStyle(color: Color(0xFF76539F)),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildBulkActionBar(BuildContext context, List<Wish> selectedWishes) {
    final hasSelection = selectedWishes.isNotEmpty;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF5126AA).withValues(alpha: 0.08),
            blurRadius: 16,
            offset: const Offset(0, -4),
          ),
        ],
      ),
      child: Row(
        children: [
          Expanded(
            child: OutlinedButton.icon(
              onPressed: hasSelection
                  ? () => ReasonWishListBulkActions.showMoveWishesSheet(
                context: context,
                firestoreService: _firestoreService,
                userId: widget.userId,
                currentListId: widget.listId,
                selectedWishes: selectedWishes,
                onCompleted: _exitSelectionMode,
              )
                  : null,
              icon: const Icon(Icons.drive_file_move_outline),
              label: const Text('Move'),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: ElevatedButton.icon(
              onPressed: hasSelection
                  ? () => ReasonWishListBulkActions.confirmBulkDelete(
                context: context,
                firestoreService: _firestoreService,
                userId: widget.userId,
                selectedWishes: selectedWishes,
                onCompleted: _exitSelectionMode,
              )
                  : null,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.redAccent,
                foregroundColor: Colors.white,
              ),
              icon: const Icon(Icons.delete_outline),
              label: const Text('Delete'),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildWishList(BuildContext context, List<Wish> wishes) {
    return ListView.builder(
      padding: EdgeInsets.fromLTRB(10, 10, 10, _isSelectionMode ? 20 : 100),
      itemCount: wishes.length,
      itemBuilder: (context, index) {
        final wish = wishes[index];
        final isSelected = _selectedWishIds.contains(wish.id);

        return WishCard(
          wish: wish,
          isSelectionMode: _isSelectionMode,
          isSelected: isSelected,
          onSelectToggle: () => _toggleWishSelection(wish.id),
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