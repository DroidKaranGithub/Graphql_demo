import 'package:flutter/material.dart';
import 'package:flutter_avatar_connex/constants.dart';
import 'package:flutter_avatar_connex/core/logging/app_logger.dart';
import 'package:flutter_avatar_connex/features/add_credits/add_credits_state.dart';
import 'package:flutter_avatar_connex/features/add_credits/graphql/queries/list_credits_plans_list.graphql.dart';
import 'package:flutter_avatar_connex/features/my_credits/my_credit_page_viewmodel.dart';
import 'package:flutter_avatar_connex/models/initiate_add_payment_method_response/initiate_add_payment_method_response.dart';
import 'package:flutter_avatar_connex/services/graphql_finance_service.dart';
import 'package:flutter_avatar_connex/utils/color_const.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_stripe/flutter_stripe.dart';
import 'package:go_router/go_router.dart';

class AddCreditsViewModel extends StateNotifier<AddCreditsState> {
  AddCreditsViewModel(this._graphQLFinanceService, this._ref)
      : super(const AddCreditsState());

  final GraphQlFinanceService _graphQLFinanceService;
  final Ref _ref;

  Future<void> init() async {
    state = state.copyWith(
      isCreditsLoading: true,
      isLoading: true,
      isAddNewCardLoading: state.isAddNewCardLoading,
    );
    await Future.microtask(() async {
      await fetchListOfPaymentMethods();
      await getCreditListPlans();
    });
  }

  void changeIndex(int index) {
    state = state.copyWith(selectedIndex: index);
  }

  void selectedCreditPaymentMethodId(String paymentMethodId) {
    state = state.copyWith(paymentMethodId: paymentMethodId);
  }

  void selectedCreditPlan(
    Query$ListCreditPlans$listCreditPlans selectedCreditPlan,
  ) {
    state = state.copyWith(newCreditPlan: selectedCreditPlan);
  }

  void changePage({required bool isChanged}) {
    state = state.copyWith(isPaymentMethodPage: isChanged);
  }

  void updateDrag(double dx, double maxDrag) {
    final newDrag = (state.dragPosition + dx).clamp(0.0, maxDrag);
    state = state.copyWith(dragPosition: newDrag);
  }

  void storeTapPosition(TapDownDetails details) {
    state = state.copyWith(tapPosition: details.globalPosition);
  }

  void confirmDrag(
    double maxDrag,
    VoidCallback onConfirm,
    BuildContext context,
  ) {
    if (state.dragPosition >= maxDrag * 0.9) {
      state = state.copyWith(
        dragPosition: maxDrag,
        isConfirmed: true,
      );
      onConfirm();
    } else {
      state = state.copyWith(
        dragPosition: 0,
        isConfirmed: false,
      );
    }
  }

  void changePaymentCardIndex(int index) {
    state = state.copyWith(selectedPaymentCardIndex: index);
  }

  Future<void> getCreditListPlans() async {
    try {
      final response = await _graphQLFinanceService.getCreditsListPlans();

      state = state.copyWith(
        newCreditPlansResponse: response?.listCreditPlans,
      );
    } catch (e) {
      AppLogger.error('Error fetching categories: $e');
    } finally {
      state = state.copyWith(
        isCreditsLoading: false,
      );
    }
  }

  Future<void> initiatePaymentMethod(BuildContext context) async {
    state = state.copyWith(
      isAddNewCardLoading: true,
    );
    try {
      final response =
          await _graphQLFinanceService.getInitiateAddPaymentMethod();

      final initiateAddPaymentMethodResponse =
          InitiateAddPaymentMethodResponse.fromJson(
        response['data'] as Map<String, dynamic>,
      );
      state = state.copyWith(
        initiateAddPaymentMethodResponse: initiateAddPaymentMethodResponse,
      );

      if (!context.mounted) return;
      await initPaymentSheet(context);
    } catch (e) {
      AppLogger.error('Error fetching initiatePaymentMethod: $e');
    } finally {
      state = state.copyWith(
        isAddNewCardLoading: false,
      );
    }
  }

