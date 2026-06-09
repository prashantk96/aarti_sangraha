abstract class FavoriteEvent {}

class LoadFavorites extends FavoriteEvent {
  final String userId;

  LoadFavorites(this.userId);
}

class AddFavorite extends FavoriteEvent {
  final String userId;
  final String aartiId;

  AddFavorite({required this.userId, required this.aartiId});
}

class RemoveFavorite extends FavoriteEvent {
  final String aartiId;

  RemoveFavorite(this.aartiId);
}
