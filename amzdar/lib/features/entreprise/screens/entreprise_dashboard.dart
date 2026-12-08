import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/services/auth_service.dart';
import '../../../shared/widgets/app_bottom_nav.dart';
import '../../../shared/widgets/stat_card.dart';
import '../../../shared/widgets/dark_background.dart';

class EntrepriseDashboard extends StatefulWidget {
  const EntrepriseDashboard({super.key});

  @override
  State<EntrepriseDashboard> createState() => _EntrepriseDashboardState();
}

class _EntrepriseDashboardState extends State<EntrepriseDashboard> {
  int _navIndex = 0;

  final _navItems = const [
    BottomNavItem(label: 'Accueil', icon: Icons.dashboard_outlined, activeIcon: Icons.dashboard_rounded, color: AppColors.entrepriseGreen),
    BottomNavItem(label: 'Missions', icon: Icons.assignment_outlined, activeIcon: Icons.assignment_rounded, color: AppColors.entrepriseGreen),
    BottomNavItem(label: 'Employés', icon: Icons.group_outlined, activeIcon: Icons.group_rounded, color: AppColors.entrepriseGreen),
    BottomNavItem(label: 'Commercial', icon: Icons.attach_money_rounded, activeIcon: Icons.attach_money_rounded, color: AppColors.entrepriseGreen),
    BottomNavItem(label: 'Profil', icon: Icons.business_outlined, activeIcon: Icons.business_rounded, color: AppColors.entrepriseGreen),
  ];

  Widget _buildPage() {
    switch (_navIndex) {
      case 0: return _EntrepriseHomeTab();
      case 1: return _MissionsTab();
      case 2: return _EmployesTab();
      case 3: return _CommercialTab();
      case 4: return _EntrepriseProfileTab();
      default: return _EntrepriseHomeTab();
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

class _EntrepriseHomeTab extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Tableau de bord',
                          style: GoogleFonts.outfit(fontSize: 24, fontWeight: FontWeight.w800, color: Colors.white)),
                      Text('Vue consolidée de vos opérations',
                          style: GoogleFonts.outfit(fontSize: 13, color: AppColors.textMuted)),
                    ],
                  ),
                ),
                Container(
                  width: 46, height: 46,
                  decoration: BoxDecoration(
                    color: AppColors.entrepriseGreen.withOpacity(0.15),
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: AppColors.entrepriseGreen.withOpacity(0.3)),
                  ),
                  child: const Icon(Icons.business_rounded, color: AppColors.entrepriseGreen, size: 24),
                ),
              ],
            ),
            const SizedBox(height: 24),

            // KPI cards
            GridView.count(
              crossAxisCount: 2,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: 1.3,
              children: const [
                StatCard(label: 'Missions actives', value: '24', icon: Icons.assignment_rounded, color: AppColors.entrepriseGreen, trend: '+4'),
                StatCard(label: 'Techniciens', value: '18', icon: Icons.construction_rounded, color: AppColors.technicienAmber),
                StatCard(label: 'Clients', value: '47', icon: Icons.people_rounded, color: AppColors.clientBlue),
                StatCard(label: 'CA ce mois', value: '68K', icon: Icons.trending_up_rounded, color: AppColors.accent),
              ],
            ),
            const SizedBox(height: 24),

            // SLA bar
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [AppColors.primary.withOpacity(0.2), AppColors.entrepriseGreen.withOpacity(0.1)],
                ),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: AppColors.entrepriseGreen.withOpacity(0.3)),
              ),
              child: Row(
                children: [
                  const Icon(Icons.verified_rounded, color: AppColors.entrepriseGreen, size: 28),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('SLA Disponibilité', style: GoogleFonts.outfit(fontSize: 12, color: AppColors.textMuted)),
                        Text('99.5%', style: GoogleFonts.outfit(fontSize: 24, fontWeight: FontWeight.w800, color: Colors.white)),
                        const SizedBox(height: 6),
                        ClipRRect(
                          borderRadius: BorderRadius.circular(4),
                          child: LinearProgressIndicator(
                            value: 0.995,
                            backgroundColor: Colors.white.withOpacity(0.1),
                            valueColor: const AlwaysStoppedAnimation(AppColors.entrepriseGreen),
                            minHeight: 6,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            _SectionTitle('Missions récentes'),
            const SizedBox(height: 12),
            ...[
              ('Maintenance préventive - Client A', 'En cours', AppColors.technicienAmber),
              ('Installation système incendie', 'Planifiée', AppColors.clientBlue),
              ('Dépannage vidéosurveillance', 'Terminée', AppColors.entrepriseGreen),
            ].map((e) => _MissionRow(title: e.$1, status: e.$2, color: e.$3)),
          ],
        ),
      ),
    );
  }
}

