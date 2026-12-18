import 'package:material_ui/material_ui.dart';

class PrimaryButton extends StatelessWidget {
  final VoidCallback? updateScreen;
  final IconData icon;
  final String data;
  const PrimaryButton({
    super.key,
    required this.updateScreen,
    required this.icon,
    required this.data,
  });

  @override
  Widget build(BuildContext context) {
    return FilledButton.icon(
      onPressed: updateScreen,
      style: FilledButton.styleFrom(
        backgroundColor: const Color(0xFF5146D8),
        foregroundColor: Colors.white,
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
      icon:  Icon(icon),
      label:  Text(
        data,
        style: TextStyle(fontWeight: FontWeight.w600),
      ),
    );
  }
}
