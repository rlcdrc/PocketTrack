import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class TransactionsRecord extends FirestoreRecord {
  TransactionsRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "category" field.
  String? _category;
  String get category => _category ?? '';
  bool hasCategory() => _category != null;

  // "account" field.
  String? _account;
  String get account => _account ?? '';
  bool hasAccount() => _account != null;

  // "is_income" field.
  bool? _isIncome;
  bool get isIncome => _isIncome ?? false;
  bool hasIsIncome() => _isIncome != null;

  // "timestamp" field.
  DateTime? _timestamp;
  DateTime? get timestamp => _timestamp;
  bool hasTimestamp() => _timestamp != null;

  // "amount" field.
  int? _amount;
  int get amount => _amount ?? 0;
  bool hasAmount() => _amount != null;

  // "month_id" field.
  String? _monthId;
  String get monthId => _monthId ?? '';
  bool hasMonthId() => _monthId != null;

  // "uid" field.
  String? _uid;
  String get uid => _uid ?? '';
  bool hasUid() => _uid != null;

  // "transaction_type" field.
  String? _transactionType;
  String get transactionType => _transactionType ?? '';
  bool hasTransactionType() => _transactionType != null;

  // "label" field.
  String? _label;
  String get label => _label ?? '';
  bool hasLabel() => _label != null;

  // "notes" field.
  String? _notes;
  String get notes => _notes ?? '';
  bool hasNotes() => _notes != null;

  void _initializeFields() {
    _category = snapshotData['category'] as String?;
    _account = snapshotData['account'] as String?;
    _isIncome = snapshotData['is_income'] as bool?;
    _timestamp = snapshotData['timestamp'] as DateTime?;
    _amount = castToType<int>(snapshotData['amount']);
    _monthId = snapshotData['month_id'] as String?;
    _uid = snapshotData['uid'] as String?;
    _transactionType = snapshotData['transaction_type'] as String?;
    _label = snapshotData['label'] as String?;
    _notes = snapshotData['notes'] as String?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('transactions');

  static Stream<TransactionsRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => TransactionsRecord.fromSnapshot(s));

  static Future<TransactionsRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => TransactionsRecord.fromSnapshot(s));

  static TransactionsRecord fromSnapshot(DocumentSnapshot snapshot) =>
      TransactionsRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static TransactionsRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      TransactionsRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'TransactionsRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is TransactionsRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createTransactionsRecordData({
  String? category,
  String? account,
  bool? isIncome,
  DateTime? timestamp,
  int? amount,
  String? monthId,
  String? uid,
  String? transactionType,
  String? label,
  String? notes,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'category': category,
      'account': account,
      'is_income': isIncome,
      'timestamp': timestamp,
      'amount': amount,
      'month_id': monthId,
      'uid': uid,
      'transaction_type': transactionType,
      'label': label,
      'notes': notes,
    }.withoutNulls,
  );

  return firestoreData;
}

class TransactionsRecordDocumentEquality
    implements Equality<TransactionsRecord> {
  const TransactionsRecordDocumentEquality();

  @override
  bool equals(TransactionsRecord? e1, TransactionsRecord? e2) {
    return e1?.category == e2?.category &&
        e1?.account == e2?.account &&
        e1?.isIncome == e2?.isIncome &&
        e1?.timestamp == e2?.timestamp &&
        e1?.amount == e2?.amount &&
        e1?.monthId == e2?.monthId &&
        e1?.uid == e2?.uid &&
        e1?.transactionType == e2?.transactionType &&
        e1?.label == e2?.label &&
        e1?.notes == e2?.notes;
  }

  @override
  int hash(TransactionsRecord? e) => const ListEquality().hash([
        e?.category,
        e?.account,
        e?.isIncome,
        e?.timestamp,
        e?.amount,
        e?.monthId,
        e?.uid,
        e?.transactionType,
        e?.label,
        e?.notes
      ]);

  @override
  bool isValidKey(Object? o) => o is TransactionsRecord;
}
