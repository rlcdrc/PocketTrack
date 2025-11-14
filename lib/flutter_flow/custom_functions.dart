import 'dart:convert';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:timeago/timeago.dart' as timeago;
import 'lat_lng.dart';
import 'place.dart';
import 'uploaded_file.dart';
import '/backend/backend.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '/auth/firebase_auth/auth_util.dart';

int stringToInteger(String textAmount) {
  return int.tryParse(textAmount) ?? 0;
}

int calculateTotalBalance(List<TransactionsRecord>? allTransactions) {
  // Add a null check for safety
  if (allTransactions == null || allTransactions.isEmpty) {
    return 0;
  }

  int totalIncome = 0;
  int totalExpense = 0;

  // Loop through all transactions
  for (var transaction in allTransactions) {
    // Check if is_income is true (and not null)
    if (transaction.isIncome == true) {
      totalIncome = totalIncome + (transaction.amount ?? 0);
    } else {
      // Assume anything else (false or null) is an expense
      totalExpense = totalExpense + (transaction.amount ?? 0);
    }
  }

  // Return the final balance
  return totalIncome - totalExpense;
}

int getAccountTotal(
  List<TransactionsRecord>? allTransactions,
  String? accountName,
) {
// Return 0 if the list or name is empty
  if (allTransactions == null || accountName == null) {
    return 0;
  }

  int accountTotal = 0;
  for (var transaction in allTransactions) {
    // Check if it's an income AND matches the account name
    if (transaction.isIncome == true && transaction.account == accountName) {
      accountTotal = accountTotal + (transaction.amount ?? 0);
    }
  }
  return accountTotal;
}

double sumAccountExpenses(
  List<TransactionsRecord> transactionsList,
  String accountName,
) {
// Initialize total sum
  double total = 0.0;

  // Loop through each document in the list
  for (var doc in transactionsList) {
    // Check if the account matches AND it is an expense (is_income == false)
    if (doc.account == accountName && doc.isIncome == false) {
      total = total + doc.amount;
    }
  }

  // Return the final sum
  return total;
}

double getTotalExpenses(List<TransactionsRecord> transactionList) {
  // Initialize total sum
  double total = 0.0;

  // Loop through each document in the list
  for (var doc in transactionList) {
    // Check if it is an expense (is_income == false)
    if (doc.isIncome == false) {
      total = total + doc.amount;
    }
  }

  // Return the final sum
  return total;
}

bool hasExpenses(List<TransactionsRecord> transactionList) {
  double total = 0.0;
  for (var doc in transactionList) {
    if (doc.isIncome == false) {
      total = total + doc.amount;
    }
  }
  // This line does the comparison and returns true or false
  return total > 0.0;
}

double? calculateTotal(
  double? cash,
  double? visa,
  double? mastercard,
) {
// Set any null values to 0.0
  cash = cash ?? 0.0;
  visa = visa ?? 0.0;
  mastercard = mastercard ?? 0.0;

  return cash + visa + mastercard;
}

bool? needsMonthlyReset(DateTime? lastResetDate) {
  final now = DateTime.now();

  // If it's never been set, it needs a "reset".
  if (lastResetDate == null) {
    return true;
  }

  // Check if the month OR year is different.
  if (now.month != lastResetDate.month || now.year != lastResetDate.year) {
    return true;
  }

  // It's the same month.
  return false;
}

double calculateProgress(
  double spent,
  double budget,
) {
// This prevents a "division by zero" error if budget is 0.0
  if (budget == 0 || budget == 0.0) {
    return 0.0; // Return empty
  }

  // Check if user has overspent
  if (spent >= budget) {
    return 1.0; // Return 100% full
  }

  // Calculate the progress
  return spent / budget; // e.g., 5000 / 10000 = 0.5
}
