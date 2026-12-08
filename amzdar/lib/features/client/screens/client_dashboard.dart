import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/services/auth_service.dart';
import '../../../shared/widgets/app_bottom_nav.dart';
import '../../../shared/widgets/stat_card.dart';
import '../../../shared/widgets/dark_background.dart';

class ClientDashboard extends StatefulWidget {
  const ClientDashboard({super.key});

  @override
  State<ClientDashboard> createState() => _ClientDashboardState();
}

class _ClientDashboardState extends State<ClientDashboard> {
  int _navIndex = 0;

  final _navItems = const [
    BottomNavItem(label: 'Accueil', icon: Icons.home_outlined, activeIcon: Icons.home_rounded, color: AppColors.clientBlue),
    BottomNavItem(label: 'Interventions', icon: Icons.assignment_outlined, activeIcon: Icons.assignment_rounded, color: AppColors.clientBlue),
    BottomNavItem(label: 'Suivi Live', icon: Icons.location_on_outlined, activeIcon: Icons.location_on_rounded, color: AppColors.clientBlue),
    BottomNavItem(label: 'Factures', icon: Icons.receipt_outlined, activeIcon: Icons.receipt_rounded, color: AppColors.clientBlue),
    BottomNavItem(label: 'Profil', icon: Icons.person_outline_rounded, activeIcon: Icons.person_rounded, color: AppColors.clientBlue),
  ];

  Widget _buildPage() {
    switch (_navIndex) {
      case 0: return _HomeTab();
      case 1: return _InterventionsTab();
      case 2: return _SuiviLiveTab();
      case 3: return _FacturesTab();
      case 4: return _ProfileTab(role: 'CLIENT');
      default: return _HomeTab();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: DarkBackground(child: _buildPage()),
      bottomNavigationBar: AppBottomNav(
        currentIndex: _navIndex,
        items: _navItems,
        onTap: (i) => setState(() => _navIndex = i),
      ),
    );
  }
}

// ─── Home Tab ────────────────────────────────────────────────────────────────

class _HomeTab extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _DashboardHeader(
              greeting: 'Espace Client',
              subtitle: 'Bienvenue sur votre tableau de bord',
              color: AppColors.clientBlue,
              icon: Icons.person_rounded,
            ),
            const SizedBox(height: 24),
            GridView.count(
              crossAxisCount: 2,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: 1.3,
              children: const [
                StatCard(label: 'Interventions', value: '12', icon: Icons.assignment_rounded, color: AppColors.clientBlue, trend: '+2 ce mois'),
                StatCard(label: 'En cours', value: '3', icon: Icons.sync_rounded, color: AppColors.technicienAmber),
                StatCard(label: 'Devis en attente', value: '1', icon: Icons.description_rounded, color: AppColors.primary),
                StatCard(label: 'Factures', value: '8', icon: Icons.receipt_rounded, color: AppColors.entrepriseGreen),
              ],
            ),
            const SizedBox(height: 24),
            _SectionTitle('Dernières interventions'),
            const SizedBox(height: 12),
            ...[
              ('Maintenance électrique', 'En cours', AppColors.technicienAmber, Icons.bolt_rounded),
              ('Installation caméra', 'Terminée', AppColors.entrepriseGreen, Icons.videocam_rounded),
              ('Dépannage alarme', 'Planifiée', AppColors.clientBlue, Icons.security_rounded),
            ].map((e) => _MissionItem(title: e.$1, status: e.$2, color: e.$3, icon: e.$4)),
            const SizedBox(height: 24),
            _QuickActions(color: AppColors.clientBlue),
          ],
        ),
      ),
    );
  }
}

// ─── Interventions Tab ────────────────────────────────────────────────────────

