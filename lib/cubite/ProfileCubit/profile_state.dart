part of 'profile_cubit.dart';

@immutable
sealed class profileState {}

final class profileInitial extends profileState {}

class ChangeButtonNavigator extends profileState {}

class UserDataLoading extends profileState{}
class UserDataSuccessful extends profileState{}
class UserDataError extends profileState{
  String error;
  UserDataError({required this.error});
}

class BannerLoading extends profileState{}
class BannerSuccessful extends profileState{}
class BannerError extends profileState{}

class CategoryLoading extends profileState{}
class CategorySuccessful extends profileState{}
class CategoryError extends profileState{}

class ProductLoading extends profileState{}
class ProductSuccessful extends profileState{}
class ProductError extends profileState{}

class SearchProductSuccessful extends profileState{}

class GetFavouriteSuccessful extends profileState{}
class GetFavouriteError extends profileState{}
class GetFavouriteLoading extends profileState{}

class AddAndRemoveSuccessful extends profileState{}
class AddAndRemoveError extends profileState{}

class CartSuccessful extends profileState{}
class CartError extends profileState{}
class CartLoading extends profileState{}

class AddAndRemoveCartSuccessful extends profileState{}
class AddAndRemoveCartError extends profileState{}



class ChangPasswordLoading extends profileState{}
class ChangPasswordSuccessful extends profileState{}
class ChangPasswordError extends profileState{
  String error;
  ChangPasswordError(this.error);

}


class ChangDataLoading extends profileState{}
class ChangDataSuccessful extends profileState{}
class ChangDataError extends profileState{
  String error;
  ChangDataError(this.error);

}

