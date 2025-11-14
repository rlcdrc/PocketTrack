// Automatic FlutterFlow imports
import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'index.dart'; // Imports other custom actions
import '/flutter_flow/custom_functions.dart'; // Imports custom functions
import 'package:flutter/material.dart';
// Begin custom action code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

Future updateDailySummary(
  BuildContext context,
  double amount,
  bool isExpense,
  String account,
  String uid,
) async {
  // Add your function code here!
// We no longer use currentUser. We use the 'uid' you passed in.
  if (uid == null || uid.isEmpty) {
    print("User ID is missing!");
    return;
  }

  // 1. DETERMINE THE FIELD NAME TO UPDATE
  String accountLower = account.toLowerCase();
  String type = isExpense ? 'expense' : 'earning';
  String fieldToUpdate = '${accountLower}_${type}_total';

  // 2. GET TODAY'S DATE AT MIDNIGHT
  final now = DateTime.now();
  final today = DateTime(now.year, now.month, now.day);

  // 3. FIND THE DOCUMENT
  final db = FirebaseFirestore.instance;
  final query = db
      .collection('dailySummaries')
      .where('uid', isEqualTo: uid) // <-- USES THE 'uid' ARGUMENT
      .where('date', isEqualTo: today)
      .limit(1);

  final snapshot = await query.get();

  if (snapshot.docs.isNotEmpty) {
    // 4. IF DOCUMENT EXISTS: UPDATE IT
    final docRef = snapshot.docs.first.reference;
    await docRef.update({
      fieldToUpdate: FieldValue.increment(amount),
    });
  } else {
    // 5. IF DOCUMENT DOES NOT EXIST: CREATE IT
    final newDocRef = db.collection('dailySummaries').doc();

    Map<String, dynamic> data = {
      'uid': uid, // <-- USES THE 'uid' ARGUMENT
      'date': today,
      'cash_earning_total': 0.0,
      'visa_earning_total': 0.0,
      'mastercard_earning_total': 0.0,
      'cash_expense_total': 0.0,
      'visa_expense_total': 0.0,
      'mastercard_expense_total': 0.0,
    };

    data[fieldToUpdate] = amount;
    await newDocRef.set(data);
  }
}
