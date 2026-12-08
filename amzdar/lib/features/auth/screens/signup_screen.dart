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
  final String desc;
  final IconData icon;
  final LinearGradient gradient;
  final Color color;
  const _RoleConfig(
      {required this.id,
      required this.label,
      required this.desc,
      required this.icon,
      required this.gradient,
      required this.color});
}

final _roles = [
  _RoleConfig(
    id: 'client',
    label: 'Client',
    desc: 'Gérez vos interventions et projets',
    icon: Icons.person_rounded,
    gradient: const LinearGradient(
        colors: [AppColors.clientBlue, AppColors.clientBlueDark]),
    color: AppColors.clientBlue,
  ),
  _RoleConfig(
    id: 'entreprise',
    label: 'Entreprise',
    desc: 'Pilotez vos opérations et équipes',
    icon: Icons.business_rounded,
    gradient: const LinearGradient(
        colors: [AppColors.entrepriseGreen, AppColors.entrepriseGreenDark]),
    color: AppColors.entrepriseGreen,
  ),
  _RoleConfig(
    id: 'technicien',
    label: 'Technicien',
    desc: 'Gérez vos missions terrain',
    icon: Icons.construction_rounded,
    gradient: const LinearGradient(
        colors: [AppColors.technicienAmber, AppColors.technicienAmberDark]),
    color: AppColors.technicienAmber,
  ),
];

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final _formKey = GlobalKey<FormState>();
  final _auth = AuthService();

  int _selectedRole = 0;
  int _step = 1;
  bool _showPwd = false;
  bool _loading = false;
  String? _error;

  // form controllers
  final _prenomCtrl = TextEditingController();
  final _nomCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();
  final _passwordCtrl = TextEditingController();
  final _telCtrl = TextEditingController();
  // client
  final _societeCtrl = TextEditingController();
  final _adresseSiteCtrl = TextEditingController();
  // entreprise
  final _raisonSocialeCtrl = TextEditingController();
  final _matriculeCtrl = TextEditingController();
  final _adresseSiegeCtrl = TextEditingController();
  String _secteur = '';
  // technicien
  final _cinCtrl = TextEditingController();
  final _villeCtrl = TextEditingController();

  @override
  void dispose() {
    for (final c in [
      _prenomCtrl, _nomCtrl, _emailCtrl, _passwordCtrl, _telCtrl,
      _societeCtrl, _adresseSiteCtrl, _raisonSocialeCtrl, _matriculeCtrl,
      _adresseSiegeCtrl, _cinCtrl, _villeCtrl
    ]) {
      c.dispose();
    }
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() { _loading = true; _error = null; });
    try {
      final role = _roles[_selectedRole];
      final payload = <String, dynamic>{
        'prenom': _prenomCtrl.text.trim(),
        'nom': _nomCtrl.text.trim(),
        'email': _emailCtrl.text.trim(),
        'password': _passwordCtrl.text,
        'telephone': _telCtrl.text.trim(),
        'role': role.id.toUpperCase(),
      };
      if (role.id == 'client') {
        payload['societe'] = _societeCtrl.text;
        payload['adresseSite'] = _adresseSiteCtrl.text;
      } else if (role.id == 'entreprise') {
        payload['raisonSociale'] = _raisonSocialeCtrl.text;
        payload['matriculeFiscal'] = _matriculeCtrl.text;
        payload['secteurActivite'] = _secteur;
        payload['adresseSiege'] = _adresseSiegeCtrl.text;
      } else {
        payload['cin'] = _cinCtrl.text;
        payload['ville'] = _villeCtrl.text;
      }
      final data = await _auth.signup(payload);
      final routes = {'CLIENT': '/client', 'ENTREPRISE': '/entreprise', 'TECHNICIEN': '/technicien'};
      if (mounted) Navigator.pushReplacementNamed(context, routes[data['role']] ?? '/client');
    } catch (e) {
      setState(() => _error = e.toString().replaceFirst('Exception: ', ''));
    } finally {
      if (mounted) setState(() => _loading = false);
    }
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
                // Back
                Align(
                  alignment: Alignment.centerLeft,
                  child: GestureDetector(
                    onTap: () {
                      if (_step == 2) {
                        setState(() => _step = 1);
                      } else {
                        Navigator.pop(context);
                      }
                    },
                    child: Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.07),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: AppColors.borderCard),
                      ),
                      child: const Icon(Icons.arrow_back_rounded, color: Colors.white, size: 20),
                    ),
                  ),
                ),
                const SizedBox(height: 24),

                GlassCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Center(
                        child: AmzdarLogoHeader(subtitle: 'Créer un compte Amzdar'),
                      ),
                      const SizedBox(height: 20),

                      // Step indicator
                      Row(
                        children: [
                          _StepDot(step: 1, current: _step, color: role.color),
                          Expanded(
                            child: AnimatedContainer(
                              duration: const Duration(milliseconds: 400),
                              height: 2,
                              color: _step >= 2 ? role.color : Colors.white.withOpacity(0.1),
                            ),
                          ),
                          _StepDot(step: 2, current: _step, color: role.color),
                        ],
                      ),
                      const SizedBox(height: 24),

                      if (_step == 1) ...[
                        Text(
                          'Choisissez votre profil',
                          style: GoogleFonts.outfit(
                            fontSize: 18,
                            fontWeight: FontWeight.w700,
                            color: Colors.white,
                          ),
                        ),
                        const SizedBox(height: 16),
                        ...List.generate(_roles.length, (i) {
                          final r = _roles[i];
                          final selected = _selectedRole == i;
                          return GestureDetector(
                            onTap: () => setState(() => _selectedRole = i),
                            child: AnimatedContainer(
                              duration: const Duration(milliseconds: 200),
                              margin: const EdgeInsets.only(bottom: 12),
                              padding: const EdgeInsets.all(16),
                              decoration: BoxDecoration(
                                color: selected
                                    ? r.color.withOpacity(0.12)
                                    : Colors.white.withOpacity(0.04),
                                borderRadius: BorderRadius.circular(16),
                                border: Border.all(
                                  color: selected
                                      ? r.color.withOpacity(0.5)
                                      : Colors.white.withOpacity(0.08),
                                  width: 1.5,
                                ),
                              ),
                              child: Row(
                                children: [
                                  Container(
                                    width: 48,
                                    height: 48,
                                    decoration: BoxDecoration(
                                      gradient: selected ? r.gradient : null,
                                      color: selected ? null : Colors.white.withOpacity(0.07),
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    child: Icon(r.icon,
                                        color: selected ? Colors.white : AppColors.textMuted,
                                        size: 24),
                                  ),
                                  const SizedBox(width: 14),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text(r.label,
                                            style: GoogleFonts.outfit(
                                              fontSize: 15,
                                              fontWeight: FontWeight.w700,
                                              color: selected ? Colors.white : AppColors.textSecondary,
                                            )),
                                        Text(r.desc,
                                            style: GoogleFonts.outfit(
                                              fontSize: 12,
                                              color: selected ? AppColors.textSecondary : AppColors.textMuted,
                                            )),
                                      ],
                                    ),
                                  ),
                                  AnimatedContainer(
                                    duration: const Duration(milliseconds: 200),
                                    width: 20,
                                    height: 20,
                                    decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      border: Border.all(
                                        color: selected ? r.color : Colors.white.withOpacity(0.2),
                                        width: 2,
                                      ),
                                    ),
                                    child: selected
                                        ? Center(
                                            child: Container(
                                              width: 10,
                                              height: 10,
                                              decoration: BoxDecoration(
                                                shape: BoxShape.circle,
                                                gradient: r.gradient,
                                              ),
                                            ),
                                          )
                                        : null,
                                  ),
                                ],
                              ),
                            ),
                          );
                        }),
                        const SizedBox(height: 8),
                        AmzdarButton(
                          label: 'Continuer en tant que ${role.label}',
                          gradient: role.gradient,
                          onPressed: () => setState(() => _step = 2),
                        ),
                      ] else ...[
                        // Step 2 form
                        Form(
                          key: _formKey,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              // Role badge
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                                decoration: BoxDecoration(
                                  color: role.color.withOpacity(0.1),
                                  borderRadius: BorderRadius.circular(10),
                                  border: Border.all(color: role.color.withOpacity(0.3)),
                                ),
                                child: Row(
                                  children: [
                                    Icon(role.icon, color: role.color, size: 16),
                                    const SizedBox(width: 8),
                                    Text(
                                      'Inscription — ${role.label}',
                                      style: GoogleFonts.outfit(
                                        fontSize: 12,
                                        fontWeight: FontWeight.w600,
                                        color: role.color,
                                      ),
                                    ),
                                    const Spacer(),
                                    GestureDetector(
                                      onTap: () => setState(() => _step = 1),
                                      child: Text('Changer',
                                          style: GoogleFonts.outfit(
                                            fontSize: 11,
                                            color: role.color,
                                            decoration: TextDecoration.underline,
                                          )),
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(height: 16),

                              if (_error != null) ...[
                                Container(
                                  padding: const EdgeInsets.all(12),
                                  decoration: BoxDecoration(
                                    color: Colors.red.withOpacity(0.1),
                                    borderRadius: BorderRadius.circular(10),
                                    border: Border.all(color: Colors.red.withOpacity(0.3)),
                                  ),
                                  child: Text(_error!,
                                      style: GoogleFonts.outfit(fontSize: 12, color: Colors.redAccent)),
                                ),
                                const SizedBox(height: 12),
                              ],

                              // Prénom + Nom
                              Row(
                                children: [
                                  Expanded(
                                    child: _LabeledField(
                                      label: 'Prénom',
                                      child: TextFormField(
                                        controller: _prenomCtrl,
                                        style: GoogleFonts.outfit(color: Colors.white, fontSize: 14),
                                        decoration: const InputDecoration(hintText: 'Ahmed'),
                                        validator: (v) => v == null || v.isEmpty ? 'Requis' : null,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 12),
                                  Expanded(
                                    child: _LabeledField(
                                      label: 'Nom',
                                      child: TextFormField(
                                        controller: _nomCtrl,
                                        style: GoogleFonts.outfit(color: Colors.white, fontSize: 14),
                                        decoration: const InputDecoration(hintText: 'Ben Ali'),
                                        validator: (v) => v == null || v.isEmpty ? 'Requis' : null,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 12),

                              // Role-specific fields
                              if (role.id == 'entreprise') ...[
                                _LabeledField(
                                  label: 'Raison sociale',
                                  child: TextFormField(
                                    controller: _raisonSocialeCtrl,
                                    style: GoogleFonts.outfit(color: Colors.white, fontSize: 14),
                                    decoration: const InputDecoration(hintText: 'Amzdar SARL'),
                                  ),
                                ),
                                const SizedBox(height: 12),
                                Row(
                                  children: [
                                    Expanded(
                                      child: _LabeledField(
                                        label: 'Matricule fiscal',
                                        child: TextFormField(
                                          controller: _matriculeCtrl,
                                          style: GoogleFonts.outfit(color: Colors.white, fontSize: 14),
                                          decoration: const InputDecoration(hintText: '1234567/A'),
                                        ),
                                      ),
                                    ),
                                    const SizedBox(width: 12),
                                    Expanded(
                                      child: _LabeledField(
                                        label: "Secteur d'activité",
                                        child: DropdownButtonFormField<String>(
                                          value: _secteur.isEmpty ? null : _secteur,
                                          dropdownColor: AppColors.bgCard,
                                          style: GoogleFonts.outfit(color: Colors.white, fontSize: 13),
                                          decoration: const InputDecoration(hintText: 'Choisir...'),
                                          items: ['Électricité', 'Incendie', 'Vidéosurveillance',
                                            'Automatisme', 'IT & Fibre optique', 'Photovoltaïque']
                                              .map((s) => DropdownMenuItem(value: s, child: Text(s)))
                                              .toList(),
                                          onChanged: (v) => setState(() => _secteur = v ?? ''),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 12),
                                _LabeledField(
                                  label: 'Adresse du siège',
                                  child: TextFormField(
                                    controller: _adresseSiegeCtrl,
                                    style: GoogleFonts.outfit(color: Colors.white, fontSize: 14),
                                    decoration: const InputDecoration(hintText: 'Rue, Ville, Gouvernorat'),
                                  ),
                                ),
                              ] else if (role.id == 'client') ...[
                                _LabeledField(
                                  label: 'Société (optionnel)',
                                  child: TextFormField(
                                    controller: _societeCtrl,
                                    style: GoogleFonts.outfit(color: Colors.white, fontSize: 14),
                                    decoration: const InputDecoration(hintText: 'Nom de votre société'),
                                  ),
                                ),
                                const SizedBox(height: 12),
                                _LabeledField(
                                  label: 'Adresse du site',
                                  child: TextFormField(
                                    controller: _adresseSiteCtrl,
                                    style: GoogleFonts.outfit(color: Colors.white, fontSize: 14),
                                    decoration: const InputDecoration(hintText: 'Adresse complète'),
                                  ),
                                ),
                              ] else ...[
                                Row(
                                  children: [
                                    Expanded(
                                      child: _LabeledField(
                                        label: 'CIN',
                                        child: TextFormField(
                                          controller: _cinCtrl,
                                          style: GoogleFonts.outfit(color: Colors.white, fontSize: 14),
                                          decoration: const InputDecoration(hintText: '09876543'),
                                        ),
                                      ),
                                    ),
                                    const SizedBox(width: 12),
                                    Expanded(
                                      child: _LabeledField(
                                        label: "Ville d'intervention",
                                        child: TextFormField(
                                          controller: _villeCtrl,
                                          style: GoogleFonts.outfit(color: Colors.white, fontSize: 14),
                                          decoration: const InputDecoration(hintText: 'Tunis, Sousse...'),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ],

                              const SizedBox(height: 12),

                              // Email
                              _LabeledField(
                                label: 'Adresse e-mail',
                                child: TextFormField(
                                  controller: _emailCtrl,
                                  keyboardType: TextInputType.emailAddress,
                                  style: GoogleFonts.outfit(color: Colors.white, fontSize: 14),
                                  decoration: const InputDecoration(
                                    hintText: 'nom@exemple.tn',
                                    prefixIcon: Icon(Icons.email_outlined, color: AppColors.textMuted, size: 20),
                                  ),
                                  validator: (v) => v == null || !v.contains('@') ? 'Email invalide' : null,
                                ),
                              ),
                              const SizedBox(height: 12),

                              // Phone
                              _LabeledField(
                                label: 'Téléphone',
                                child: TextFormField(
                                  controller: _telCtrl,
                                  keyboardType: TextInputType.phone,
                                  style: GoogleFonts.outfit(color: Colors.white, fontSize: 14),
                                  decoration: const InputDecoration(
                                    hintText: '+216 XX XXX XXX',
                                    prefixIcon: Icon(Icons.phone_outlined, color: AppColors.textMuted, size: 20),
                                  ),
                                ),
                              ),
                              const SizedBox(height: 12),

                              // Password
                              _LabeledField(
                                label: 'Mot de passe',
                                child: TextFormField(
                                  controller: _passwordCtrl,
                                  obscureText: !_showPwd,
                                  style: GoogleFonts.outfit(color: Colors.white, fontSize: 14),
                                  decoration: InputDecoration(
                                    hintText: '••••••••',
                                    prefixIcon: const Icon(Icons.lock_outline_rounded, color: AppColors.textMuted, size: 20),
                                    suffixIcon: GestureDetector(
                                      onTap: () => setState(() => _showPwd = !_showPwd),
                                      child: Icon(
                                        _showPwd ? Icons.visibility_off_outlined : Icons.visibility_outlined,
                                        color: AppColors.textMuted, size: 20,
                                      ),
                                    ),
                                  ),
                                  validator: (v) => v == null || v.length < 6 ? 'Minimum 6 caractères' : null,
                                ),
                              ),
                              const SizedBox(height: 24),

                              AmzdarButton(
                                label: 'Créer mon compte',
                                gradient: role.gradient,
                                onPressed: _submit,
                                loading: _loading,
                                icon: Icons.check_rounded,
                              ),
                            ],
                          ),
                        ),
                      ],

                      const SizedBox(height: 20),
                      Divider(color: Colors.white.withOpacity(0.08)),
                      const SizedBox(height: 16),

                      Center(
                        child: GestureDetector(
                          onTap: () => Navigator.pushReplacementNamed(context, '/login'),
                          child: RichText(
                            text: TextSpan(
                              children: [
                                TextSpan(
                                  text: 'Déjà un compte ? ',
                                  style: GoogleFonts.outfit(fontSize: 13, color: AppColors.textSecondary),
                                ),
                                TextSpan(
                                  text: 'Se connecter',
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
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _StepDot extends StatelessWidget {
  final int step;
  final int current;
  final Color color;
  const _StepDot({required this.step, required this.current, required this.color});

  @override
  Widget build(BuildContext context) {
    final active = current >= step;
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      width: 32,
      height: 32,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: active ? color : Colors.white.withOpacity(0.08),
        border: Border.all(color: active ? color : Colors.white.withOpacity(0.15)),
      ),
      child: Center(
        child: Text(
          '$step',
          style: GoogleFonts.outfit(
            fontSize: 13,
            fontWeight: FontWeight.w700,
            color: active ? Colors.black : AppColors.textMuted,
          ),
        ),
      ),
    );
  }
}

class _LabeledField extends StatelessWidget {
  final String label;
  final Widget child;
  const _LabeledField({required this.label, required this.child});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label,
            style: GoogleFonts.outfit(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: AppColors.textSecondary,
            )),
        const SizedBox(height: 6),
        child,
      ],
    );
  }
}
