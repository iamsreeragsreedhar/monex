import 'package:monex/feature/Homepage/Data/model/account_details_model.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

abstract class HomeSource {
  Future<List<AccountDetailsModel>> getAcountdDetail();
}

class HomeSourceImpl extends HomeSource {
  final FirebaseFirestore _store;

  HomeSourceImpl({required FirebaseFirestore store}) : _store = store;
  @override
  Future<List<AccountDetailsModel>> getAcountdDetail() async {
    try {
      final dataresult = await _store.collection('account').get();
      return dataresult.docs
          .map((doc) => AccountDetailsModel.fromFirebase(doc))
          .toList();
    } on FirebaseAuthException catch (e) {
      throw e.message.toString();
    } catch (e) {
      throw e.toString();
    }
  }
}
