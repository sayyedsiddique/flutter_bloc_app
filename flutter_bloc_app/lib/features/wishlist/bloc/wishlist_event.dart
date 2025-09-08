part of 'wishlist_bloc.dart';

@immutable
sealed class WishlistEvent {}

class WishlistInitialEvent extends WishlistEvent {
  
}

class WishlistButtonClickNavigateEvent extends WishlistEvent {

}


class WishlistItemRemoveFromWishlistEvent extends WishlistEvent {
  final ProductDataModel productDataModel;

  WishlistItemRemoveFromWishlistEvent({required this.productDataModel});

}