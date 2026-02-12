import 'package:flutter/material.dart';

class PageAcceuil extends StatelessWidget {
  const PageAcceuil({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: Drawer(
        backgroundColor: const Color(0xFF1F1F1F),
        child: SingleChildScrollView(
          scrollDirection: Axis.vertical,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // HEADER GMAIL
              SizedBox(
                height: 120,
                child: DrawerHeader(
                  decoration: const BoxDecoration(color: Color(0xFF1F1F1F)),
                  child: Row(
                    children: const [
                      Icon(Icons.mail, color: Colors.red, size: 30),
                      SizedBox(width: 10),
                      Text(
                        "Gmail",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              buildItem(Icons.circle_outlined, "Hors connexion"),
              buildItem(Icons.edit, "Ajouter un état"),

              const Divider(color: Colors.grey),

              buildItem(
                Icons.all_inbox,
                "Toutes les boîtes de réception",
                "99+",
              ),

              // ELEMENT SELECTIONNÉ
              Container(
                decoration: const BoxDecoration(
                  color: Color(0xFF4E3A3A),
                  borderRadius: BorderRadius.only(
                    topRight: Radius.circular(30),
                    bottomRight: Radius.circular(30),
                  ),
                ),
                child: const ListTile(
                  leading: Icon(Icons.inbox, color: Colors.white),
                  title: Text(
                    "Boîte de réception",
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  trailing: Text("91", style: TextStyle(color: Colors.white)),
                ),
              ),

              buildItem(Icons.star_border, "Favoris"),
              buildItem(Icons.access_time, "En attente"),
              buildItem(Icons.label_important_outline, "Important", "8"),
              buildItem(Icons.send_outlined, "Envoyés"),
              buildItem(Icons.schedule_send, "Envois programmés"),
              buildItem(Icons.outbox_outlined, "Boîte d'envoi"),
              buildItem(Icons.insert_drive_file_outlined, "Brouillons"),
              buildItem(Icons.mail_outline, "Tous les messages"),
              buildItem(Icons.report_gmailerrorred_outlined, "Spam"),
              buildItem(Icons.delete_outline, "Corbeille"),

              const Divider(color: Colors.grey),

              buildItem(Icons.add, "Créer"),

              const Divider(color: Colors.grey),

              buildItem(Icons.settings_outlined, "Paramètres"),
              buildItem(Icons.feedback_outlined, "Votre avis"),
              buildItem(Icons.help_outline, "Aide"),

              const SizedBox(height: 20),
            ],
          ),
        ),
      ),

      appBar: AppBar(title: const Text("Acceuil")),

      body: const Center(child: Text("Page Acceuil")),
    );
  }

  static Widget buildItem(IconData icon, String title, [String? trailing]) {
    return ListTile(
      leading: Icon(icon, color: Colors.white70),
      title: Text(title, style: const TextStyle(color: Colors.white70)),
      trailing: trailing != null
          ? Text(trailing, style: const TextStyle(color: Colors.white70))
          : null,
    );
  }
}
