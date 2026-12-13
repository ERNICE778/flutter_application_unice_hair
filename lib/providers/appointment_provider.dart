import 'package:flutter/foundation.dart';
import '../models/appointment.dart';

class AppointmentProvider extends ChangeNotifier {
  final List<Appointment> _appointments = [];

  // READ : liste non modifiable de l'extérieur, triée par date
  List<Appointment> get appointments {
    final sorted = [..._appointments];
    sorted.sort((a, b) => a.dateTime.compareTo(b.dateTime));
    return List.unmodifiable(sorted);
  }

  // CREATE
  void add(Appointment appointment) {
    _appointments.add(appointment);
    notifyListeners();
  }

  // UPDATE
  void update(Appointment updated) {
    final index = _appointments.indexWhere((a) => a.id == updated.id);
    if (index != -1) {
      _appointments[index] = updated;
      notifyListeners();
    }
  }

  // DELETE
  void remove(String id) {
    _appointments.removeWhere((a) => a.id == id);
    notifyListeners();
  }

  // Vérifie qu'une coiffeuse est libre à une date/heure donnée
  bool isSlotTaken(String stylistId, DateTime dateTime) {
    return _appointments.any(
      (a) => a.stylistId == stylistId && a.dateTime == dateTime,
    );
  }
}