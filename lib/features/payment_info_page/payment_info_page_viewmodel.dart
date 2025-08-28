// import 'package:flutter/material.dart';
// import 'package:flutter_avatar_connex/constants.dart';
// import 'package:flutter_avatar_connex/core/logging/app_logger.dart';
// import 'package:flutter_avatar_connex/features/payment_info_page/payment_info_page_state.dart';
// import 'package:flutter_avatar_connex/models/initiate_add_payment_method_response/initiate_add_payment_method_response.dart';
// import 'package:flutter_avatar_connex/services/graphql_service.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:go_router/go_router.dart';

// class PaymentInfoPageViewmodel extends StateNotifier<PaymentInfoPageState> {
//   PaymentInfoPageViewmodel(this._graphQLService)
//       : super(const PaymentInfoPageState());

//   final GraphQLService _graphQLService;

//   Future<void> initiatePaymentMethod(BuildContext context) async {
//     state = state.copyWith(
//       isLoading: true,
//     );
//     try {
//       final response = await _graphQLService.getInitiateAddPaymentMethod();
//       final initiateAddPaymentMethodResponse =
//           InitiateAddPaymentMethod.fromJson(response);
//       if (!context.mounted) return;
//       await context.push(RoutePath.addCardPage);
//     } catch (e) {
//       AppLogger.error('Error fetching initiatePaymentMethod: $e');
//     } finally {
//       state = state.copyWith(
//         isLoading: false,
//       );
//     }
//   }
// }

// final paymentInfoViewModelProvider =
//     StateNotifierProvider<PaymentInfoPageViewmodel, PaymentInfoPageState>(
//         (ref) {
//   final graphQLService = ref.watch(graphqlServiceProvider);
//   return PaymentInfoPageViewmodel(graphQLService);
// });
