import 'package:cloud_firestore/cloud_firestore.dart';

class FirestoreService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  // Tüm parçaları getir
  Stream<QuerySnapshot> parcalariGetir() {
    return _db.collection('products').snapshots();
  }

  // Sipariş oluştur
  Future<void> siparisVer(Map<String, dynamic> siparisVerisi) async {
    await _db.collection('orders').add(siparisVerisi);
  }
}