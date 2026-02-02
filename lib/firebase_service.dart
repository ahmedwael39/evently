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
  static CollectionReference<UserModel> getuser() => FirebaseFirestore.instance
      .collection('users')
      .withConverter<UserModel>(
        fromFirestore: (snapshot, _) => UserModel.fromJson(snapshot.data()!),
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

  static Future<UserModel> register({
    required String name,
    required String email,
    required String password,
  }) async {
    UserCredential credential = await FirebaseAuth.instance
        .createUserWithEmailAndPassword(email: email, password: password);
    UserModel user = UserModel(
      id: credential.user!.uid,
      email: email,
      name: name,
    );
    CollectionReference<UserModel> getUser = getuser();
    await getUser.doc(user.id).set(user);
    return user;
  }

  static Future<UserModel> login({
   
    required String email,
    required String password,
  }) async {
    UserCredential credential = await FirebaseAuth.instance
        .signInWithEmailAndPassword(email: email, password: password);

    CollectionReference<UserModel> getUser = getuser();
    DocumentSnapshot<UserModel> snapdoc = await getUser
        .doc(credential.user!.uid)
        .get();
    return snapdoc.data()!;
  }

  static Future<void> signout() => FirebaseAuth.instance.signOut();
}