// ─── Missions Tab ─────────────────────────────────────────────────────────────

class _MissionsTab extends StatelessWidget {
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
                Expanded(child: Text('Gestion des Missions',
                    style: GoogleFonts.outfit(fontSize: 20, fontWeight: FontWeight.w800, color: Colors.white))),
                _AddButton(color: AppColors.entrepriseGreen),
              ],
            ),
          ),
          // Filter tabs
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: ['Toutes', 'En cours', 'Planifiées', 'Terminées', 'En attente']
                    .asMap()
                    .entries
                    .map((e) => _FilterChip(label: e.value, active: e.key == 0))
                    .toList(),
              ),
            ),
          ),
          const SizedBox(height: 12),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              itemCount: 8,
              itemBuilder: (_, i) {
                final statuses = ['En cours', 'Planifiée', 'Terminée', 'En attente', 'En cours', 'Planifiée', 'Terminée', 'En cours'];
                final colors = [AppColors.technicienAmber, AppColors.clientBlue, AppColors.entrepriseGreen,
                  AppColors.textMuted, AppColors.technicienAmber, AppColors.clientBlue, AppColors.entrepriseGreen, AppColors.technicienAmber];
                return _MissionDetailCard(
                  title: 'Mission intervention #${i + 1}',
                  client: 'Client ${i + 1}',
                  technicien: 'Technicien ${(i % 3) + 1}',
                  status: statuses[i],
                  statusColor: colors[i],
                  date: '${(i + 1) * 3}/10/2026',
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

// ─── Employés Tab ─────────────────────────────────────────────────────────────

class _EmployesTab extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final names = ['Mohamed Trabelsi', 'Sami Ben Salah', 'Rania Mansour', 'Karim Ayari', 'Ines Zouari'];
    final specs = ['Électricité', 'Incendie', 'Vidéosurveillance', 'IT & Fibre', 'Automatisme'];
    final actives = [true, true, false, true, true];

    return SafeArea(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.all(20),
            child: Row(
              children: [
                Expanded(child: Text('Équipe & Techniciens',
                    style: GoogleFonts.outfit(fontSize: 20, fontWeight: FontWeight.w800, color: Colors.white))),
                _AddButton(color: AppColors.technicienAmber),
              ],
            ),
          ),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              itemCount: names.length,
              itemBuilder: (_, i) => _TechnicienCard(
                name: names[i],
                specialite: specs[i],
                active: actives[i],
                missions: (i + 1) * 2,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ─── Commercial Tab ───────────────────────────────────────────────────────────

class _CommercialTab extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Gestion Commerciale',
                style: GoogleFonts.outfit(fontSize: 20, fontWeight: FontWeight.w800, color: Colors.white)),
            const SizedBox(height: 20),
            // Revenue card
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [AppColors.primary, AppColors.entrepriseGreen],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Chiffre d\'affaires', style: GoogleFonts.outfit(fontSize: 13, color: Colors.white70)),
                  const SizedBox(height: 6),
                  Text('68 400 DT', style: GoogleFonts.outfit(fontSize: 32, fontWeight: FontWeight.w900, color: Colors.white)),
                  Text('Octobre 2026', style: GoogleFonts.outfit(fontSize: 12, color: Colors.white60)),
                ],
              ),
            ),
            const SizedBox(height: 20),
            Row(
              children: [
                Expanded(child: _CommercialKpi(label: 'Devis envoyés', value: '14', icon: Icons.description_rounded)),
                const SizedBox(width: 12),
                Expanded(child: _CommercialKpi(label: 'Factures émises', value: '11', icon: Icons.receipt_rounded)),
              ],
            ),
            const SizedBox(height: 20),
            _SectionTitle('Devis récents'),
            const SizedBox(height: 12),
            ...List.generate(4, (i) => _DevisCard(
              ref: 'DEV-2026-00${i + 1}',
              client: 'Client ${i + 1}',
              amount: '${(i + 1) * 1200} DT',
              status: i == 0 ? 'En attente' : i == 1 ? 'Accepté' : i == 2 ? 'Refusé' : 'Accepté',
              statusColor: i == 0 ? AppColors.technicienAmber : i == 2 ? Colors.redAccent : AppColors.entrepriseGreen,
            )),
          ],
        ),
      ),
    );
  }
}

