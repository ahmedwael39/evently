import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:evently/models/event_model.dart';
import 'package:evently/models/user_model.dart';
import 'package:evently/ui_utils.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';

class FirebaseService {
  // ----------------- COLLECTIONS -----------------
  static CollectionReference<EventModel> getEventsCollection() =>
      FirebaseFirestore.instance
          .collection('events')
          .withConverter<EventModel>(
            fromFirestore: (doc, _) => EventModel.fromJson(doc.data()!),
            toFirestore: (event, _) => event.toJson(),
          );

  static CollectionReference<UserModel> getUsersCollection() =>
      FirebaseFirestore.instance
          .collection('users')
          .withConverter<UserModel>(
            fromFirestore: (doc, _) => UserModel.fromJson(doc.data()!),
            toFirestore: (user, _) => user.toJson(),
          );

  // ----------------- CURRENT USER SAFE -----------------
  static User? getCurrentUser() => FirebaseAuth.instance.currentUser;

  // ----------------- CREATE EVENT -----------------
  static Future<void> createEvent(EventModel event) async {
    final user = getCurrentUser();
    if (user == null) return;

    final eventsCollection = getEventsCollection();
    final doc = eventsCollection.doc();
    event.id = doc.id;
    event.userId = user.uid;
    await doc.set(event);
  }

  // ----------------- GET EVENTS SAFE -----------------
  static Future<List<EventModel>> getEvents() async {
    final user = getCurrentUser();
    if (user == null) return [];

    final snapshot = await getEventsCollection()
        .where('userId', isEqualTo: user.uid)
        .get();

    final events = snapshot.docs.map((doc) => doc.data()).toList();
    events.sort((a, b) => a.dateTime.compareTo(b.dateTime));
    return events;
  }

  // ----------------- REGISTER -----------------
  static Future<UserModel> register({
    required String name,
    required String email,
    required String password,
  }) async {
    final credential = await FirebaseAuth.instance
        .createUserWithEmailAndPassword(email: email, password: password);

    final user = UserModel(
      id: credential.user!.uid,
      name: name,
      email: email,
      favouriteEventsIds: [],
    );

    await getUsersCollection().doc(user.id).set(user);
    return user;
  }

  // ----------------- LOGIN -----------------
  static Future<UserModel?> login({
    required String email,
    required String password,
  }) async {
    final credential = await FirebaseAuth.instance.signInWithEmailAndPassword(
      email: email,
      password: password,
    );

    final docSnapshot = await getUsersCollection()
        .doc(credential.user!.uid)
        .get();

    if (!docSnapshot.exists || docSnapshot.data() == null) return null;
    return docSnapshot.data();
  }

  // ----------------- LOGOUT -----------------
  static Future<void> logout() async {
    await GoogleSignIn().signOut();
    await FirebaseAuth.instance.signOut();
  }

  // ----------------- ADD/REMOVE FAVORITES SAFE -----------------
  static Future<void> addEventToFavorites(String eventId) async {
    final user = getCurrentUser();
    if (user == null) return;

    final userDoc = getUsersCollection().doc(user.uid);
    final snapshot = await userDoc.get();
    UserModel? currentUser = snapshot.data();

    if (currentUser == null) return;

    // عمل نسخة جديدة مع إضافة الـ eventId
    final updatedUser = UserModel(
      id: currentUser.id,
      name: currentUser.name,
      email: currentUser.email,
      favouriteEventsIds: [...currentUser.favouriteEventsIds, eventId],
    );

    await userDoc.set(updatedUser);
  }

  static Future<void> removeEventFromFavorites(String eventId) async {
    final user = getCurrentUser();
    if (user == null) return;

    final userDoc = getUsersCollection().doc(user.uid);
    final snapshot = await userDoc.get();
    UserModel? currentUser = snapshot.data();

    if (currentUser == null) return;

    final updatedUser = UserModel(
      id: currentUser.id,
      name: currentUser.name,
      email: currentUser.email,
      favouriteEventsIds: currentUser.favouriteEventsIds
          .where((id) => id != eventId)
          .toList(),
    );

    await userDoc.set(updatedUser);
  }

  // ----------------- GOOGLE SIGN-IN SAFE -----------------
  static Future<UserModel?> signInWithGoogle() async {
    try {
      final googleSignIn = GoogleSignIn();
      await googleSignIn.signOut(); // مهم: عشان تختار حساب جديد

      final googleUser = await googleSignIn.signIn();
      if (googleUser == null) return null;

      final googleAuth = await googleUser.authentication;

      final credential = GoogleAuthProvider.credential(
        accessToken: googleAuth.accessToken,
        idToken: googleAuth.idToken,
      );

      final userCredential = await FirebaseAuth.instance.signInWithCredential(
        credential,
      );
      final uid = userCredential.user!.uid;

      final usersCollection = getUsersCollection();
      final docSnapshot = await usersCollection.doc(uid).get();

      // لو أول مرة يدخل
      if (!docSnapshot.exists || docSnapshot.data() == null) {
        final newUser = UserModel(
          id: uid,
          name: userCredential.user?.displayName ?? "",
          email: userCredential.user?.email ?? "",
          favouriteEventsIds: [],
        );
        await usersCollection.doc(uid).set(newUser);
        return newUser;
      }

      // لو موجود بالفعل
      return docSnapshot.data();
    } catch (e) {
      UIUtils.showErrorMessage(e.toString());
      return null;
    }
  }

  static Future<void> deleteEvent(String eventId) async {
    await getEventsCollection().doc(eventId).delete();
  }

  static Future<void> deleteAccount() async {
  try {
    final user = FirebaseAuth.instance.currentUser!;
    final uid = user.uid;

    // مسح الـ events
    final events = await getEventsCollection()
        .where('userId', isEqualTo: uid)
        .get();
    for (var doc in events.docs) {
      await doc.reference.delete();
    }

    // مسح اليوزر من Firestore
    await getUsersCollection().doc(uid).delete();

    // مسح الحساب
    await user.delete();

  } catch (e) {
    UIUtils.showErrorMessage(e.toString());
  }
}
}
