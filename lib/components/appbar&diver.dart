/*port 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:planit/feature/main/addtask.dart';

class AppDrawer extends StatelessWidget {
  final BuildContext context;

  const AppDrawer({super.key, required this.context});

  @override
  Widget build(BuildContext ctx) {
    return Drawer(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Image.asset("assets/images/logo.png", width: 45),
                const SizedBox(width: 10),
                const Text(
                  "Planit",
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                ),
              ],
            ),

            const SizedBox(height: 30),

            const Text(
              "Quick Actions",
              style: TextStyle(
                  fontSize: 16, fontWeight: FontWeight.bold, color: Colors.grey),
            ),
            const SizedBox(height: 20),

            drawerItem(Icons.calendar_today, "Calendar", () {
              Navigator.pushNamed(context, "/calendar");
            }),
            drawerItem(Icons.timer_outlined, "Timer", () {
              Navigator.pushNamed(context, "/timer");
            }),
            drawerItem(Icons.note_alt_outlined, "Notes", () {
              Navigator.pushNamed(context, "/notes");
            }),
            drawerItem(Icons.check_circle_outline, "Tasks", () {
              Navigator.push(
  context,
  MaterialPageRoute(builder: (context) => TasksScreen()),
);
            }),
            drawerItem(Icons.repeat, "Habits", () {
              Navigator.pushNamed(context, "/habits");
            }),
            drawerItem(Icons.notifications_none, "Reminders", () {
              Navigator.pushNamed(context, "/reminders");
            }),

            const Spacer(),

            drawerItem(Icons.settings, "Setting", () {
              Navigator.pushNamed(context, "/settings");
            }),

            drawerItem(Icons.logout, "Logout", () async {
              await FirebaseAuth.instance.signOut();
              Navigator.pushReplacementNamed(context, "/login");
            }),
          ],
        ),
      ),
    );
  }

  Widget drawerItem(IconData icon, String title, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 15),
        child: Row(
          children: [
            Icon(icon, color: Colors.black87),
            const SizedBox(width: 10),
            Text(title, style: const TextStyle(fontSize: 16)),
          ],
        ),
      ),
    );
  }
}

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  const CustomAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: Colors.white,
      elevation: 0,
      leading: Builder(
        builder: (context) => IconButton(
          icon: const Icon(Icons.menu, color: Colors.black),
          onPressed: () {
            Scaffold.of(context).openDrawer();
          },
        ),
      ),
      actions: const [
        Icon(Icons.notifications_none, color: Colors.black),
        SizedBox(width: 16),
      ],
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}*/