  Future<void> initPaymentSheet(BuildContext context) async {
    try {
      final clientSecret = state.initiateAddPaymentMethodResponse
          ?.initiateAddPaymentMethod?.clientSecret;
      final customerId = state.initiateAddPaymentMethodResponse
          ?.initiateAddPaymentMethod?.customer?.stripeCustomerId;
      debugPrint('Client Secret: $clientSecret');
      if (clientSecret == null) {
        throw Exception('Client secret is null');
      }
      await Stripe.instance.initPaymentSheet(
        paymentSheetParameters: SetupPaymentSheetParameters(
          setupIntentClientSecret: clientSecret,
          merchantDisplayName: 'IVatar Connex',
          customerId: customerId,
          billingDetails: const BillingDetails(
            address: Address(
              city: null,
              country: 'US',
              line1: null,
              line2: null,
              postalCode: null,
              state: null,
            ),
          ),
          billingDetailsCollectionConfiguration:
              const BillingDetailsCollectionConfiguration(
            name: CollectionMode.always,
            email: CollectionMode.automatic,
            phone: CollectionMode.automatic,
            address:
                AddressCollectionMode.full, // line1, line2, city, state, etc.
            attachDefaultsToPaymentMethod: true,
          ),
          style: ThemeMode.dark,
        ),
      );
      if (!context.mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          behavior: SnackBarBehavior.floating,
          content: Text('Initiate successful!'),
        ),
      );
      if (!context.mounted) return;
      await presentPaymentSheet(context);
    } catch (e) {
      debugPrint('Error initializing payment sheet: $e');
    }
  }

  Future<void> presentPaymentSheet(BuildContext context) async {
    try {
      await Stripe.instance.presentPaymentSheet();
      if (!context.mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          behavior: SnackBarBehavior.floating,
          content: Text('Payment method added successful!'),
        ),
      );
      await fetchListOfPaymentMethods();
    } catch (e) {
      debugPrint('Error presenting payment sheet: $e');
    }
  }

  Future<void> fetchListOfPaymentMethods() async {
    state = state.copyWith(
      isLoading: true,
      isAddNewCardLoading: state.isAddNewCardLoading,
    );
    try {
      final response = await _graphQLFinanceService.getListPaymentMethods();
      debugPrint('List Payment Methods Response : $response');
      if (response?.listPaymentMethods == null ||
          response!.listPaymentMethods.isEmpty) {
        AppLogger.error('No payment methods found.');
      } else {
        state = state.copyWith(
          newListPaymentMethodsResponse: response.listPaymentMethods,
          paymentMethodId: response.listPaymentMethods
              .firstWhere(
                (method) => method.isDefault,
                orElse: () => response.listPaymentMethods.first,
              )
              .stripePaymentMethodId,
        );
      }
      debugPrint(
        '''
List Payment Methods Response listPaymentMethodsResponse: ${state.paymentMethodId}''',
      );
    } catch (e) {
      AppLogger.error('Error fetching initiatePaymentMethod: $e');
    } finally {
      state = state.copyWith(
        isLoading: false,
        isAddNewCardLoading: state.isAddNewCardLoading,
      );
    }
  }

  Future<void> setDefaultPaymentMethodCall(
    BuildContext context,
    int paymentMethodId,
  ) async {
    state = state.copyWith(
      isAddNewCardLoading: true,
    );

    try {
      final response =
          await _graphQLFinanceService.setDefaultPaymentMethodApiCall(
        paymentMethodId,
      );
      debugPrint('setDefaultPaymentMethod Response: $response');
      // Manually update the payment methods list instead of refetching
      // final updatedPaymentMethods = state
      //     .newListPaymentMethodsResponse!
      //     .map((method) {
      //   if (method.id == paymentMethodId.toString()) {
      //     return method.copyWith(isDefault: true);
      //   } else {
      //     return method.copyWith(isDefault: false);
      //   }
      // }).toList();
      // state = state.copyWith(
      //   newListPaymentMethodsResponse: state.newListPaymentMethodsResponse?.copyWith(
      //     data: state.newListPaymentMethodsResponse!.copyWith(
      //       listPaymentMethods: updatedPaymentMethods!,
      //     ),
      //   ),
      //   isAddNewCardLoading: state.isAddNewCardLoading,
      // );
      if (!context.mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          dismissDirection: DismissDirection.down,
          backgroundColor: ColorConst.appBarBgColor,
          behavior: SnackBarBehavior.floating,
          content: Text(
            response.message ?? '',
          ),
        ),
      );
    } catch (e) {
      AppLogger.error('Error fetching setDefaultPaymentMethod: $e');
    } finally {
      state = state.copyWith(
        isAddNewCardLoading: false,
      );
    }
  }

  Future<void> creditPurchase(BuildContext context) async {
    state = state.copyWith(
      isAddNewCardLoading: true,
    );
    try {
      final response = await _graphQLFinanceService.creditPurchaseApiCall(
        state.newCreditPlan!.id,
        state.paymentMethodId!,
      );
      debugPrint('creditPurchase Response: $response');
      await _ref
          .read(myCreditPageViewmodelProvider.notifier)
          .getCreditLogHistory();
      state = state.copyWith(
        isAddNewCardLoading: false,
        selectedPaymentCardIndex: -1,
        selectedIndex: -1,
        dragPosition: 0,
      );
      if (response['data']['creditPurchase']['status'] == 'succeeded') {
        if (context.mounted) {
          await context.push(RoutePath.paymentSuccess);
        }
      }
    } catch (e) {
      AppLogger.error('Error fetching initiatePaymentMethod: $e');
    } finally {
      state = state.copyWith(
        isAddNewCardLoading: false,
      );
    }
  }
}

final addCreditsViewModelProvider =
    StateNotifierProvider.autoDispose<AddCreditsViewModel, AddCreditsState>(
        (ref) {
  final graphQLFinanceService = ref.read(graphqlFinanceServiceProvider);
  return AddCreditsViewModel(graphQLFinanceService, ref)..init();
});
