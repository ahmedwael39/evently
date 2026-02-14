import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:evently/models/event_model.dart';
import 'package:evently/models/user_model.dart';
import 'package:firebase_auth/firebase_auth.dart';

class FirebaseService {
  static CollectionReference<EventModel> getevent() => FirebaseFirestore
      .instance
      .collection('events')
      .withConverter<EventModel>(
        fromFirestore: (snapshot, _) => EventModel.fromJson(snapshot.data()!),
        toFirestore: (model, _) => model.toJson(),
      );
  static Future<void> createEvent(EventModel event) {
    CollectionReference<EventModel> getEvent = getevent();
    DocumentReference<EventModel> doc = getEvent.doc();
    event.id = doc.id;
    return doc.set(event);
  }

  static Future<List<EventModel>> getEvent() async {
    CollectionReference<EventModel> getEvent = getevent();
    QuerySnapshot<EventModel> query = await getEvent.orderBy('timestamp').get();
    return query.docs.map((docsnapshot) => docsnapshot.data()).toList();
  }
  static CollectionReference<UserModel> getuser() => FirebaseFirestore.instance
      .collection('users')
      .withConverter<UserModel>(
        fromFirestore: (snapshot, _) => UserModel.fromJson(snapshot.data()!),
        toFirestore: (model, _) => model.toJson(),
      );

  static Future<UserModel> register({
    required String name,
    required String email,
    required String password,
  }) async {
    UserCredential credential = await FirebaseAuth.instance
        .createUserWithEmailAndPassword(email: email, password: password);
    UserModel user = UserModel(
      id: credential.user!.uid,
      name: name,
      email: email,
      favitem: [],
    );
    CollectionReference<UserModel> getusers = getuser();
    await getusers.doc(user.id).set(user);
    return user;
  }

  static Future<UserModel> login({
    required String email,
    required String password,
  }) async {
    UserCredential credential = await FirebaseAuth.instance
        .signInWithEmailAndPassword(email: email, password: password);
    CollectionReference<UserModel> getusers = getuser();
    DocumentSnapshot<UserModel> docsnapshot = await getusers
        .doc(credential.user!.uid)
        .get();
    return docsnapshot.data()!;
  }

  static Future<void> signout() => FirebaseAuth.instance.signOut();
  static Future<void> addfavitems(String? eventid) async {
    CollectionReference<UserModel> getusers = getuser();
    DocumentReference<UserModel> collectionReference = getusers.doc(
      FirebaseAuth.instance.currentUser!.uid,
    );
    return collectionReference.update({
      'favitem': FieldValue.arrayUnion([eventid]),
    });
  }
  static Future<void> removefavitems(String? eventid) async {
    CollectionReference<UserModel> getusers = getuser();
    DocumentReference<UserModel> collectionReference = getusers.doc(
      FirebaseAuth.instance.currentUser!.uid,
    );
    return collectionReference.update({
      'favitem': FieldValue.arrayRemove([eventid]),
    });
  }
  }

