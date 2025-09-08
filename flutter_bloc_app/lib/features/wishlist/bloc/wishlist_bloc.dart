import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:flutter_bloc_app/data/wishlist_items.dart';
import 'package:flutter_bloc_app/features/home/models/home_product_data_model.dart';
import 'package:meta/meta.dart';

part 'wishlist_event.dart';
part 'wishlist_state.dart';

class WishlistBloc extends Bloc<WishlistEvent, WishlistState> {
  WishlistBloc() : super(WishlistInitial()) {
    on<WishlistInitialEvent>(wishlistInitialEvent);
    on<WishlistItemRemoveFromWishlistEvent>(wishlistItemRemoveFromWishlistEvent);
  }

  FutureOr<void> wishlistInitialEvent(WishlistInitialEvent event, Emitter<WishlistState> emit) {
    print(wishlistItem);
    emit(WishlistSuccessState(wishlistItems: wishlistItem));
  }

  FutureOr<void> wishlistItemRemoveFromWishlistEvent(WishlistItemRemoveFromWishlistEvent event, Emitter<WishlistState> emit) {
    wishlistItem.remove(event.productDataModel);
    emit(WishlistSuccessState(wishlistItems: wishlistItem));
    emit(WishlistRemovedButtonActionState());
  }
}
