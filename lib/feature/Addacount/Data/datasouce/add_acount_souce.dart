import 'package:monex/feature/Addacount/Data/model/account_model.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

abstract class AddAcountSouce {
  Future<void> addaccount(AccountModel model);
}

class AddAcountSouceImpl extends AddAcountSouce {
  final FirebaseFirestore store;

  AddAcountSouceImpl({required this.store});
  @override
  Future<void> addaccount(AccountModel model) async {
    try {
      final data = await store.collection('account').doc().set({
        "account_name": model.name,
        "opening_amount": model.amount,
        "description": model.description,
      });
    } on FirebaseAuthException catch (e) {
      throw e.message.toString();
    } catch (e) {
      throw e.toString();
    }
  }
}
