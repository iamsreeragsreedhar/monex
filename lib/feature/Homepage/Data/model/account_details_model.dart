import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:monex/feature/Homepage/Domain/entity/account_details_entity.dart';

class AccountDetailsModel extends AccountDetailsEntity {
  AccountDetailsModel({
    required super.name,
    required super.amount,
    required super.descrption,
  });

  factory AccountDetailsModel.fromFirebase(
    DocumentSnapshot<Map<String, dynamic>> doc,
  ) {
    final data = doc.data() ?? {};
    return AccountDetailsModel(
      name: doc['account_name'],
      amount: doc['opening_amount'],
      descrption: doc['description'],
    );
  }
}
