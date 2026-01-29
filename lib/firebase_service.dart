import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:evently/models/event_model.dart';

class FirebaseService {
  static CollectionReference<EventModel> getevent() => FirebaseFirestore
      .instance
      .collection('event')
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

  static Future<List<EventModel>>getEvent() async {
    CollectionReference<EventModel> getEvent = getevent();
    QuerySnapshot<EventModel> query = await getEvent.orderBy('timestamp').get();
   return query.docs.map((docsnapshot) => docsnapshot.data()).toList();
  }
}
