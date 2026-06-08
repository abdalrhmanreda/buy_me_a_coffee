import 'package:buy_me_a_coffee/paymob/data/models/paymob_intention_response.dart';
import 'package:buy_me_a_coffee/paymob/data/models/shoe_model.dart';

enum BuyState { idle, processing, done }

class ShoeState {
  final ShoeModel shoe;
  final BuyState buyState;
  final String? toastMessage;
  final PaymobIntentionResponse? response;

  const ShoeState({
    required this.shoe,
    this.buyState = BuyState.idle,
    this.toastMessage,
    this.response,
  });

  ShoeState copyWith({
    ShoeModel? shoe,
    BuyState? buyState,
    String? toastMessage,
    PaymobIntentionResponse? response,
    bool clearToast = false,
  }) {
    return ShoeState(
      shoe: shoe ?? this.shoe,
      buyState: buyState ?? this.buyState,
      toastMessage: clearToast ? null : (toastMessage ?? this.toastMessage),
      response: response ?? this.response,
    );
  }
}
