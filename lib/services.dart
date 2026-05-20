import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'core/di/dependancy_injection.dart';
import 'core/helpers/bloc_observer.dart';

class Services {
  static Future<void> initialize() async {
    try {
      print('🚀 Initializing services...');

      // Ensure Flutter bindings are initialized
      WidgetsFlutterBinding.ensureInitialized();
      print('✅ Flutter bindings initialized');

      // Set BLoC observer
      Bloc.observer = MyBlocObserver();
      print('✅ BLoC observer set');

      // Setup GetIt DI
      setupGetIt();
      print('✅ GetIt setup complete');

      print('🎉 Services initialization complete');
    } catch (e, stackTrace) {
      print('❌ Error during services initialization: $e\n$stackTrace');
      rethrow;
    }
  }
}
