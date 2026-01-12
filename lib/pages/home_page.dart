import 'package:flutter/material.dart';
import 'profile_page.dart';
import 'settings_page.dart';
import 'about_page.dart';
import 'chatbot_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  // URL de l'image Cloudinary - Remplacez par votre URL Cloudinary
  static const String cloudinaryImageUrl = 'https://res.cloudinary.com/dkunflcwt/image/upload/v1768145788/campus-mundiapolis_0_aslt9e.jpg';

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: Builder(
          builder: (context) => IconButton(
            icon: const Icon(Icons.menu, color: Colors.black),
            onPressed: () => Scaffold.of(context).openDrawer(),
          ),
        ),
        title: const Text(
          'Accueil',
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),
      drawer: _buildDrawer(context, theme),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Image hero (bâtiment université) depuis Cloudinary
            Container(
              width: double.infinity,
              height: 220,
              color: Colors.grey[300],
              child: Image.network(
                cloudinaryImageUrl,
                fit: BoxFit.cover,
                loadingBuilder: (context, child, loadingProgress) {
                  if (loadingProgress == null) return child;
                  return Container(
                    color: const Color(0xFFE8E8E8),
                    child: Center(
                      child: CircularProgressIndicator(
                        value: loadingProgress.expectedTotalBytes != null
                            ? loadingProgress.cumulativeBytesLoaded /
                                loadingProgress.expectedTotalBytes!
                            : null,
                        color: Colors.blue[900],
                      ),
                    ),
                  );
                },
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    color: const Color(0xFFE8E8E8),
                    child: const Center(
                      child: Icon(
                        Icons.school,
                        size: 80,
                        color: Colors.grey,
                      ),
                    ),
                  );
                },
              ),
            ),
            // Section de bienvenue
            Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Titre
                  const Text(
                    'Bienvenue dans Smart Student Assistant',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF212121),
                    ),
                  ),
                  const SizedBox(height: 16),
                  // Description
                  const Text(
                    'Cette application a été conçue pour accompagner les étudiants dans leur parcours universitaire et faciliter l\'accès aux informations.',
                    style: TextStyle(
                      fontSize: 16,
                      color: Color(0xFF424242),
                      height: 1.5,
                    ),
                  ),
                  const SizedBox(height: 32),
                  // Carte Assistant IA
                  _buildAIAssistantCard(context),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAIAssistantCard(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20.0),
      decoration: BoxDecoration(
        color: Colors.grey[100],
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            spreadRadius: 1,
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header avec icône et titre
          Row(
            children: [
              Icon(
                Icons.smart_toy_outlined,
                size: 32,
                color: Colors.black87,
              ),
              const SizedBox(width: 12),
              const Text(
                'Assistant IA',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF212121),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          // Premier paragraphe
          const Text(
            'Si vous avez des questions concernant vos études, les cours, les examens ou tout autre sujet, vous pouvez discuter directement avec notre assistant intelligent.',
            style: TextStyle(
              fontSize: 15,
              color: Color(0xFF424242),
              height: 1.5,
            ),
          ),
          const SizedBox(height: 12),
          // Deuxième paragraphe
          const Text(
            'L\'assistant IA a été spécialement conçu pour vous aider et répondre à toutes vos questions.',
            style: TextStyle(
              fontSize: 15,
              color: Color(0xFF424242),
              height: 1.5,
            ),
          ),
          const SizedBox(height: 20),
          // Bouton
          Align(
            alignment: Alignment.centerRight,
            child: ElevatedButton.icon(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const ChatbotPage()),
                );
              },
              icon: const Icon(Icons.chat_bubble_outline, color: Colors.white),
              label: const Text(
                'Discuter avec l\'IA',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                  color: Colors.white,
                ),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue[900],
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDrawer(BuildContext context, ThemeData theme) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          DrawerHeader(
            decoration: BoxDecoration(
              color: theme.colorScheme.primary,
            ),
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.end,
              mainAxisSize: MainAxisSize.min,
              children: [
                CircleAvatar(
                  radius: 35,
                  backgroundColor: theme.colorScheme.secondary,
                  backgroundImage: NetworkImage(
                    'https://res.cloudinary.com/dkunflcwt/image/upload/f_auto,q_auto,w_140,h_140,c_fill,g_face/v1768148719/photo_asvnjh.heic',
                  ),
                  onBackgroundImageError: (exception, stackTrace) {
                    // Erreur gérée par le child
                  },
                  child: Image.network(
                    'https://res.cloudinary.com/dkunflcwt/image/upload/f_auto,q_auto,w_140,h_140,c_fill,g_face/v1768148719/photo_asvnjh.heic',
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return Icon(
                        Icons.person,
                        size: 45,
                        color: Colors.white,
                      );
                    },
                    loadingBuilder: (context, child, loadingProgress) {
                      if (loadingProgress == null) return child;
                      return CircularProgressIndicator(
                        value: loadingProgress.expectedTotalBytes != null
                            ? loadingProgress.cumulativeBytesLoaded /
                                loadingProgress.expectedTotalBytes!
                            : null,
                        color: Colors.white,
                      );
                    },
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  'Salma Chaaoub',
                  style: theme.textTheme.titleLarge?.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 4),
                Text(
                  'salmachaaoub2004@gmail.com',
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: Colors.white70,
                    fontSize: 13,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
          ListTile(
            leading: Icon(
              Icons.home,
              color: theme.colorScheme.primary,
            ),
            title: Text(
              'Accueil',
              style: theme.textTheme.titleMedium,
            ),
            onTap: () {
              Navigator.pop(context);
            },
          ),
          ListTile(
            leading: Icon(
              Icons.person,
              color: theme.colorScheme.primary,
            ),
            title: Text(
              'Profil',
              style: theme.textTheme.titleMedium,
            ),
            onTap: () {
              Navigator.pop(context);
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const ProfilePage()),
              );
            },
          ),
          ListTile(
            leading: Icon(
              Icons.settings,
              color: theme.colorScheme.primary,
            ),
            title: Text(
              'Paramètres',
              style: theme.textTheme.titleMedium,
            ),
            onTap: () {
              Navigator.pop(context);
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const SettingsPage()),
              );
            },
          ),
          ListTile(
            leading: Icon(
              Icons.chat_bubble,
              color: theme.colorScheme.primary,
            ),
            title: Text(
              'Chatbot',
              style: theme.textTheme.titleMedium,
            ),
            onTap: () {
              Navigator.pop(context);
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const ChatbotPage()),
              );
            },
          ),
          ListTile(
            leading: Icon(
              Icons.info,
              color: theme.colorScheme.primary,
            ),
            title: Text(
              'À propos',
              style: theme.textTheme.titleMedium,
            ),
            onTap: () {
              Navigator.pop(context);
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const AboutPage()),
              );
            },
          ),
        ],
      ),
    );
  }
}
