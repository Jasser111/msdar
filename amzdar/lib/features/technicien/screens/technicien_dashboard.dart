import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/services/auth_service.dart';
import '../../../shared/widgets/app_bottom_nav.dart';
import '../../../shared/widgets/stat_card.dart';
import '../../../shared/widgets/dark_background.dart';

class TechnicienDashboard extends StatefulWidget {
  const TechnicienDashboard({super.key});

  @override
  State<TechnicienDashboard> createState() => _TechnicienDashboardState();
}

class _TechnicienDashboardState extends State<TechnicienDashboard> {
  int _navIndex = 0;

  final _navItems = const [
    BottomNavItem(label: 'Accueil', icon: Icons.home_outlined, activeIcon: Icons.home_rounded, color: AppColors.technicienAmber),
    BottomNavItem(label: 'Planning', icon: Icons.calendar_month_outlined, activeIcon: Icons.calendar_month_rounded, color: AppColors.technicienAmber),
    BottomNavItem(label: 'Missions', icon: Icons.assignment_outlined, activeIcon: Icons.assignment_rounded, color: AppColors.technicienAmber),
    BottomNavItem(label: 'Rapport', icon: Icons.description_outlined, activeIcon: Icons.description_rounded, color: AppColors.technicienAmber),
    BottomNavItem(label: 'Profil', icon: Icons.person_outline_rounded, activeIcon: Icons.person_rounded, color: AppColors.technicienAmber),
  ];

