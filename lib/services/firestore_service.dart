import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/task_model.dart';

class FirestoreService {
  final CollectionReference tasks =
      FirebaseFirestore.instance.collection('tasks');

  Future<void> addTask(TaskModel task) async {
    await tasks.add(task.toMap());
  }

  Stream<List<TaskModel>> getTasks() {
    return tasks.snapshots().map((snapshot) {
      return snapshot.docs.map((doc) {
        return TaskModel.fromMap(
          doc.data() as Map<String, dynamic>,
          doc.id,
        );
      }).toList();
    });
  }

  Future<void> updateTask(TaskModel task) async {
    await tasks.doc(task.id).update(task.toMap());
  }

  Future<void> deleteTask(String id) async {
    await tasks.doc(id).delete();
  }
}