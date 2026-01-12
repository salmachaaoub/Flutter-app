import 'package:flutter/material.dart';

class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  bool _darkMode = false;
  bool _notifications = true;
  String _selectedLanguage = 'Français';

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Paramètres'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          Card(
            child: Column(
              children: [
                // Mode sombre
                ListTile(
                  leading: Icon(
                    Icons.dark_mode,
                    color: theme.colorScheme.primary,
                  ),
                  title: Text(
                    'Mode sombre',
                    style: theme.textTheme.titleMedium,
                  ),
                  subtitle: Text(
                    'Activer le mode sombre',
                    style: theme.textTheme.bodySmall,
                  ),
                  trailing: Switch(
                    value: _darkMode,
                    onChanged: (value) {
                      setState(() {
                        _darkMode = value;
                      });
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(
                            value
                                ? 'Mode sombre activé'
                                : 'Mode sombre désactivé',
                          ),
                          duration: const Duration(seconds: 2),
                        ),
                      );
                    },
                  ),
                ),
                const Divider(),
                // Notifications
                ListTile(
                  leading: Icon(
                    Icons.notifications,
                    color: theme.colorScheme.primary,
                  ),
                  title: Text(
                    'Notifications',
                    style: theme.textTheme.titleMedium,
                  ),
                  subtitle: Text(
                    'Activer les notifications',
                    style: theme.textTheme.bodySmall,
                  ),
                  trailing: Switch(
                    value: _notifications,
                    onChanged: (value) {
                      setState(() {
                        _notifications = value;
                      });
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(
                            value
                                ? 'Notifications activées'
                                : 'Notifications désactivées',
                          ),
                          duration: const Duration(seconds: 2),
                        ),
                      );
                    },
                  ),
                ),
                const Divider(),
                // Langue
                ListTile(
                  leading: Icon(
                    Icons.language,
                    color: theme.colorScheme.primary,
                  ),
                  title: Text(
                    'Langue',
                    style: theme.textTheme.titleMedium,
                  ),
                  subtitle: Text(
                    _selectedLanguage,
                    style: theme.textTheme.bodySmall,
                  ),
                  trailing: Icon(
                    Icons.chevron_right,
                    color: theme.colorScheme.primary,
                  ),
                  onTap: () => _showLanguageDialog(context, theme),
                ),
                const Divider(),
                // Stockage
                ListTile(
                  leading: Icon(
                    Icons.storage,
                    color: theme.colorScheme.primary,
                  ),
                  title: Text(
                    'Stockage',
                    style: theme.textTheme.titleMedium,
                  ),
                  subtitle: Text(
                    'Gérer le stockage',
                    style: theme.textTheme.bodySmall,
                  ),
                  trailing: Icon(
                    Icons.chevron_right,
                    color: theme.colorScheme.primary,
                  ),
                  onTap: () => _showStorageDialog(context, theme),
                ),
                const Divider(),
                // Sécurité
                ListTile(
                  leading: Icon(
                    Icons.security,
                    color: theme.colorScheme.primary,
                  ),
                  title: Text(
                    'Sécurité',
                    style: theme.textTheme.titleMedium,
                  ),
                  subtitle: Text(
                    'Paramètres de sécurité',
                    style: theme.textTheme.bodySmall,
                  ),
                  trailing: Icon(
                    Icons.chevron_right,
                    color: theme.colorScheme.primary,
                  ),
                  onTap: () => _showSecurityDialog(context, theme),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  void _showLanguageDialog(BuildContext context, ThemeData theme) {
    final languages = ['Français', 'English', 'العربية', 'Español'];

    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Sélectionner la langue'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: languages.map((language) {
              return RadioListTile<String>(
                title: Text(language),
                value: language,
                groupValue: _selectedLanguage,
                onChanged: (value) {
                  if (value != null) {
                    setState(() {
                      _selectedLanguage = value;
                    });
                    Navigator.pop(context);
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text('Langue changée: $value'),
                        duration: const Duration(seconds: 2),
                      ),
                    );
                  }
                },
              );
            }).toList(),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Annuler'),
            ),
          ],
        );
      },
    );
  }

  void _showStorageDialog(BuildContext context, ThemeData theme) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Gestion du stockage'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildStorageInfo('Cache', '45.2 MB', theme),
              const SizedBox(height: 12),
              _buildStorageInfo('Données', '128.5 MB', theme),
              const SizedBox(height: 12),
              _buildStorageInfo('Total utilisé', '173.7 MB', theme),
              const SizedBox(height: 20),
              const Divider(),
              const SizedBox(height: 12),
              TextButton.icon(
                onPressed: () {
                  Navigator.pop(context);
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Cache vidé avec succès'),
                      duration: Duration(seconds: 2),
                    ),
                  );
                },
                icon: const Icon(Icons.delete_outline),
                label: const Text('Vider le cache'),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Fermer'),
            ),
          ],
        );
      },
    );
  }

  Widget _buildStorageInfo(String label, String value, ThemeData theme) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: theme.textTheme.bodyLarge,
        ),
        Text(
          value,
          style: theme.textTheme.bodyMedium?.copyWith(
            fontWeight: FontWeight.bold,
            color: theme.colorScheme.primary,
          ),
        ),
      ],
    );
  }

  void _showSecurityDialog(BuildContext context, ThemeData theme) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Paramètres de sécurité'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ListTile(
                contentPadding: EdgeInsets.zero,
                leading: Icon(Icons.fingerprint, color: theme.colorScheme.primary),
                title: const Text('Authentification biométrique'),
                subtitle: const Text('Utiliser l\'empreinte digitale'),
                trailing: Switch(
                  value: false,
                  onChanged: (value) {
                    // Gestion de l'authentification biométrique
                  },
                ),
              ),
              const Divider(),
              ListTile(
                contentPadding: EdgeInsets.zero,
                leading: Icon(Icons.lock_outline, color: theme.colorScheme.primary),
                title: const Text('Code PIN'),
                subtitle: const Text('Protéger l\'application'),
                trailing: const Icon(Icons.chevron_right),
                onTap: () {
                  Navigator.pop(context);
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Configuration du code PIN'),
                      duration: Duration(seconds: 2),
                    ),
                  );
                },
              ),
              const Divider(),
              ListTile(
                contentPadding: EdgeInsets.zero,
                leading: Icon(Icons.autorenew, color: theme.colorScheme.primary),
                title: const Text('Changer le mot de passe'),
                subtitle: const Text('Mettre à jour votre mot de passe'),
                trailing: const Icon(Icons.chevron_right),
                onTap: () {
                  Navigator.pop(context);
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Changement de mot de passe'),
                      duration: Duration(seconds: 2),
                    ),
                  );
                },
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Fermer'),
            ),
          ],
        );
      },
    );
  }
}
