import 'package:flutter/material.dart';
import '../core/app_colors.dart';
import '../core/app_typography.dart';
import '../core/responsive.dart';
import '../widgets/eyebrow_text.dart';
import '../widgets/tag_widget.dart';
import '../widgets/row_item.dart';
import '../widgets/custom_card.dart';

class CCTNSScreen extends StatefulWidget {
  const CCTNSScreen({super.key});

  @override
  State<CCTNSScreen> createState() => _CCTNSScreenState();
}

class _CCTNSScreenState extends State<CCTNSScreen> {
  final TextEditingController _searchController = TextEditingController();
  Map<String, dynamic>? _result;
  bool _hasSearched = false;

  final List<Map<String, dynamic>> persons = [
    {
      'id': 'CR-TG-2214',
      'name': 'Demo Offender A',
      'age': 34,
      'addr': 'Begumpet, HYD',
      'flags': ['HISTORY SHEETER'],
      'cases': 4,
      'mo': 'Chain snatching · two-wheeler · pillion grab',
      'seen': 'SR Nagar, 4d ago',
      'risk': 72
    },
    {
      'id': 'CR-TG-0871',
      'name': 'Demo Offender C',
      'age': 41,
      'addr': 'Warangal',
      'flags': ['WANTED · NBW'],
      'cases': 7,
      'mo': 'House break-in (day) · rear entry · gold targets',
      'seen': 'Unknown',
      'risk': 91
    },
    {
      'id': 'CR-TG-1042',
      'name': 'Demo Person B',
      'age': 27,
      'addr': 'Karimnagar',
      'flags': [],
      'cases': 0,
      'mo': '—',
      'seen': '—',
      'risk': 4
    }
  ];

  void _search() {
    String q = _searchController.text.toLowerCase();
    Map<String, dynamic>? hit;
    for (var p in persons) {
      if (p['name'].toString().toLowerCase().contains(q) ||
          p['id'].toString().toLowerCase().contains(q)) {
        hit = p;
        break;
      }
    }
    setState(() {
      _hasSearched = true;
      _result = (q.isNotEmpty && hit != null) ? hit : null;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(18),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildBackButton(context),
              const EyebrowText('CCTNS · ICJS · NCRB federated search', color: AppColors.blue),
              _buildTitle('CCTNS Search'),
              
              Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _searchController,
                      style: TextStyle(
                        fontFamily: AppTypography.fontMono,
                        fontSize: Responsive.fontSize(13),
                        color: AppColors.white,
                      ),
                      decoration: InputDecoration(
                        hintText: "Name / CR ID… try 'Offender'",
                        hintStyle: TextStyle(color: AppColors.mist),
                        filled: true,
                        fillColor: AppColors.bg,
                        contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(7),
                          borderSide: const BorderSide(color: AppColors.line),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(7),
                          borderSide: const BorderSide(color: AppColors.gold, width: 2),
                        ),
                      ),
                      onSubmitted: (_) => _search(),
                    ),
                  ),
                  const SizedBox(width: 7),
                  ElevatedButton(
                    onPressed: _search,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.gold,
                      foregroundColor: const Color(0xFF081120),
                      padding: const EdgeInsets.symmetric(vertical: 7, horizontal: 11),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(7)),
                    ),
                    child: const Text('🔍'),
                  ),
                ],
              ),
              const SizedBox(height: 9),
              Wrap(
                spacing: 7,
                runSpacing: 7,
                children: [
                  TagWidget.mist('FIR'),
                  TagWidget.mist('Person'),
                  TagWidget.mist('Property'),
                  TagWidget.mist('Vehicle'),
                  TagWidget.mist('Missing'),
                ],
              ),
              const SizedBox(height: 13),
              _buildBody(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildBody() {
    if (!_hasSearched) return const SizedBox.shrink();

    if (_result == null) {
      return CustomCard(
        child: Text(
          'No demo record. Try "Offender A" or "Offender C".',
          style: TextStyle(fontSize: Responsive.fontSize(12.5), color: AppColors.mist),
        ),
      );
    }

    var r = _result!;
    List flags = r['flags'] as List;
    bool hasFlags = flags.isNotEmpty;
    int risk = r['risk'] as int;

    return CustomCard(
      borderColor: hasFlags ? AppColors.red : AppColors.green,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 52,
                height: 60,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                  gradient: const LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [AppColors.panel2, AppColors.bg],
                  ),
                  border: Border.all(color: AppColors.line),
                ),
                child: Center(
                  child: Text('👤', style: TextStyle(fontSize: Responsive.fontSize(22))),
                ),
              ),
              const SizedBox(width: 11),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      r['name'],
                      style: TextStyle(
                        fontFamily: AppTypography.fontCondensed,
                        fontSize: Responsive.fontSize(16.5),
                        fontWeight: FontWeight.w700,
                        color: AppColors.white,
                      ),
                    ),
                    Text(
                      '${r['id']} · Age ${r['age']} · ${r['addr']}',
                      style: TextStyle(
                        fontFamily: AppTypography.fontMono,
                        fontSize: Responsive.fontSize(9.5),
                        color: AppColors.mist,
                      ),
                    ),
                    const SizedBox(height: 5),
                    if (hasFlags)
                      Wrap(
                        spacing: 4,
                        children: flags.map((f) => TagWidget.red('⚠ $f')).toList(),
                      )
                    else
                      TagWidget.green('✓ NO FLAGS'),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          RowItem(keyText: 'LINKED CASES', valueText: r['cases'].toString()),
          RowItem(keyText: 'MODUS OPERANDI', valueText: r['mo']),
          RowItem(keyText: 'LAST SIGHTING', valueText: r['seen']),
          RowItem(
            keyText: 'AI RISK SCORE',
            valueText: '$risk/100',
            valueColor: risk > 60 ? AppColors.redSoft : AppColors.green,
          ),
          const SizedBox(height: 10),
          Wrap(
            spacing: 7,
            children: [
              OutlinedButton(
                onPressed: () {}, // Navigate to FRS
                style: OutlinedButton.styleFrom(
                  side: const BorderSide(color: AppColors.cyan),
                  foregroundColor: AppColors.cyan,
                  padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 7),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(7)),
                ),
                child: Text('RUN FRS MATCH', style: _btnStyle()),
              ),
              ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.transparent,
                  foregroundColor: AppColors.blue,
                  side: const BorderSide(color: AppColors.blue),
                  padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 7),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(7)),
                ),
                child: Text('FULL DOSSIER', style: _btnStyle()),
              ),
            ],
          ),
        ],
      ),
    );
  }

  TextStyle _btnStyle() => TextStyle(
        fontFamily: AppTypography.fontCondensed,
        fontWeight: FontWeight.w700,
        fontSize: Responsive.fontSize(11.5),
      );

  Widget _buildBackButton(BuildContext context) {
    return InkWell(
      onTap: () => Navigator.pop(context),
      child: Padding(
        padding: const EdgeInsets.only(bottom: 8),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.chevron_left, color: AppColors.mist, size: 16),
            const SizedBox(width: 4),
            Text(
              'COMMAND DECK',
              style: TextStyle(
                fontFamily: AppTypography.fontMono,
                fontSize: Responsive.fontSize(11),
                color: AppColors.mist,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(top: 3, bottom: 12),
      child: Text(
        title,
        style: TextStyle(
          fontFamily: AppTypography.fontCondensed,
          fontSize: Responsive.fontSize(23),
          fontWeight: FontWeight.w700,
          color: AppColors.white,
          letterSpacing: 0.2,
        ),
      ),
    );
  }
}
