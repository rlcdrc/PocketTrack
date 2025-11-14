import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class UsersRecord extends FirestoreRecord {
  UsersRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "email" field.
  String? _email;
  String get email => _email ?? '';
  bool hasEmail() => _email != null;

  // "photo_url" field.
  String? _photoUrl;
  String get photoUrl => _photoUrl ?? '';
  bool hasPhotoUrl() => _photoUrl != null;

  // "uid" field.
  String? _uid;
  String get uid => _uid ?? '';
  bool hasUid() => _uid != null;

  // "created_time" field.
  DateTime? _createdTime;
  DateTime? get createdTime => _createdTime;
  bool hasCreatedTime() => _createdTime != null;

  // "phone_number" field.
  String? _phoneNumber;
  String get phoneNumber => _phoneNumber ?? '';
  bool hasPhoneNumber() => _phoneNumber != null;

  // "display_name" field.
  String? _displayName;
  String get displayName => _displayName ?? '';
  bool hasDisplayName() => _displayName != null;

  // "name" field.
  String? _name;
  String get name => _name ?? '';
  bool hasName() => _name != null;

  // "cash_expense_total" field.
  double? _cashExpenseTotal;
  double get cashExpenseTotal => _cashExpenseTotal ?? 0.0;
  bool hasCashExpenseTotal() => _cashExpenseTotal != null;

  // "visa_expense_total" field.
  double? _visaExpenseTotal;
  double get visaExpenseTotal => _visaExpenseTotal ?? 0.0;
  bool hasVisaExpenseTotal() => _visaExpenseTotal != null;

  // "mastercard_expense_total" field.
  double? _mastercardExpenseTotal;
  double get mastercardExpenseTotal => _mastercardExpenseTotal ?? 0.0;
  bool hasMastercardExpenseTotal() => _mastercardExpenseTotal != null;

  // "cash_balance" field.
  double? _cashBalance;
  double get cashBalance => _cashBalance ?? 0.0;
  bool hasCashBalance() => _cashBalance != null;

  // "visa_balance" field.
  double? _visaBalance;
  double get visaBalance => _visaBalance ?? 0.0;
  bool hasVisaBalance() => _visaBalance != null;

  // "mastercard_balance" field.
  double? _mastercardBalance;
  double get mastercardBalance => _mastercardBalance ?? 0.0;
  bool hasMastercardBalance() => _mastercardBalance != null;

  // "cash_earning_total" field.
  double? _cashEarningTotal;
  double get cashEarningTotal => _cashEarningTotal ?? 0.0;
  bool hasCashEarningTotal() => _cashEarningTotal != null;

  // "visa_earning_total" field.
  double? _visaEarningTotal;
  double get visaEarningTotal => _visaEarningTotal ?? 0.0;
  bool hasVisaEarningTotal() => _visaEarningTotal != null;

  // "mastercard_earning_total" field.
  double? _mastercardEarningTotal;
  double get mastercardEarningTotal => _mastercardEarningTotal ?? 0.0;
  bool hasMastercardEarningTotal() => _mastercardEarningTotal != null;

  // "earning_last_reset" field.
  DateTime? _earningLastReset;
  DateTime? get earningLastReset => _earningLastReset;
  bool hasEarningLastReset() => _earningLastReset != null;

  // "expense_last_reset" field.
  DateTime? _expenseLastReset;
  DateTime? get expenseLastReset => _expenseLastReset;
  bool hasExpenseLastReset() => _expenseLastReset != null;

  // "food_expense_total" field.
  double? _foodExpenseTotal;
  double get foodExpenseTotal => _foodExpenseTotal ?? 0.0;
  bool hasFoodExpenseTotal() => _foodExpenseTotal != null;

  // "car_expense_total" field.
  double? _carExpenseTotal;
  double get carExpenseTotal => _carExpenseTotal ?? 0.0;
  bool hasCarExpenseTotal() => _carExpenseTotal != null;

  // "gift_expense_total" field.
  double? _giftExpenseTotal;
  double get giftExpenseTotal => _giftExpenseTotal ?? 0.0;
  bool hasGiftExpenseTotal() => _giftExpenseTotal != null;

  // "health_expense_total" field.
  double? _healthExpenseTotal;
  double get healthExpenseTotal => _healthExpenseTotal ?? 0.0;
  bool hasHealthExpenseTotal() => _healthExpenseTotal != null;

  // "clothes_expense_total" field.
  double? _clothesExpenseTotal;
  double get clothesExpenseTotal => _clothesExpenseTotal ?? 0.0;
  bool hasClothesExpenseTotal() => _clothesExpenseTotal != null;

  // "donation_expense_total" field.
  double? _donationExpenseTotal;
  double get donationExpenseTotal => _donationExpenseTotal ?? 0.0;
  bool hasDonationExpenseTotal() => _donationExpenseTotal != null;

  // "beauty_expense_total" field.
  double? _beautyExpenseTotal;
  double get beautyExpenseTotal => _beautyExpenseTotal ?? 0.0;
  bool hasBeautyExpenseTotal() => _beautyExpenseTotal != null;

  // "home_expense_total" field.
  double? _homeExpenseTotal;
  double get homeExpenseTotal => _homeExpenseTotal ?? 0.0;
  bool hasHomeExpenseTotal() => _homeExpenseTotal != null;

  // "car_budget" field.
  double? _carBudget;
  double get carBudget => _carBudget ?? 0.0;
  bool hasCarBudget() => _carBudget != null;

  // "food_budget" field.
  double? _foodBudget;
  double get foodBudget => _foodBudget ?? 0.0;
  bool hasFoodBudget() => _foodBudget != null;

  // "gift_budget" field.
  double? _giftBudget;
  double get giftBudget => _giftBudget ?? 0.0;
  bool hasGiftBudget() => _giftBudget != null;

  // "health_budget" field.
  double? _healthBudget;
  double get healthBudget => _healthBudget ?? 0.0;
  bool hasHealthBudget() => _healthBudget != null;

  // "clothes_budget" field.
  double? _clothesBudget;
  double get clothesBudget => _clothesBudget ?? 0.0;
  bool hasClothesBudget() => _clothesBudget != null;

  // "donation_budget" field.
  double? _donationBudget;
  double get donationBudget => _donationBudget ?? 0.0;
  bool hasDonationBudget() => _donationBudget != null;

  // "beauty_budget" field.
  double? _beautyBudget;
  double get beautyBudget => _beautyBudget ?? 0.0;
  bool hasBeautyBudget() => _beautyBudget != null;

  // "home_budget" field.
  double? _homeBudget;
  double get homeBudget => _homeBudget ?? 0.0;
  bool hasHomeBudget() => _homeBudget != null;

  void _initializeFields() {
    _email = snapshotData['email'] as String?;
    _photoUrl = snapshotData['photo_url'] as String?;
    _uid = snapshotData['uid'] as String?;
    _createdTime = snapshotData['created_time'] as DateTime?;
    _phoneNumber = snapshotData['phone_number'] as String?;
    _displayName = snapshotData['display_name'] as String?;
    _name = snapshotData['name'] as String?;
    _cashExpenseTotal = castToType<double>(snapshotData['cash_expense_total']);
    _visaExpenseTotal = castToType<double>(snapshotData['visa_expense_total']);
    _mastercardExpenseTotal =
        castToType<double>(snapshotData['mastercard_expense_total']);
    _cashBalance = castToType<double>(snapshotData['cash_balance']);
    _visaBalance = castToType<double>(snapshotData['visa_balance']);
    _mastercardBalance = castToType<double>(snapshotData['mastercard_balance']);
    _cashEarningTotal = castToType<double>(snapshotData['cash_earning_total']);
    _visaEarningTotal = castToType<double>(snapshotData['visa_earning_total']);
    _mastercardEarningTotal =
        castToType<double>(snapshotData['mastercard_earning_total']);
    _earningLastReset = snapshotData['earning_last_reset'] as DateTime?;
    _expenseLastReset = snapshotData['expense_last_reset'] as DateTime?;
    _foodExpenseTotal = castToType<double>(snapshotData['food_expense_total']);
    _carExpenseTotal = castToType<double>(snapshotData['car_expense_total']);
    _giftExpenseTotal = castToType<double>(snapshotData['gift_expense_total']);
    _healthExpenseTotal =
        castToType<double>(snapshotData['health_expense_total']);
    _clothesExpenseTotal =
        castToType<double>(snapshotData['clothes_expense_total']);
    _donationExpenseTotal =
        castToType<double>(snapshotData['donation_expense_total']);
    _beautyExpenseTotal =
        castToType<double>(snapshotData['beauty_expense_total']);
    _homeExpenseTotal = castToType<double>(snapshotData['home_expense_total']);
    _carBudget = castToType<double>(snapshotData['car_budget']);
    _foodBudget = castToType<double>(snapshotData['food_budget']);
    _giftBudget = castToType<double>(snapshotData['gift_budget']);
    _healthBudget = castToType<double>(snapshotData['health_budget']);
    _clothesBudget = castToType<double>(snapshotData['clothes_budget']);
    _donationBudget = castToType<double>(snapshotData['donation_budget']);
    _beautyBudget = castToType<double>(snapshotData['beauty_budget']);
    _homeBudget = castToType<double>(snapshotData['home_budget']);
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('users');

  static Stream<UsersRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => UsersRecord.fromSnapshot(s));

  static Future<UsersRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => UsersRecord.fromSnapshot(s));

  static UsersRecord fromSnapshot(DocumentSnapshot snapshot) => UsersRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static UsersRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      UsersRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'UsersRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is UsersRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createUsersRecordData({
  String? email,
  String? photoUrl,
  String? uid,
  DateTime? createdTime,
  String? phoneNumber,
  String? displayName,
  String? name,
  double? cashExpenseTotal,
  double? visaExpenseTotal,
  double? mastercardExpenseTotal,
  double? cashBalance,
  double? visaBalance,
  double? mastercardBalance,
  double? cashEarningTotal,
  double? visaEarningTotal,
  double? mastercardEarningTotal,
  DateTime? earningLastReset,
  DateTime? expenseLastReset,
  double? foodExpenseTotal,
  double? carExpenseTotal,
  double? giftExpenseTotal,
  double? healthExpenseTotal,
  double? clothesExpenseTotal,
  double? donationExpenseTotal,
  double? beautyExpenseTotal,
  double? homeExpenseTotal,
  double? carBudget,
  double? foodBudget,
  double? giftBudget,
  double? healthBudget,
  double? clothesBudget,
  double? donationBudget,
  double? beautyBudget,
  double? homeBudget,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'email': email,
      'photo_url': photoUrl,
      'uid': uid,
      'created_time': createdTime,
      'phone_number': phoneNumber,
      'display_name': displayName,
      'name': name,
      'cash_expense_total': cashExpenseTotal,
      'visa_expense_total': visaExpenseTotal,
      'mastercard_expense_total': mastercardExpenseTotal,
      'cash_balance': cashBalance,
      'visa_balance': visaBalance,
      'mastercard_balance': mastercardBalance,
      'cash_earning_total': cashEarningTotal,
      'visa_earning_total': visaEarningTotal,
      'mastercard_earning_total': mastercardEarningTotal,
      'earning_last_reset': earningLastReset,
      'expense_last_reset': expenseLastReset,
      'food_expense_total': foodExpenseTotal,
      'car_expense_total': carExpenseTotal,
      'gift_expense_total': giftExpenseTotal,
      'health_expense_total': healthExpenseTotal,
      'clothes_expense_total': clothesExpenseTotal,
      'donation_expense_total': donationExpenseTotal,
      'beauty_expense_total': beautyExpenseTotal,
      'home_expense_total': homeExpenseTotal,
      'car_budget': carBudget,
      'food_budget': foodBudget,
      'gift_budget': giftBudget,
      'health_budget': healthBudget,
      'clothes_budget': clothesBudget,
      'donation_budget': donationBudget,
      'beauty_budget': beautyBudget,
      'home_budget': homeBudget,
    }.withoutNulls,
  );

  return firestoreData;
}

