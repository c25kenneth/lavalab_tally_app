import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:ionicons/ionicons.dart';
import 'package:tally_app_lavalab/constants/AppColorScheme.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Settings",
          style: GoogleFonts.inter(
            fontSize: 20,
            fontWeight: FontWeight.w600,
            color: Colors.black87,
          ),
        ),
        backgroundColor: Colors.white,
        elevation: 0,
        iconTheme: IconThemeData(color: primaryColor),
      ),
      backgroundColor: Colors.grey[50],
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          _buildSectionTitle("Account"),
          _buildSettingsTile(
            icon: Ionicons.person_circle_outline,
            title: "Profile",
            subtitle: "Edit your profile details",
            onTap: () {},
          ),
          _buildSettingsTile(
            icon: Ionicons.mail_outline,
            title: "Email Preferences",
            subtitle: "Manage notifications",
            onTap: () {},
          ),
          const SizedBox(height: 24),

          _buildSectionTitle("App"),
          _buildSettingsTile(
            icon: Ionicons.color_palette_outline,
            title: "Appearance",
            subtitle: "Light / Dark mode",
            onTap: () {},
          ),
          _buildSettingsTile(
            icon: Ionicons.language_outline,
            title: "Language",
            subtitle: "English (US)",
            onTap: () {},
          ),
          const SizedBox(height: 24),

          _buildSectionTitle("Support"),
          _buildSettingsTile(
            icon: Ionicons.help_circle_outline,
            title: "Help & Support",
            subtitle: "FAQs and contact",
            onTap: () {},
          ),
          _buildSettingsTile(
            icon: Ionicons.document_text_outline,
            title: "Terms & Privacy",
            subtitle: "Read our policies",
            onTap: () {},
          ),
          const SizedBox(height: 24),

          _buildSectionTitle(" "),
          ListTile(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            tileColor: Colors.red[50],
            leading: Icon(Ionicons.trash_bin_outline, color: Colors.redAccent),
            title: Text(
              "Delete Account",
              style: GoogleFonts.inter(
                color: Colors.redAccent,
                fontWeight: FontWeight.w600,
              ),
            ),
            onTap: () {},
          ),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12.0, left: 4),
      child: Text(
        title,
        style: GoogleFonts.inter(
          fontSize: 15,
          fontWeight: FontWeight.w600,
          color: Colors.grey[700],
        ),
      ),
    );
  }

  Widget _buildSettingsTile({
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 6,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: ListTile(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        leading: Icon(icon, color: primaryColor),
        title: Text(
          title,
          style: GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.w500),
        ),
        subtitle: Text(
          subtitle,
          style: GoogleFonts.inter(fontSize: 13, color: Colors.grey[600]),
        ),
        trailing: Icon(Ionicons.chevron_forward_outline,
            color: Colors.grey[500], size: 18),
        onTap: onTap,
      ),
    );
  }
}