  Widget _buildPage() {
    switch (_navIndex) {
      case 0: return _TechnicienHomeTab();
      case 1: return _PlanningTab();
      case 2: return _MissionsTab();
      case 3: return _RapportTab();
      case 4: return _TechnicienProfileTab();
      default: return _TechnicienHomeTab();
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

// ─── Home Tab ─────────────────────────────────────────────────────────────────

class _TechnicienHomeTab extends StatelessWidget {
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
                      Text('Bonjour, Technicien 👋',
                          style: GoogleFonts.outfit(fontSize: 22, fontWeight: FontWeight.w800, color: Colors.white)),
                      Text('Votre activité du jour',
                          style: GoogleFonts.outfit(fontSize: 13, color: AppColors.textMuted)),
                    ],
                  ),
                ),
                Container(
                  width: 46, height: 46,
                  decoration: BoxDecoration(
                    color: AppColors.technicienAmber.withOpacity(0.15),
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: AppColors.technicienAmber.withOpacity(0.3)),
                  ),
                  child: const Icon(Icons.construction_rounded, color: AppColors.technicienAmber, size: 24),
                ),
              ],
            ),
            const SizedBox(height: 20),

            // Today's mission highlight
            Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF78350F), Color(0xFF92400E)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: AppColors.technicienAmber.withOpacity(0.3)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Icon(Icons.flash_on_rounded, color: AppColors.technicienAmber, size: 18),
                      const SizedBox(width: 6),
                      Text("Mission du jour", style: GoogleFonts.outfit(fontSize: 12, fontWeight: FontWeight.w700, color: AppColors.technicienAmber)),
                      const Spacer(),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                        decoration: BoxDecoration(
                          color: AppColors.technicienAmber.withOpacity(0.2),
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: Text('En cours', style: GoogleFonts.outfit(fontSize: 11, fontWeight: FontWeight.w700, color: AppColors.technicienAmber)),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Text('Maintenance électrique — Site industriel Ariana',
                      style: GoogleFonts.outfit(fontSize: 16, fontWeight: FontWeight.w700, color: Colors.white)),
                  const SizedBox(height: 6),
                  Row(
                    children: [
                      const Icon(Icons.location_on_rounded, color: Colors.white60, size: 14),
                      const SizedBox(width: 4),
                      Text('Ariana, Zone industrielle — 2 km',
                          style: GoogleFonts.outfit(fontSize: 12, color: Colors.white60)),
                    ],
                  ),
                  const SizedBox(height: 14),
                  Row(
                    children: [
                      _MissionActionBtn(label: 'Navigation GPS', icon: Icons.navigation_rounded, color: AppColors.technicienAmber),
                      const SizedBox(width: 10),
                      _MissionActionBtn(label: 'Rapport final', icon: Icons.edit_note_rounded, color: Colors.white),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),
            GridView.count(
              crossAxisCount: 2,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: 1.3,
              children: const [
                StatCard(label: 'Missions ce mois', value: '8', icon: Icons.assignment_rounded, color: AppColors.technicienAmber),
                StatCard(label: 'Terminées', value: '6', icon: Icons.check_circle_rounded, color: AppColors.entrepriseGreen),
                StatCard(label: 'Km parcourus', value: '142', icon: Icons.route_rounded, color: AppColors.clientBlue),
                StatCard(label: 'Évaluation', value: '4.8★', icon: Icons.star_rounded, color: AppColors.accent),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

// ─── Planning Tab ─────────────────────────────────────────────────────────────

class _PlanningTab extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.all(20),
            child: Text('Mon Planning',
                style: GoogleFonts.outfit(fontSize: 22, fontWeight: FontWeight.w800, color: Colors.white)),
          ),
          // Week selector
          _WeekStrip(),
          const SizedBox(height: 16),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              children: [
                _DayPlanning(
                  day: 'Lundi 06',
                  missions: [
                    _PlanningMission('Maintenance électrique', '08h00 - 12h00', 'Ariana', AppColors.technicienAmber),
                  ],
                ),
                _DayPlanning(
                  day: 'Mardi 07',
                  missions: [
                    _PlanningMission('Installation caméras', '09h00 - 11h00', 'Tunis', AppColors.clientBlue),
                    _PlanningMission('Dépannage alarme', '14h00 - 16h00', 'La Marsa', AppColors.entrepriseGreen),
                  ],
                ),
                _DayPlanning(
                  day: 'Mercredi 08',
                  missions: [],
                ),
                _DayPlanning(
                  day: 'Jeudi 09',
                  missions: [
                    _PlanningMission('Rapport technique', '10h00 - 12h00', 'Bureau', AppColors.primary),
                  ],
                ),
              ],
            ),
          ),
        ],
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
            child: Text('Mes Missions',
                style: GoogleFonts.outfit(fontSize: 22, fontWeight: FontWeight.w800, color: Colors.white)),
          ),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              itemCount: 6,
              itemBuilder: (_, i) {
                final titles = ['Maintenance électrique', 'Installation vidéosurveillance',
                  'Dépannage alarme', 'Contrôle accès', 'Réparation fibre', 'Installation solaire'];
                final statuses = ['En cours', 'Planifiée', 'Terminée', 'Terminée', 'En cours', 'Planifiée'];
                final colors = [AppColors.technicienAmber, AppColors.clientBlue, AppColors.entrepriseGreen,
                  AppColors.entrepriseGreen, AppColors.technicienAmber, AppColors.clientBlue];
                final lieux = ['Ariana', 'Tunis', 'Sousse', 'La Marsa', 'Ben Arous', 'Nabeul'];
                return _TechMissionCard(
                  title: titles[i],
                  status: statuses[i],
                  statusColor: colors[i],
                  lieu: lieux[i],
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

// ─── Rapport Tab ──────────────────────────────────────────────────────────────

class _RapportTab extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Rapport d\'intervention',
                style: GoogleFonts.outfit(fontSize: 22, fontWeight: FontWeight.w800, color: Colors.white)),
            const SizedBox(height: 6),
            Text('Clôturez votre mission avec le rapport final',
                style: GoogleFonts.outfit(fontSize: 13, color: AppColors.textMuted)),
            const SizedBox(height: 20),

            // Mission selector
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: AppColors.technicienAmber.withOpacity(0.08),
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: AppColors.technicienAmber.withOpacity(0.3)),
              ),
              child: Row(
                children: [
                  const Icon(Icons.assignment_rounded, color: AppColors.technicienAmber, size: 20),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text('Maintenance électrique — Ariana',
                        style: GoogleFonts.outfit(fontSize: 13, fontWeight: FontWeight.w600, color: Colors.white)),
                  ),
                  const Icon(Icons.expand_more_rounded, color: AppColors.textMuted, size: 20),
                ],
              ),
            ),
            const SizedBox(height: 20),

            _RapportField(label: 'Travaux réalisés', hint: 'Décrivez les interventions effectuées...', maxLines: 4),
            const SizedBox(height: 14),
            _RapportField(label: 'Observations', hint: 'Anomalies constatées, recommandations...', maxLines: 3),
            const SizedBox(height: 14),

            // Matériel utilisé
            _SectionTitle('Matériel utilisé'),
            const SizedBox(height: 10),
            ...['Câble électrique 2.5mm² — 10m', 'Disjoncteur 16A — x2'].map((m) => _MaterielItem(label: m)),
            const SizedBox(height: 8),
            GestureDetector(
              onTap: () {},
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 12),
                decoration: BoxDecoration(
                  border: Border.all(color: AppColors.technicienAmber.withOpacity(0.3)),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.add_rounded, color: AppColors.technicienAmber, size: 18),
                    const SizedBox(width: 6),
                    Text('Ajouter matériel', style: GoogleFonts.outfit(fontSize: 13, color: AppColors.technicienAmber, fontWeight: FontWeight.w600)),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),

            // Photo upload
            _SectionTitle('Photos'),
            const SizedBox(height: 10),
            Container(
              height: 100,
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.04),
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: Colors.white.withOpacity(0.1), style: BorderStyle.solid),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.camera_alt_rounded, color: AppColors.textMuted, size: 28),
                  const SizedBox(height: 6),
                  Text('Ajouter des photos', style: GoogleFonts.outfit(fontSize: 13, color: AppColors.textMuted)),
                ],
              ),
            ),
            const SizedBox(height: 20),

            // Signature
            _SectionTitle('Signature client'),
            const SizedBox(height: 10),
            Container(
              height: 120,
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.04),
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: Colors.white.withOpacity(0.1)),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.draw_rounded, color: AppColors.textMuted, size: 28),
                  const SizedBox(height: 6),
                  Text('Zone de signature', style: GoogleFonts.outfit(fontSize: 13, color: AppColors.textMuted)),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // Submit
            SizedBox(
              width: double.infinity,
              height: 52,
              child: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: const LinearGradient(colors: [AppColors.technicienAmber, AppColors.technicienAmberDark]),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: ElevatedButton.icon(
                  onPressed: () {},
                  icon: const Icon(Icons.send_rounded, color: Colors.white, size: 18),
                  label: Text('Clôturer et envoyer le rapport',
                      style: GoogleFonts.outfit(fontSize: 14, fontWeight: FontWeight.w700, color: Colors.white)),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.transparent,
                    shadowColor: Colors.transparent,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ─── Technicien Profile Tab ───────────────────────────────────────────────────

class _TechnicienProfileTab extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final skills = ['Électricité', 'Incendie', 'Anti-intrusion', 'Automatisme'];
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const SizedBox(height: 12),
            Stack(
              alignment: Alignment.center,
              children: [
                Container(
                  width: 90, height: 90,
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(colors: [AppColors.technicienAmber, AppColors.technicienAmberDark]),
                    shape: BoxShape.circle,
                  ),
                ),
                const Icon(Icons.construction_rounded, color: Colors.white, size: 44),
              ],
            ),
            const SizedBox(height: 14),
            Text('Mohamed Trabelsi',
                style: GoogleFonts.outfit(fontSize: 20, fontWeight: FontWeight.w800, color: Colors.white)),
            const SizedBox(height: 4),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
              decoration: BoxDecoration(
                color: AppColors.technicienAmber.withOpacity(0.15),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text('TECHNICIEN', style: GoogleFonts.outfit(fontSize: 12, fontWeight: FontWeight.w700, color: AppColors.technicienAmber)),
            ),
            const SizedBox(height: 20),
            // Skills
            _SectionTitle('Compétences'),
            const SizedBox(height: 10),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: skills.map((s) => Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: AppColors.technicienAmber.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: AppColors.technicienAmber.withOpacity(0.3)),
                ),
                child: Text(s, style: GoogleFonts.outfit(fontSize: 12, fontWeight: FontWeight.w600, color: AppColors.technicienAmber)),
              )).toList(),
            ),
            const SizedBox(height: 20),
            _ProfileItem(icon: Icons.email_outlined, label: 'Email', value: 'trabelsi@amzdar.tn'),
            _ProfileItem(icon: Icons.phone_outlined, label: 'Téléphone', value: '+216 22 XXX XXX'),
            _ProfileItem(icon: Icons.location_city_rounded, label: 'Ville', value: 'Tunis'),
            _ProfileItem(icon: Icons.business_outlined, label: 'Entreprise', value: 'Amzdar SARL'),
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