class _InterventionsTab extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.all(20),
            child: Row(
              children: [
                Expanded(
                  child: Text('Mes Interventions',
                      style: GoogleFonts.outfit(fontSize: 22, fontWeight: FontWeight.w800, color: Colors.white)),
                ),
                _AddButton(color: AppColors.clientBlue, onTap: () {}),
              ],
            ),
          ),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              itemCount: 6,
              itemBuilder: (_, i) {
                final statuses = ['En cours', 'Terminée', 'Planifiée', 'En attente', 'Annulée', 'En cours'];
                final colors = [AppColors.technicienAmber, AppColors.entrepriseGreen, AppColors.clientBlue,
                  AppColors.textMuted, Colors.red, AppColors.technicienAmber];
                final titles = ['Maintenance électrique', 'Installation vidéosurveillance',
                  'Dépannage alarme incendie', 'Contrôle accès bureau', 'Réparation fibre optique', 'Installation bornes recharge'];
                return _InterventionCard(
                  title: titles[i],
                  status: statuses[i],
                  statusColor: colors[i],
                  date: '0${i + 1}/10/2026',
                  ref: 'INT-2026-00${i + 1}',
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

// ─── Suivi Live Tab ──────────────────────────────────────────────────────────

class _SuiviLiveTab extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Suivi Live', style: GoogleFonts.outfit(fontSize: 22, fontWeight: FontWeight.w800, color: Colors.white)),
            const SizedBox(height: 6),
            Text('Localisation de votre technicien en temps réel',
                style: GoogleFonts.outfit(fontSize: 13, color: AppColors.textMuted)),
            const SizedBox(height: 20),
            // Map placeholder
            Container(
              height: 260,
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.05),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: Colors.white.withOpacity(0.08)),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: AppColors.clientBlue.withOpacity(0.15),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(Icons.map_rounded, color: AppColors.clientBlue, size: 36),
                  ),
                  const SizedBox(height: 12),
                  Text('Carte GPS en temps réel',
                      style: GoogleFonts.outfit(fontSize: 15, fontWeight: FontWeight.w600, color: Colors.white)),
                  const SizedBox(height: 4),
                  Text('Intégrer flutter_map pour activer',
                      style: GoogleFonts.outfit(fontSize: 12, color: AppColors.textMuted)),
                ],
              ),
            ),
            const SizedBox(height: 20),
            _SectionTitle('Technicien assigné'),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.05),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: AppColors.clientBlue.withOpacity(0.3)),
              ),
              child: Row(
                children: [
                  Container(
                    width: 48, height: 48,
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(colors: [AppColors.clientBlue, AppColors.clientBlueDark]),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Icon(Icons.construction_rounded, color: Colors.white, size: 24),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Mohamed Trabelsi',
                            style: GoogleFonts.outfit(fontSize: 15, fontWeight: FontWeight.w700, color: Colors.white)),
                        Text('Technicien Électricité • En route',
                            style: GoogleFonts.outfit(fontSize: 12, color: AppColors.textMuted)),
                      ],
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: AppColors.entrepriseGreen.withOpacity(0.15),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text('En route',
                        style: GoogleFonts.outfit(fontSize: 11, fontWeight: FontWeight.w700, color: AppColors.entrepriseGreen)),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ─── Factures Tab ────────────────────────────────────────────────────────────

class _FacturesTab extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.all(20),
            child: Text('Mes Factures', style: GoogleFonts.outfit(fontSize: 22, fontWeight: FontWeight.w800, color: Colors.white)),
          ),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              itemCount: 5,
              itemBuilder: (_, i) {
                final amounts = ['1 200 DT', '850 DT', '3 400 DT', '620 DT', '2 100 DT'];
                final paid = [true, true, false, true, false];
                return _FactureCard(
                  ref: 'FAC-2026-00${i + 1}',
                  date: '0${i + 1}/09/2026',
                  amount: amounts[i],
                  paid: paid[i],
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

// ─── Shared Profile Tab ──────────────────────────────────────────────────────

class _ProfileTab extends StatelessWidget {
  final String role;
  const _ProfileTab({required this.role});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const SizedBox(height: 12),
            // Avatar
            Stack(
              alignment: Alignment.center,
              children: [
                Container(
                  width: 90, height: 90,
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(colors: [AppColors.primary, AppColors.clientBlue]),
                    shape: BoxShape.circle,
                  ),
                ),
                const Icon(Icons.person_rounded, color: Colors.white, size: 44),
              ],
            ),
            const SizedBox(height: 16),
            Text('Utilisateur Amzdar',
                style: GoogleFonts.outfit(fontSize: 20, fontWeight: FontWeight.w800, color: Colors.white)),
            const SizedBox(height: 4),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
              decoration: BoxDecoration(
                color: AppColors.primary.withOpacity(0.15),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(role, style: GoogleFonts.outfit(fontSize: 12, fontWeight: FontWeight.w700, color: AppColors.primary)),
            ),
            const SizedBox(height: 28),
            ..._profileItems(),
            const SizedBox(height: 20),
            _LogoutButton(),
          ],
        ),
      ),
    );
  }

  List<Widget> _profileItems() {
    final items = [
      (Icons.email_outlined, 'Email', 'utilisateur@exemple.tn'),
      (Icons.phone_outlined, 'Téléphone', '+216 XX XXX XXX'),
      (Icons.location_on_outlined, 'Adresse', 'Tunis, Tunisie'),
      (Icons.business_outlined, 'Société', 'Société Exemple'),
    ];
    return items.map((e) => _ProfileItem(icon: e.$1, label: e.$2, value: e.$3)).toList();
  }
}

