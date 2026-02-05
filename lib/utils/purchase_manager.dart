import 'package:flutter/material.dart';
import 'package:in_app_purchase/in_app_purchase.dart';
import '../main.dart'; // import PrefsHelper

class PurchaseManager {
  static final PurchaseManager instance = PurchaseManager._internal();
  PurchaseManager._internal();

  final ValueNotifier<bool> isPremiumNotifier = ValueNotifier(false);
  final InAppPurchase _iap = InAppPurchase.instance;
  static const String _productId = 'sake_exam_l3_premium_unlock';

  Future<void> initialize() async {
    // 1. Initial local status
    isPremiumNotifier.value = await PrefsHelper.isPremium();

    // 2. Listen to purchase updates
    _iap.purchaseStream.listen((List<PurchaseDetails> purchaseDetailsList) {
      _handlePurchaseUpdates(purchaseDetailsList);
    }, onDone: () {
      debugPrint('IAP: stream done');
    }, onError: (error) {
           debugPrint('IAP: error $error');
    });

    // 3. (Optional) Could trigger a refresh here but better wait for stream
  }

  Future<void> _handlePurchaseUpdates(List<PurchaseDetails> purchaseDetailsList) async {
    for (var purchaseDetails in purchaseDetailsList) {
      if (purchaseDetails.status == PurchaseStatus.purchased || 
          purchaseDetails.status == PurchaseStatus.restored) {
        
        // Verify purchase if needed, but for simple app we trust the status
        await PrefsHelper.setPremium(true);
        isPremiumNotifier.value = true;
        
        if (purchaseDetails.pendingCompletePurchase) {
          await _iap.completePurchase(purchaseDetails);
        }
      } else if (purchaseDetails.status == PurchaseStatus.error) {
          debugPrint('IAP: error ${purchaseDetails.error}');
      }
    }
  }

  void dispose() {
    // Nothing to dispose
  }

  Future<void> buyPremium(dynamic product) async {
    final PurchaseParam purchaseParam = PurchaseParam(
      productDetails: product is ProductDetails ? product : (await _getProductDetails()),
    );
    
    try {
      await _iap.buyNonConsumable(purchaseParam: purchaseParam);
    } catch (e) {
      debugPrint('IAP: buy error $e');
    }
  }

  Future<ProductDetails> _getProductDetails() async {
     final response = await _iap.queryProductDetails({_productId});
     if (response.notFoundIDs.contains(_productId)) {
        throw Exception('Product ID not found: $_productId');
     }
     return response.productDetails.first;
  }
  
  Future<void> restorePurchases() async {
    try {
      await _iap.restorePurchases();
    } catch (e) {
       debugPrint('IAP: restore error $e');
    }
  }
}