class _MissionActionBtn extends StatelessWidget {
  final String label;
  final IconData icon;
  final Color color;
  const _MissionActionBtn({required this.label, required this.icon, required this.color});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 10),
        decoration: BoxDecoration(
          color: color.withOpacity(0.2),
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: color.withOpacity(0.4)),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: color, size: 16),
            const SizedBox(width: 6),
            Text(label, style: GoogleFonts.outfit(fontSize: 12, fontWeight: FontWeight.w700, color: color)),
          ],
        ),
      ),
    );
  }
}

class _WeekStrip extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final days = ['Lun', 'Mar', 'Mer', 'Jeu', 'Ven', 'Sam', 'Dim'];
    final nums = ['06', '07', '08', '09', '10', '11', '12'];
    return SizedBox(
      height: 72,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: 7,
        itemBuilder: (_, i) {
          final active = i == 0;
          return Container(
            width: 46,
            margin: const EdgeInsets.only(right: 8),
            decoration: BoxDecoration(
              color: active ? AppColors.technicienAmber : Colors.white.withOpacity(0.05),
              borderRadius: BorderRadius.circular(14),
              border: Border.all(
                color: active ? AppColors.technicienAmber : Colors.white.withOpacity(0.08),
              ),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(days[i], style: GoogleFonts.outfit(fontSize: 11, fontWeight: FontWeight.w600,
                    color: active ? Colors.black : AppColors.textMuted)),
                const SizedBox(height: 2),
                Text(nums[i], style: GoogleFonts.outfit(fontSize: 15, fontWeight: FontWeight.w800,
                    color: active ? Colors.black : Colors.white)),
              ],
            ),
          );
        },
      ),
    );
  }
}