// ─── Shared reusable sub-widgets ─────────────────────────────────────────────

class _DashboardHeader extends StatelessWidget {
  final String greeting;
  final String subtitle;
  final Color color;
  final IconData icon;

  const _DashboardHeader({required this.greeting, required this.subtitle, required this.color, required this.icon});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(greeting, style: GoogleFonts.outfit(fontSize: 24, fontWeight: FontWeight.w800, color: Colors.white)),
              Text(subtitle, style: GoogleFonts.outfit(fontSize: 13, color: AppColors.textMuted)),
            ],
          ),
        ),
        Container(
          width: 46, height: 46,
          decoration: BoxDecoration(
            color: color.withOpacity(0.15),
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: color.withOpacity(0.3)),
          ),
          child: Icon(icon, color: color, size: 24),
        ),
      ],
    );
  }
}

class _SectionTitle extends StatelessWidget {
  final String title;
  const _SectionTitle(this.title);

  @override
  Widget build(BuildContext context) {
    return Text(title, style: GoogleFonts.outfit(fontSize: 16, fontWeight: FontWeight.w700, color: Colors.white));
  }
}

class _MissionItem extends StatelessWidget {
  final String title;
  final String status;
  final Color color;
  final IconData icon;

  const _MissionItem({required this.title, required this.status, required this.color, required this.icon});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.04),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: Colors.white.withOpacity(0.07)),
      ),
      child: Row(
        children: [
          Container(
            width: 36, height: 36,
            decoration: BoxDecoration(color: color.withOpacity(0.12), borderRadius: BorderRadius.circular(10)),
            child: Icon(icon, color: color, size: 18),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(title, style: GoogleFonts.outfit(fontSize: 14, fontWeight: FontWeight.w600, color: Colors.white)),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
            decoration: BoxDecoration(color: color.withOpacity(0.12), borderRadius: BorderRadius.circular(6)),
            child: Text(status, style: GoogleFonts.outfit(fontSize: 11, fontWeight: FontWeight.w700, color: color)),
          ),
        ],
      ),
    );
  }
}

class _QuickActions extends StatelessWidget {
  final Color color;
  const _QuickActions({required this.color});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _SectionTitle('Actions rapides'),
        const SizedBox(height: 12),
        Row(
          children: [
            _ActionChip(icon: Icons.add_rounded, label: 'Demande', color: color),
            const SizedBox(width: 10),
            _ActionChip(icon: Icons.history_rounded, label: 'Historique', color: color),
            const SizedBox(width: 10),
            _ActionChip(icon: Icons.star_rounded, label: 'Feedback', color: color),
          ],
        ),
      ],
    );
  }
}

class _ActionChip extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;
  const _ActionChip({required this.icon, required this.label, required this.color});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(
          color: color.withOpacity(0.1),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: color.withOpacity(0.25)),
        ),
        child: Column(
          children: [
            Icon(icon, color: color, size: 22),
            const SizedBox(height: 4),
            Text(label, style: GoogleFonts.outfit(fontSize: 11, fontWeight: FontWeight.w600, color: color)),
          ],
        ),
      ),
    );
  }
}