// ─── Entreprise Profile Tab ───────────────────────────────────────────────────

class _EntrepriseProfileTab extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const SizedBox(height: 12),
            Container(
              width: 90, height: 90,
              decoration: BoxDecoration(
                gradient: const LinearGradient(colors: [AppColors.primary, AppColors.entrepriseGreen]),
                borderRadius: BorderRadius.circular(22),
              ),
              child: const Icon(Icons.business_rounded, color: Colors.white, size: 44),
            ),
            const SizedBox(height: 16),
            Text('Amzdar SARL', style: GoogleFonts.outfit(fontSize: 20, fontWeight: FontWeight.w800, color: Colors.white)),
            const SizedBox(height: 4),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
              decoration: BoxDecoration(
                color: AppColors.entrepriseGreen.withOpacity(0.15),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text('ENTREPRISE', style: GoogleFonts.outfit(fontSize: 12, fontWeight: FontWeight.w700, color: AppColors.entrepriseGreen)),
            ),
            const SizedBox(height: 24),
            _ProfileItem(icon: Icons.badge_rounded, label: 'Matricule fiscal', value: '1234567/A/B/C'),
            _ProfileItem(icon: Icons.category_rounded, label: "Secteur d'activité", value: 'Multi-Services'),
            _ProfileItem(icon: Icons.location_on_outlined, label: 'Adresse du siège', value: 'Tunis, Tunisie'),
            _ProfileItem(icon: Icons.phone_outlined, label: 'Téléphone', value: '+216 71 XXX XXX'),
            const SizedBox(height: 20),
            _LogoutButton(),
          ],
        ),
      ),
    );
  }
}

// ─── Reusable sub-widgets ─────────────────────────────────────────────────────

class _SectionTitle extends StatelessWidget {
  final String title;
  const _SectionTitle(this.title);
  @override
  Widget build(BuildContext context) =>
      Text(title, style: GoogleFonts.outfit(fontSize: 16, fontWeight: FontWeight.w700, color: Colors.white));
}

class _MissionRow extends StatelessWidget {
  final String title, status;
  final Color color;
  const _MissionRow({required this.title, required this.status, required this.color});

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
          Expanded(child: Text(title, style: GoogleFonts.outfit(fontSize: 13, fontWeight: FontWeight.w600, color: Colors.white))),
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

class _MissionDetailCard extends StatelessWidget {
  final String title, client, technicien, status, date;
  final Color statusColor;
  const _MissionDetailCard({required this.title, required this.client, required this.technicien,
    required this.status, required this.statusColor, required this.date});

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
              _InfoChip(icon: Icons.person_rounded, text: client),
              const SizedBox(width: 12),
              _InfoChip(icon: Icons.construction_rounded, text: technicien),
              const Spacer(),
              _InfoChip(icon: Icons.calendar_today_outlined, text: date),
            ],
          ),
        ],
      ),
    );
  }
}

class _InfoChip extends StatelessWidget {
  final IconData icon;
  final String text;
  const _InfoChip({required this.icon, required this.text});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, color: AppColors.textMuted, size: 13),
        const SizedBox(width: 4),
        Text(text, style: GoogleFonts.outfit(fontSize: 11, color: AppColors.textMuted)),
      ],
    );
  }
}

