import 'package:material_ui/material_ui.dart';
import 'package:supabase_flutter/supabase_flutter.dart' show SupabaseClient;

import 'backend_config.dart';
import 'screens/patient/game_room_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  // No persisted login or health-app routing in the guest client.
  final client = SupabaseClient(backendUrl, publishableKey);
  runApp(
    MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Çizelim!',
      home: GameRoomScreen(client: client, invitation: Uri.base),
    ),
  );
}
