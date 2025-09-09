import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class CartItemRecord extends FirestoreRecord {
  CartItemRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "quantity" field.
  int? _quantity;
  int get quantity => _quantity ?? 0;
  bool hasQuantity() => _quantity != null;

  // "productref" field.
  DocumentReference? _productref;
  DocumentReference? get productref => _productref;
  bool hasProductref() => _productref != null;

  DocumentReference get parentReference => reference.parent.parent!;

  void _initializeFields() {
    _quantity = castToType<int>(snapshotData['quantity']);
    _productref = snapshotData['productref'] as DocumentReference?;
  }

  static Query<Map<String, dynamic>> collection([DocumentReference? parent]) =>
      parent != null
          ? parent.collection('CartItem')
          : FirebaseFirestore.instance.collectionGroup('CartItem');

  static DocumentReference createDoc(DocumentReference parent, {String? id}) =>
      parent.collection('CartItem').doc(id);

  static Stream<CartItemRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => CartItemRecord.fromSnapshot(s));

  static Future<CartItemRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => CartItemRecord.fromSnapshot(s));

  static CartItemRecord fromSnapshot(DocumentSnapshot snapshot) =>
      CartItemRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static CartItemRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      CartItemRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'CartItemRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is CartItemRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createCartItemRecordData({
  int? quantity,
  DocumentReference? productref,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'quantity': quantity,
      'productref': productref,
    }.withoutNulls,
  );

  return firestoreData;
}

class CartItemRecordDocumentEquality implements Equality<CartItemRecord> {
  const CartItemRecordDocumentEquality();

  @override
  bool equals(CartItemRecord? e1, CartItemRecord? e2) {
    return e1?.quantity == e2?.quantity && e1?.productref == e2?.productref;
  }

  @override
  int hash(CartItemRecord? e) =>
      const ListEquality().hash([e?.quantity, e?.productref]);

  @override
  bool isValidKey(Object? o) => o is CartItemRecord;
}