class _TechnicienCard extends StatelessWidget {
  final String name, specialite;
  final bool active;
  final int missions;
  const _TechnicienCard({required this.name, required this.specialite, required this.active, required this.missions});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.04),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white.withOpacity(0.08)),
      ),
      child: Row(
        children: [
          Container(
            width: 44, height: 44,
            decoration: BoxDecoration(
              gradient: const LinearGradient(colors: [AppColors.technicienAmber, AppColors.technicienAmberDark]),
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(Icons.construction_rounded, color: Colors.white, size: 22),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(name, style: GoogleFonts.outfit(fontSize: 14, fontWeight: FontWeight.w700, color: Colors.white)),
                Text(specialite, style: GoogleFonts.outfit(fontSize: 12, color: AppColors.textMuted)),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  color: (active ? AppColors.entrepriseGreen : AppColors.textMuted).withOpacity(0.12),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Text(active ? 'Actif' : 'Inactif',
                    style: GoogleFonts.outfit(fontSize: 11, fontWeight: FontWeight.w700,
                        color: active ? AppColors.entrepriseGreen : AppColors.textMuted)),
              ),
              const SizedBox(height: 4),
              Text('$missions missions', style: GoogleFonts.outfit(fontSize: 11, color: AppColors.textMuted)),
            ],
          ),
        ],
      ),
    );
  }
}

class _FilterChip extends StatelessWidget {
  final String label;
  final bool active;
  const _FilterChip({required this.label, required this.active});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(right: 8),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
      decoration: BoxDecoration(
        color: active ? AppColors.entrepriseGreen.withOpacity(0.15) : Colors.white.withOpacity(0.05),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: active ? AppColors.entrepriseGreen.withOpacity(0.4) : Colors.white.withOpacity(0.08)),
      ),
      child: Text(label,
          style: GoogleFonts.outfit(
            fontSize: 12,
            fontWeight: FontWeight.w600,
            color: active ? AppColors.entrepriseGreen : AppColors.textMuted,
          )),
    );
  }
}

class _CommercialKpi extends StatelessWidget {
  final String label, value;
  final IconData icon;
  const _CommercialKpi({required this.label, required this.value, required this.icon});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.04),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: Colors.white.withOpacity(0.08)),
      ),
      child: Row(
        children: [
          Icon(icon, color: AppColors.accent, size: 22),
          const SizedBox(width: 10),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(value, style: GoogleFonts.outfit(fontSize: 20, fontWeight: FontWeight.w800, color: Colors.white)),
              Text(label, style: GoogleFonts.outfit(fontSize: 11, color: AppColors.textMuted)),
            ],
          ),
        ],
      ),
    );
  }
}

class _DevisCard extends StatelessWidget {
  final String ref, client, amount, status;
  final Color statusColor;
  const _DevisCard({required this.ref, required this.client, required this.amount, required this.status, required this.statusColor});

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
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(ref, style: GoogleFonts.outfit(fontSize: 13, fontWeight: FontWeight.w700, color: Colors.white)),
                Text(client, style: GoogleFonts.outfit(fontSize: 11, color: AppColors.textMuted)),
              ],
            ),
          ),
          Text(amount, style: GoogleFonts.outfit(fontSize: 14, fontWeight: FontWeight.w800, color: AppColors.accent)),
          const SizedBox(width: 10),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
            decoration: BoxDecoration(color: statusColor.withOpacity(0.12), borderRadius: BorderRadius.circular(6)),
            child: Text(status, style: GoogleFonts.outfit(fontSize: 11, fontWeight: FontWeight.w700, color: statusColor)),
          ),
        ],
      ),
    );
  }
}

class _ProfileItem extends StatelessWidget {
  final IconData icon;
  final String label, value;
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
          side: const BorderSide(color: Colors.redAccent),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        ),
      ),
    );
  }
}

class _AddButton extends StatelessWidget {
  final Color color;
  const _AddButton({required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: color.withOpacity(0.15),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.withOpacity(0.3)),
      ),
      child: Icon(Icons.add_rounded, color: color, size: 20),
    );
  }
}