class _DayPlanning extends StatelessWidget {
  final String day;
  final List<_PlanningMission> missions;
  const _DayPlanning({required this.day, required this.missions});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(bottom: 8, top: 4),
          child: Text(day, style: GoogleFonts.outfit(fontSize: 13, fontWeight: FontWeight.w700, color: AppColors.textSecondary)),
        ),
        if (missions.isEmpty)
          Container(
            padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
            margin: const EdgeInsets.only(bottom: 12),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.03),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.white.withOpacity(0.06)),
            ),
            child: Text('Aucune mission', style: GoogleFonts.outfit(fontSize: 12, color: AppColors.textMuted)),
          )
        else
          ...missions.map((m) => _PlanningCard(mission: m)),
        const SizedBox(height: 4),
      ],
    );
  }
}

class _PlanningMission {
  final String title, time, lieu;
  final Color color;
  const _PlanningMission(this.title, this.time, this.lieu, this.color);
}

class _PlanningCard extends StatelessWidget {
  final _PlanningMission mission;
  const _PlanningCard({required this.mission});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: mission.color.withOpacity(0.08),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: mission.color.withOpacity(0.25)),
      ),
      child: Row(
        children: [
          Container(width: 4, height: 40, decoration: BoxDecoration(color: mission.color, borderRadius: BorderRadius.circular(4))),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(mission.title, style: GoogleFonts.outfit(fontSize: 13, fontWeight: FontWeight.w700, color: Colors.white)),
                const SizedBox(height: 2),
                Row(
                  children: [
                    Icon(Icons.schedule_rounded, size: 12, color: mission.color),
                    const SizedBox(width: 4),
                    Text(mission.time, style: GoogleFonts.outfit(fontSize: 11, color: mission.color)),
                    const SizedBox(width: 10),
                    const Icon(Icons.location_on_rounded, size: 12, color: AppColors.textMuted),
                    const SizedBox(width: 4),
                    Text(mission.lieu, style: GoogleFonts.outfit(fontSize: 11, color: AppColors.textMuted)),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _TechMissionCard extends StatelessWidget {
  final String title, status, lieu, date, ref;
  final Color statusColor;
  const _TechMissionCard({required this.title, required this.status, required this.statusColor,
    required this.lieu, required this.date, required this.ref});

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
              const Icon(Icons.location_on_rounded, color: AppColors.textMuted, size: 13),
              const SizedBox(width: 4),
              Text(lieu, style: GoogleFonts.outfit(fontSize: 12, color: AppColors.textMuted)),
              const Spacer(),
              const Icon(Icons.calendar_today_outlined, color: AppColors.textMuted, size: 13),
              const SizedBox(width: 4),
              Text(date, style: GoogleFonts.outfit(fontSize: 12, color: AppColors.textMuted)),
            ],
          ),
        ],
      ),
    );
  }
}

class _RapportField extends StatelessWidget {
  final String label, hint;
  final int maxLines;
  const _RapportField({required this.label, required this.hint, required this.maxLines});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: GoogleFonts.outfit(fontSize: 13, fontWeight: FontWeight.w600, color: AppColors.textSecondary)),
        const SizedBox(height: 6),
        TextFormField(
          maxLines: maxLines,
          style: GoogleFonts.outfit(color: Colors.white, fontSize: 14),
          decoration: InputDecoration(hintText: hint, alignLabelWithHint: true),
        ),
      ],
    );
  }
}

class _MaterielItem extends StatelessWidget {
  final String label;
  const _MaterielItem({required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.04),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.white.withOpacity(0.07)),
      ),
      child: Row(
        children: [
          const Icon(Icons.build_rounded, color: AppColors.technicienAmber, size: 16),
          const SizedBox(width: 10),
          Expanded(child: Text(label, style: GoogleFonts.outfit(fontSize: 13, color: Colors.white))),
          const Icon(Icons.close_rounded, color: AppColors.textMuted, size: 16),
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

class _TextSecondary {
  static const color = AppColors.textSecondary;
}