class _InterventionCard extends StatelessWidget {
  final String title;
  final String status;
  final Color statusColor;
  final String date;
  final String ref;
  const _InterventionCard({required this.title, required this.status, required this.statusColor, required this.date, required this.ref});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.04),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white.withOpacity(0.08)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(child: Text(title, style: GoogleFonts.outfit(fontSize: 14, fontWeight: FontWeight.w700, color: Colors.white))),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(color: statusColor.withOpacity(0.12), borderRadius: BorderRadius.circular(6)),
                child: Text(status, style: GoogleFonts.outfit(fontSize: 11, fontWeight: FontWeight.w700, color: statusColor)),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              const Icon(Icons.tag_rounded, color: AppColors.textMuted, size: 14),
              const SizedBox(width: 4),
              Text(ref, style: GoogleFonts.outfit(fontSize: 12, color: AppColors.textMuted)),
              const Spacer(),
              const Icon(Icons.calendar_today_outlined, color: AppColors.textMuted, size: 14),
              const SizedBox(width: 4),
              Text(date, style: GoogleFonts.outfit(fontSize: 12, color: AppColors.textMuted)),
            ],
          ),
        ],
      ),
    );
  }
}

class _FactureCard extends StatelessWidget {
  final String ref;
  final String date;
  final String amount;
  final bool paid;
  const _FactureCard({required this.ref, required this.date, required this.amount, required this.paid});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.04),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white.withOpacity(0.08)),
      ),
      child: Row(
        children: [
          Container(
            width: 40, height: 40,
            decoration: BoxDecoration(
              color: (paid ? AppColors.entrepriseGreen : AppColors.technicienAmber).withOpacity(0.12),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(paid ? Icons.check_circle_rounded : Icons.pending_rounded,
                color: paid ? AppColors.entrepriseGreen : AppColors.technicienAmber, size: 20),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(ref, style: GoogleFonts.outfit(fontSize: 14, fontWeight: FontWeight.w700, color: Colors.white)),
                Text(date, style: GoogleFonts.outfit(fontSize: 12, color: AppColors.textMuted)),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(amount, style: GoogleFonts.outfit(fontSize: 15, fontWeight: FontWeight.w800, color: AppColors.accent)),
              Text(paid ? 'Payée' : 'En attente',
                  style: GoogleFonts.outfit(fontSize: 11, fontWeight: FontWeight.w600,
                      color: paid ? AppColors.entrepriseGreen : AppColors.technicienAmber)),
            ],
          ),
        ],
      ),
    );
  }
}

class _ProfileItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  const _ProfileItem({required this.icon, required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.04),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: Colors.white.withOpacity(0.07)),
      ),
      child: Row(
        children: [
          Icon(icon, color: AppColors.textMuted, size: 18),
          const SizedBox(width: 12),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(label, style: GoogleFonts.outfit(fontSize: 11, color: AppColors.textMuted)),
              Text(value, style: GoogleFonts.outfit(fontSize: 14, fontWeight: FontWeight.w600, color: Colors.white)),
            ],
          ),
        ],
      ),
    );
  }
}

class _LogoutButton extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: OutlinedButton.icon(
        onPressed: () async {
          await AuthService().logout();
          if (context.mounted) Navigator.pushNamedAndRemoveUntil(context, '/', (_) => false);
        },
        icon: const Icon(Icons.logout_rounded, color: Colors.redAccent, size: 18),
        label: Text('Se déconnecter', style: GoogleFonts.outfit(fontSize: 14, fontWeight: FontWeight.w700, color: Colors.redAccent)),
        style: OutlinedButton.styleFrom(
          padding: const EdgeInsets.symmetric(vertical: 14),
          side: const BorderSide(color: Colors.redAccent, width: 1),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        ),
      ),
    );
  }
}

class _AddButton extends StatelessWidget {
  final Color color;
  final VoidCallback onTap;
  const _AddButton({required this.color, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: color.withOpacity(0.15),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: color.withOpacity(0.3)),
        ),
        child: Icon(Icons.add_rounded, color: color, size: 20),
      ),
    );
  }
}
