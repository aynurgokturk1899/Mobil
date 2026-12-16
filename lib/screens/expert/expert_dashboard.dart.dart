import '../../repositories/clinician_repository.dart';
import 'clinician_panel.dart';

import 'package:material_ui/material_ui.dart';

import '../../models/user_model.dart';

class ExpertDashboard extends StatefulWidget {
  final UserModel user;
  final VoidCallback onLogout;

  const ExpertDashboard({
    super.key,
    required this.user,
    required this.onLogout,
  });

  @override
  State<ExpertDashboard> createState() => _ExpertDashboardState();
}

class _ExpertDashboardState extends State<ExpertDashboard> {
  late final repository = ClinicianRepository(
    widget.user.id,
    dietitian: widget.user.role == UserRole.diyetisyen,
  );
  @override
  Widget build(BuildContext context) => ClinicianPanel(
    user: widget.user,
    logout: widget.onLogout,
    repository: repository,
  );
}
