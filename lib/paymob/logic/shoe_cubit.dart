import 'package:buy_me_a_coffee/core/api/api_constant.dart';
import 'package:buy_me_a_coffee/paymob/data/models/paymob_auth_request.dart';
import 'package:buy_me_a_coffee/paymob/data/models/paymob_intention_request.dart';
import 'package:buy_me_a_coffee/paymob/data/models/shoe_model.dart';
import 'package:buy_me_a_coffee/paymob/data/repo/paymob_repo.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'shoe_state.dart';

class ShoeCubit extends Cubit<ShoeState> {
  ShoeCubit({required this.paymobRepo})
    : super(ShoeState(shoe: ShoeModel.initial()));

  final PaymobRepo paymobRepo;

  void selectVariant(int index) {
    emit(
      state.copyWith(shoe: state.shoe.copyWith(selectedVariantIndex: index)),
    );
  }

  void selectSize(int size) {
    if (ShoeModel.unavailableSizes.contains(size)) return;
    emit(state.copyWith(shoe: state.shoe.copyWith(selectedSize: size)));
  }

  void toggleFavorite() {
    final newFav = !state.shoe.isFavorite;
    emit(
      state.copyWith(
        shoe: state.shoe.copyWith(isFavorite: newFav),
        toastMessage: newFav
            ? '❤️  Saved to wishlist'
            : 'Removed from wishlist',
      ),
    );
  }

  void addToCart() {
    emit(
      state.copyWith(
        shoe: state.shoe.copyWith(cartCount: state.shoe.cartCount + 1),
        toastMessage: 'Added to cart!',
      ),
    );
  }

  Future<void> buyNow() async {
    emit(state.copyWith(buyState: BuyState.processing));
    await Future.delayed(const Duration(milliseconds: 1800));
    emit(
      state.copyWith(
        buyState: BuyState.done,
        shoe: state.shoe.copyWith(cartCount: state.shoe.cartCount + 1),
        toastMessage: '🎉  Paid via Paymob!',
      ),
    );
    await Future.delayed(const Duration(milliseconds: 2500));
    emit(state.copyWith(buyState: BuyState.idle));
  }

  void clearToast() {
    emit(state.copyWith(clearToast: true));
  }

  void createPaymentIntenetion([PaymobIntentionRequest? body]) async {
    emit(state.copyWith(buyState: BuyState.processing));

    // 1. Authenticate to get a dynamic transaction token first
    final authRes = await paymobRepo.paymobAuth(
      body: const PaymobAuthRequest(apiKey: ApiConstant.apiKey),
    );

    authRes.fold(
      (authFailure) {
        emit(
          state.copyWith(
            buyState: BuyState.idle,
            toastMessage: 'Auth Failure: ${authFailure.message}',
          ),
        );
      },
      (authSuccess) async {
        final dynamicToken = 'Token ${ApiConstant.scretKey}';

        // 2. Build the payment intention body with the dynamic token
        final reqBody =
            body ??
            PaymobIntentionRequest(
              amount: (state.shoe.currentVariant.price * 100).toInt(),
              currency: 'EGP',
              paymentMethods: ApiConstant.paymentMethodsIds,
              items: [
                IntentionItem(
                  name: state.shoe.currentVariant.name,
                  amount: (state.shoe.currentVariant.price * 100).toInt(),
                  description: state.shoe.currentVariant.subtitle,
                  quantity: 1,
                ),
              ],
              billingData: const IntentionBillingData(
                apartment: 'dumy',
                firstName: 'Andrea',
                lastName: 'Nicolas',
                street: 'dumy',
                building: 'dumy',
                phoneNumber: '+201010101010',
                city: 'dumy',
                country: 'dumy',
                email: 'test@test.com',
                floor: 'dumy',
                state: 'dumy',
              ),
            );

        // 3. Create the payment intention
        final res = await paymobRepo.createIntenetion(
          body: reqBody,
          token: dynamicToken,
        );

        res.fold(
          (failure) {
            emit(
              state.copyWith(
                buyState: BuyState.idle,
                toastMessage: failure.message,
              ),
            );
          },
          (response) {
            emit(
              state.copyWith(
                buyState: BuyState.done,
                response: response,
                toastMessage: '🎉 Intention created successfully!',
              ),
            );
          },
        );
      },
    );
  }
}