class UsersRecordDocumentEquality implements Equality<UsersRecord> {
  const UsersRecordDocumentEquality();

  @override
  bool equals(UsersRecord? e1, UsersRecord? e2) {
    return e1?.email == e2?.email &&
        e1?.photoUrl == e2?.photoUrl &&
        e1?.uid == e2?.uid &&
        e1?.createdTime == e2?.createdTime &&
        e1?.phoneNumber == e2?.phoneNumber &&
        e1?.displayName == e2?.displayName &&
        e1?.name == e2?.name &&
        e1?.cashExpenseTotal == e2?.cashExpenseTotal &&
        e1?.visaExpenseTotal == e2?.visaExpenseTotal &&
        e1?.mastercardExpenseTotal == e2?.mastercardExpenseTotal &&
        e1?.cashBalance == e2?.cashBalance &&
        e1?.visaBalance == e2?.visaBalance &&
        e1?.mastercardBalance == e2?.mastercardBalance &&
        e1?.cashEarningTotal == e2?.cashEarningTotal &&
        e1?.visaEarningTotal == e2?.visaEarningTotal &&
        e1?.mastercardEarningTotal == e2?.mastercardEarningTotal &&
        e1?.earningLastReset == e2?.earningLastReset &&
        e1?.expenseLastReset == e2?.expenseLastReset &&
        e1?.foodExpenseTotal == e2?.foodExpenseTotal &&
        e1?.carExpenseTotal == e2?.carExpenseTotal &&
        e1?.giftExpenseTotal == e2?.giftExpenseTotal &&
        e1?.healthExpenseTotal == e2?.healthExpenseTotal &&
        e1?.clothesExpenseTotal == e2?.clothesExpenseTotal &&
        e1?.donationExpenseTotal == e2?.donationExpenseTotal &&
        e1?.beautyExpenseTotal == e2?.beautyExpenseTotal &&
        e1?.homeExpenseTotal == e2?.homeExpenseTotal &&
        e1?.carBudget == e2?.carBudget &&
        e1?.foodBudget == e2?.foodBudget &&
        e1?.giftBudget == e2?.giftBudget &&
        e1?.healthBudget == e2?.healthBudget &&
        e1?.clothesBudget == e2?.clothesBudget &&
        e1?.donationBudget == e2?.donationBudget &&
        e1?.beautyBudget == e2?.beautyBudget &&
        e1?.homeBudget == e2?.homeBudget;
  }

  @override
  int hash(UsersRecord? e) => const ListEquality().hash([
        e?.email,
        e?.photoUrl,
        e?.uid,
        e?.createdTime,
        e?.phoneNumber,
        e?.displayName,
        e?.name,
        e?.cashExpenseTotal,
        e?.visaExpenseTotal,
        e?.mastercardExpenseTotal,
        e?.cashBalance,
        e?.visaBalance,
        e?.mastercardBalance,
        e?.cashEarningTotal,
        e?.visaEarningTotal,
        e?.mastercardEarningTotal,
        e?.earningLastReset,
        e?.expenseLastReset,
        e?.foodExpenseTotal,
        e?.carExpenseTotal,
        e?.giftExpenseTotal,
        e?.healthExpenseTotal,
        e?.clothesExpenseTotal,
        e?.donationExpenseTotal,
        e?.beautyExpenseTotal,
        e?.homeExpenseTotal,
        e?.carBudget,
        e?.foodBudget,
        e?.giftBudget,
        e?.healthBudget,
        e?.clothesBudget,
        e?.donationBudget,
        e?.beautyBudget,
        e?.homeBudget
      ]);

  @override
  bool isValidKey(Object? o) => o is UsersRecord;
}
