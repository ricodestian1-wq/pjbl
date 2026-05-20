// VERSI SUPER SIMPLE - TANPA SHARED PREFERENCES
// Data tersimpan selama app berjalan (hilang jika app ditutup)

class FavoriteDestination {
  final String id;
  final String name;
  final String image;
  final String location;
  final String rating;
  final DateTime addedDate;

  FavoriteDestination({
    required this.id,
    required this.name,
    required this.image,
    required this.location,
    required this.rating,
    required this.addedDate,
  });
}

class FavoriteManager {
  // List global untuk menyimpan favorit
  static final List<FavoriteDestination> _favorites = [];

  // Ambil semua favorit
  static List<FavoriteDestination> getFavorites() {
    return _favorites;
  }

  // Tambah ke favorit
  static bool addFavorite(FavoriteDestination destination) {
    // Cek apakah sudah ada
    if (_favorites.any((fav) => fav.id == destination.id)) {
      return false; // Sudah ada
    }

    _favorites.add(destination);
    return true;
  }

  // Hapus dari favorit
  static bool removeFavorite(String destinationId) {
    final beforeLength = _favorites.length;
    _favorites.removeWhere((fav) => fav.id == destinationId);
    return _favorites.length <
        beforeLength; // Return true jika berhasil dihapus
  }

  // Cek apakah favorit
  static bool isFavorite(String destinationId) {
    return _favorites.any((fav) => fav.id == destinationId);
  }

  // Jumlah favorit
  static int getFavoritesCount() {
    return _favorites.length;
  }
}
