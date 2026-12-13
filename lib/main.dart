import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'app.dart';
import 'providers/appointment_provider.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => AppointmentProvider(),
      child: const UniceHairApp(),
    ),
  );
}