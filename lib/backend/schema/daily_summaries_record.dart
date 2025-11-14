import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class DailySummariesRecord extends FirestoreRecord {
  DailySummariesRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "uid" field.
  String? _uid;
  String get uid => _uid ?? '';
  bool hasUid() => _uid != null;

  // "date" field.
  DateTime? _date;
  DateTime? get date => _date;
  bool hasDate() => _date != null;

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

  // "cash_expense_total" field.
  double? _cashExpenseTotal;
  double get cashExpenseTotal => _cashExpenseTotal ?? 0.0;
  bool hasCashExpenseTotal() => _cashExpenseTotal != null;

  // "visa_expense_total" field.
  double? _visaExpenseTotal;
  double get visaExpenseTotal => _visaExpenseTotal ?? 0.0;
  bool hasVisaExpenseTotal() => _visaExpenseTotal != null;

  void _initializeFields() {
    _uid = snapshotData['uid'] as String?;
    _date = snapshotData['date'] as DateTime?;
    _cashEarningTotal = castToType<double>(snapshotData['cash_earning_total']);
    _visaEarningTotal = castToType<double>(snapshotData['visa_earning_total']);
    _mastercardEarningTotal =
        castToType<double>(snapshotData['mastercard_earning_total']);
    _cashExpenseTotal = castToType<double>(snapshotData['cash_expense_total']);
    _visaExpenseTotal = castToType<double>(snapshotData['visa_expense_total']);
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('dailySummaries');

  static Stream<DailySummariesRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => DailySummariesRecord.fromSnapshot(s));

  static Future<DailySummariesRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => DailySummariesRecord.fromSnapshot(s));

  static DailySummariesRecord fromSnapshot(DocumentSnapshot snapshot) =>
      DailySummariesRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static DailySummariesRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      DailySummariesRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'DailySummariesRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is DailySummariesRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createDailySummariesRecordData({
  String? uid,
  DateTime? date,
  double? cashEarningTotal,
  double? visaEarningTotal,
  double? mastercardEarningTotal,
  double? cashExpenseTotal,
  double? visaExpenseTotal,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'uid': uid,
      'date': date,
      'cash_earning_total': cashEarningTotal,
      'visa_earning_total': visaEarningTotal,
      'mastercard_earning_total': mastercardEarningTotal,
      'cash_expense_total': cashExpenseTotal,
      'visa_expense_total': visaExpenseTotal,
    }.withoutNulls,
  );

  return firestoreData;
}

class DailySummariesRecordDocumentEquality
    implements Equality<DailySummariesRecord> {
  const DailySummariesRecordDocumentEquality();

  @override
  bool equals(DailySummariesRecord? e1, DailySummariesRecord? e2) {
    return e1?.uid == e2?.uid &&
        e1?.date == e2?.date &&
        e1?.cashEarningTotal == e2?.cashEarningTotal &&
        e1?.visaEarningTotal == e2?.visaEarningTotal &&
        e1?.mastercardEarningTotal == e2?.mastercardEarningTotal &&
        e1?.cashExpenseTotal == e2?.cashExpenseTotal &&
        e1?.visaExpenseTotal == e2?.visaExpenseTotal;
  }

  @override
  int hash(DailySummariesRecord? e) => const ListEquality().hash([
        e?.uid,
        e?.date,
        e?.cashEarningTotal,
        e?.visaEarningTotal,
        e?.mastercardEarningTotal,
        e?.cashExpenseTotal,
        e?.visaExpenseTotal
      ]);

  @override
  bool isValidKey(Object? o) => o is DailySummariesRecord;
}
