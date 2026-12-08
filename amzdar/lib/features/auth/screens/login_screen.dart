import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/services/auth_service.dart';
import '../../../shared/widgets/dark_background.dart';
import '../../../shared/widgets/glass_card.dart';
import '../../../shared/widgets/amzdar_logo_header.dart';
import '../../../shared/widgets/amzdar_button.dart';

class _RoleConfig {
  final String id;
  final String label;
  final String badge;
  final String desc;
  final IconData icon;
  final LinearGradient gradient;
  final Color color;
  final String buttonText;

  const _RoleConfig({
    required this.id,
    required this.label,
    required this.badge,
    required this.desc,
    required this.icon,
    required this.gradient,
    required this.color,
    required this.buttonText,
  });
}

final _roles = [
  _RoleConfig(
    id: 'client',
    label: 'Client',
    badge: 'Espace Client',
    desc: 'Gérez vos interventions et suivez vos projets',
    icon: Icons.person_rounded,
    gradient: const LinearGradient(
        colors: [AppColors.clientBlue, AppColors.clientBlueDark]),
    color: AppColors.clientBlue,
    buttonText: 'Se connecter (Client)',
  ),
  _RoleConfig(
    id: 'entreprise',
    label: 'Entreprise',
    badge: 'Espace Entreprise',
    desc: 'Pilotez vos opérations, techniciens et facturation',
    icon: Icons.business_rounded,
    gradient: const LinearGradient(
        colors: [AppColors.entrepriseGreen, AppColors.entrepriseGreenDark]),
    color: AppColors.entrepriseGreen,
    buttonText: 'Se connecter (Entreprise)',
  ),
  _RoleConfig(
    id: 'technicien',
    label: 'Technicien',
    badge: 'Espace Technicien',
    desc: 'Accédez à vos missions, planning et rapports',
    icon: Icons.construction_rounded,
    gradient: const LinearGradient(
        colors: [AppColors.technicienAmber, AppColors.technicienAmberDark]),
    color: AppColors.technicienAmber,
    buttonText: 'Se connecter (Technicien)',
  ),
];

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailCtrl = TextEditingController();
  final _passwordCtrl = TextEditingController();
  final _authService = AuthService();

  int _selectedRole = 0;
  bool _showPassword = false;
  bool _loading = false;
  String? _error;

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final role = _roles[_selectedRole];
      final data = await _authService.login(
          _emailCtrl.text.trim(), _passwordCtrl.text, role.id);

      final roleRoutes = {
        'CLIENT': '/client',
        'ENTREPRISE': '/entreprise',
        'TECHNICIEN': '/technicien',
      };
      if (mounted) {
        Navigator.pushReplacementNamed(
            context, roleRoutes[data['role']] ?? '/client');
      }
    } catch (e) {
      setState(() => _error = e.toString().replaceFirst('Exception: ', ''));
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  void dispose() {
    _emailCtrl.dispose();
    _passwordCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final role = _roles[_selectedRole];

    return Scaffold(
      body: DarkBackground(
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
            child: Column(
              children: [
                // Back button
                Align(
                  alignment: Alignment.centerLeft,
                  child: GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.07),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: AppColors.borderCard),
                      ),
                      child: const Icon(Icons.arrow_back_rounded,
                          color: Colors.white, size: 20),
                    ),
                  ),
                ),
                const SizedBox(height: 24),

                GlassCard(
                  child: Form(
                    key: _formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Center(
                          child: AmzdarLogoHeader(subtitle: 'Connexion à votre espace sécurisé'),
                        ),
                        const SizedBox(height: 28),

                        // Role tabs
                        Container(
                          padding: const EdgeInsets.all(6),
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.05),
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(color: AppColors.borderCard),
                          ),
                          child: Row(
                            children: List.generate(_roles.length, (i) {
                              final r = _roles[i];
                              final selected = _selectedRole == i;
                              return Expanded(
                                child: GestureDetector(
                                  onTap: () => setState(() {
                                    _selectedRole = i;
                                    _error = null;
                                  }),
                                  child: AnimatedContainer(
                                    duration: const Duration(milliseconds: 250),
                                    padding: const EdgeInsets.symmetric(
                                        vertical: 10),
                                    decoration: BoxDecoration(
                                      gradient:
                                          selected ? r.gradient : null,
                                      borderRadius: BorderRadius.circular(12),
                                      boxShadow: selected
                                          ? [
                                              BoxShadow(
                                                color: r.color.withOpacity(0.4),
                                                blurRadius: 8,
                                                offset: const Offset(0, 2),
                                              )
                                            ]
                                          : [],
                                    ),
                                    child: Column(
                                      children: [
                                        Icon(r.icon,
                                            size: 20,
                                            color: selected
                                                ? Colors.white
                                                : AppColors.textMuted),
                                        const SizedBox(height: 4),
                                        Text(
                                          r.label,
                                          style: GoogleFonts.outfit(
                                            fontSize: 11,
                                            fontWeight: FontWeight.w600,
                                            color: selected
                                                ? Colors.white
                                                : AppColors.textMuted,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              );
                            }),
                          ),
                        ),

                        const SizedBox(height: 16),

                        // Role badge
                        Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: role.color.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(
                                color: role.color.withOpacity(0.3)),
                          ),
                          child: Row(
                            children: [
                              Icon(Icons.info_outline_rounded,
                                  color: role.color, size: 18),
                              const SizedBox(width: 10),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Container(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 8, vertical: 2),
                                      decoration: BoxDecoration(
                                        color: Colors.white.withOpacity(0.08),
                                        borderRadius: BorderRadius.circular(6),
                                      ),
                                      child: Text(
                                        role.badge.toUpperCase(),
                                        style: GoogleFonts.outfit(
                                          fontSize: 9,
                                          fontWeight: FontWeight.w800,
                                          color: role.color,
                                          letterSpacing: 0.8,
                                        ),
                                      ),
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      role.desc,
                                      style: GoogleFonts.outfit(
                                        fontSize: 12,
                                        color: role.color,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),

                        const SizedBox(height: 20),

                        // Error
                        if (_error != null) ...[
                          Container(
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              color: Colors.red.withOpacity(0.1),
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(
                                  color: Colors.red.withOpacity(0.3)),
                            ),
                            child: Row(
                              children: [
                                const Icon(Icons.warning_rounded,
                                    color: Colors.redAccent, size: 18),
                                const SizedBox(width: 8),
                                Expanded(
                                  child: Text(
                                    _error!,
                                    style: GoogleFonts.outfit(
                                      fontSize: 12,
                                      color: Colors.redAccent,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 16),
                        ],

                        // Email field
                        _FieldLabel(label: 'Adresse e-mail'),
                        const SizedBox(height: 6),
                        TextFormField(
                          controller: _emailCtrl,
                          keyboardType: TextInputType.emailAddress,
                          style: GoogleFonts.outfit(
                              color: Colors.white, fontSize: 14),
                          decoration: InputDecoration(
                            hintText: 'nom@exemple.tn',
                            prefixIcon: const Icon(Icons.email_outlined,
                                color: AppColors.textMuted, size: 20),
                          ),
                          validator: (v) => v == null || !v.contains('@')
                              ? 'Email invalide'
                              : null,
                        ),
                        const SizedBox(height: 16),

                        // Password field
                        _FieldLabel(label: 'Mot de passe'),
                        const SizedBox(height: 6),
                        TextFormField(
                          controller: _passwordCtrl,
                          obscureText: !_showPassword,
                          style: GoogleFonts.outfit(
                              color: Colors.white, fontSize: 14),
                          decoration: InputDecoration(
                            hintText: '••••••••',
                            prefixIcon: const Icon(Icons.lock_outline_rounded,
                                color: AppColors.textMuted, size: 20),
                            suffixIcon: GestureDetector(
                              onTap: () => setState(
                                  () => _showPassword = !_showPassword),
                              child: Icon(
                                _showPassword
                                    ? Icons.visibility_off_outlined
                                    : Icons.visibility_outlined,
                                color: AppColors.textMuted,
                                size: 20,
                              ),
                            ),
                          ),
                          validator: (v) =>
                              v == null || v.length < 6 ? 'Trop court' : null,
                        ),
                        const SizedBox(height: 8),

                        // Forgot password
                        Align(
                          alignment: Alignment.centerRight,
                          child: TextButton(
                            onPressed: () {},
                            child: Text(
                              'Mot de passe oublié ?',
                              style: GoogleFonts.outfit(
                                fontSize: 13,
                                color: AppColors.accent,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ),

                        const SizedBox(height: 8),

                        // Submit
                        AmzdarButton(
                          label: role.buttonText,
                          gradient: role.gradient,
                          onPressed: _submit,
                          loading: _loading,
                        ),

                        const SizedBox(height: 20),

                        // Security badge
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Icon(Icons.shield_outlined,
                                color: AppColors.entrepriseGreen, size: 16),
                            const SizedBox(width: 6),
                            Text(
                              'Connexion cloisonnée par rôle',
                              style: GoogleFonts.outfit(
                                fontSize: 11,
                                color: AppColors.textMuted,
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: 20),
                        Divider(color: Colors.white.withOpacity(0.08)),
                        const SizedBox(height: 16),

                        // Sign up link
                        Center(
                          child: GestureDetector(
                            onTap: () => Navigator.pushReplacementNamed(
                                context, '/signup'),
                            child: RichText(
                              text: TextSpan(
                                children: [
                                  TextSpan(
                                    text: "Pas encore de compte ? ",
                                    style: GoogleFonts.outfit(
                                      fontSize: 13,
                                      color: AppColors.textSecondary,
                                    ),
                                  ),
                                  TextSpan(
                                    text: 'Créer un compte',
                                    style: GoogleFonts.outfit(
                                      fontSize: 13,
                                      color: AppColors.accent,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _FieldLabel extends StatelessWidget {
  final String label;
  const _FieldLabel({required this.label});

  @override
  Widget build(BuildContext context) {
    return Text(
      label,
      style: GoogleFonts.outfit(
        fontSize: 13,
        fontWeight: FontWeight.w600,
        color: AppColors.textSecondary,
      ),
    );
  }
}
