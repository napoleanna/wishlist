import 'package:material_ui/material_ui.dart';
import 'package:wishlist/firebase_data/firestore_service.dart';
import 'package:wishlist/models/wish_list.dart';
import 'package:wishlist/screens/wishlist_creation_screen/widgets/wishlist_form_body.dart';

class WishlistCreationScreen extends StatefulWidget {
  final String userId;

  const WishlistCreationScreen({super.key, required this.userId});

  @override
  State<WishlistCreationScreen> createState() => _WishlistCreationScreenState();
}

class _WishlistCreationScreenState extends State<WishlistCreationScreen> {
  final _firestoreService = FirestoreService();
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _titleController = TextEditingController();

  String? _selectedImage = 'assets/images/present.png';
  bool _enableReservations = false;
  bool _isPublic = true;
  List<String> _allowedUserIds = [];
  bool _isSaving = false;

  Future<void> _saveWishlist() async {
    if (!_formKey.currentState!.validate()) return;

    final title = _titleController.text.trim();
    if (title.isEmpty) return;

    setState(() => _isSaving = true);

    final newWishlist = Wishlist(
      id: '',
      userId: widget.userId,
      title: title,
      image: _selectedImage,
      enableReservations: _enableReservations,
      isPublic: _isPublic,
      allowedUserIds: _isPublic ? const [] : _allowedUserIds,
    );

    try {
      final createdId = await _firestoreService.addWishlist(newWishlist);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Wishlist created successfully!')),
        );
        Navigator.of(context).pop(createdId);
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Failed to save list: $e')),
        );
      }
    } finally {
      if (mounted) setState(() => _isSaving = false);
    }
  }


  @override
  void dispose() {
    _titleController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    return Scaffold(
      backgroundColor: isDarkMode ? const Color(0xFF130B2B) : const Color(0xFFE0DFFF),

      appBar: AppBar(title: const Text('',
          style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: WishlistFormBody(
          formKey: _formKey,
          titleController: _titleController,
          selectedImage: _selectedImage,
          enableReservations: _enableReservations,
          isPublic: _isPublic,
          allowedUserIds: _allowedUserIds,
          isSaving: _isSaving,
          onReservationsChanged: (val) =>
              setState(() => _enableReservations = val),
          onVisibilityChanged: (val) {
            setState(() {
              _isPublic = val;
              if (val) {
                _allowedUserIds = [];
              }
            });
          },
          onAllowedUsersChanged: (ids) =>
              setState(() => _allowedUserIds = ids),
          onImageSelected: (image) {
            setState(() {
              _selectedImage = image;
            });
          },
          onSave: _saveWishlist,
        ),
      ),
    );
  }
}

















