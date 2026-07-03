import 'package:flutter/material.dart';
import '../../core/app_colors.dart';
import '../../core/app_typography.dart';
import '../../core/responsive.dart';

class JrmsDetailsScreen extends StatelessWidget {
  final Map<String, dynamic> data;

  const JrmsDetailsScreen({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    bool isBailed = data['releasetype'] == 'BAILED OUT';
    Color statusColor = isBailed ? AppColors.green : AppColors.gold;

    return Scaffold(
      backgroundColor: AppColors.bg,
      appBar: AppBar(
        backgroundColor: AppColors.panel,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppColors.mist, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          'PRISONER DOSSIER',
          style: TextStyle(
            fontFamily: AppTypography.fontMono,
            fontSize: Responsive.fontSize(12),
            letterSpacing: 2.0,
            color: AppColors.mist,
          ),
        ),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1.0),
          child: Container(color: AppColors.line, height: 1.0),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Top Header Dossier Info
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          data['prisonername']?.toString().toUpperCase() ?? 'UNKNOWN',
                          style: TextStyle(
                            fontFamily: AppTypography.fontCondensed,
                            fontSize: Responsive.fontSize(24),
                            fontWeight: FontWeight.bold,
                            color: AppColors.white,
                            letterSpacing: 0.5,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'PID: ${data['pidno']}  |  TYPE: ${data['prisonertype']}',
                          style: TextStyle(
                            fontFamily: AppTypography.fontMono,
                            fontSize: Responsive.fontSize(11),
                            color: AppColors.mist,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      border: Border.all(color: statusColor, width: 1.5),
                      borderRadius: BorderRadius.circular(2),
                    ),
                    child: Text(
                      data['releasetype']?.toString().toUpperCase() ?? 'RELEASED',
                      style: TextStyle(
                        fontFamily: AppTypography.fontMono,
                        fontSize: Responsive.fontSize(10),
                        fontWeight: FontWeight.bold,
                        color: statusColor,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),
              
              _buildSectionHeader('DEMOGRAPHICS'),
              Container(
                decoration: BoxDecoration(
                  border: Border.all(color: AppColors.line),
                  color: AppColors.panel,
                ),
                child: Column(
                  children: [
                    _buildDataRow('Father Name', data['fathername']?.toString() ?? '-'),
                    _buildDivider(),
                    _buildDataRow('Age / Gender', '${data['age']} / ${data['gender']}'),
                    _buildDivider(),
                    _buildDataRow('Religion', data['religion']?.toString() ?? '-'),
                    _buildDivider(),
                    _buildDataRow('Occupation', data['occupationname']?.toString() ?? '-'),
                    _buildDivider(),
                    _buildDataRow('Address', (data['permanentaddress']?.toString() ?? '-').replaceAll('\n', ', ')),
                  ],
                ),
              ),
              const SizedBox(height: 24),

              _buildSectionHeader('INCARCERATION DETAILS'),
              Container(
                decoration: BoxDecoration(
                  border: Border.all(color: AppColors.line),
                  color: AppColors.panel,
                ),
                child: Column(
                  children: [
                    _buildDataRow('Prison', data['jailname']?.toString() ?? '-'),
                    _buildDivider(),
                    _buildDataRow('Tendency', data['tendencytype']?.toString() ?? '-'),
                    _buildDivider(),
                    _buildDataRow('Admission Date', data['admissiondate']?.toString() ?? '-'),
                    _buildDivider(),
                    _buildDataRow('Release Date', data['releasedate']?.toString() ?? '-', valueColor: AppColors.goldSoft),
                  ],
                ),
              ),
              const SizedBox(height: 24),

              if (data['casedetails'] is List && (data['casedetails'] as List).isNotEmpty) ...[
                _buildSectionHeader('CASE HISTORY'),
                ...List.generate(
                  (data['casedetails'] as List).length,
                  (index) => _buildCaseItem((data['casedetails'] as List)[index]),
                ),
                const SizedBox(height: 24),
              ],

              if (data['visitordetails'] is List && (data['visitordetails'] as List).isNotEmpty) ...[
                _buildSectionHeader('VISITOR LOG'),
                ...List.generate(
                  (data['visitordetails'] as List).length,
                  (index) => _buildVisitorItem((data['visitordetails'] as List)[index]),
                ),
                const SizedBox(height: 24),
              ],
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Text(
        title,
        style: TextStyle(
          fontFamily: AppTypography.fontMono,
          fontSize: Responsive.fontSize(10),
          fontWeight: FontWeight.bold,
          letterSpacing: 1.0,
          color: AppColors.cyan,
        ),
      ),
    );
  }

  Widget _buildDivider() {
    return Container(height: 1, color: AppColors.lineSoft);
  }

  Widget _buildDataRow(String label, String value, {Color? valueColor}) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 110,
            child: Text(
              label.toUpperCase(),
              style: TextStyle(
                fontFamily: AppTypography.fontMono,
                fontSize: Responsive.fontSize(9.5),
                color: AppColors.mist,
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: TextStyle(
                fontFamily: AppTypography.fontCondensed,
                fontSize: Responsive.fontSize(14),
                fontWeight: FontWeight.w500,
                color: valueColor ?? AppColors.white,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCaseItem(Map<String, dynamic> caseData) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        border: Border.all(color: AppColors.lineSoft),
        color: AppColors.panel,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'FIR: ${caseData['firno']}',
                style: TextStyle(
                  fontFamily: AppTypography.fontCondensed,
                  fontSize: Responsive.fontSize(15),
                  fontWeight: FontWeight.bold,
                  color: AppColors.white,
                ),
              ),
              Text(
                caseData['firdate']?.toString() ?? '-',
                style: TextStyle(
                  fontFamily: AppTypography.fontMono,
                  fontSize: Responsive.fontSize(10),
                  color: AppColors.mist,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'STATION',
                      style: TextStyle(fontFamily: AppTypography.fontMono, fontSize: Responsive.fontSize(8.5), color: AppColors.mist),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      caseData['policestationname']?.toString() ?? '-',
                      style: TextStyle(fontFamily: AppTypography.fontCondensed, fontSize: Responsive.fontSize(13), color: AppColors.white),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'SECTIONS',
                      style: TextStyle(fontFamily: AppTypography.fontMono, fontSize: Responsive.fontSize(8.5), color: AppColors.mist),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      caseData['actsection']?.toString() ?? '-',
                      style: TextStyle(fontFamily: AppTypography.fontCondensed, fontSize: Responsive.fontSize(13), color: AppColors.white),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'COURT',
                style: TextStyle(fontFamily: AppTypography.fontMono, fontSize: Responsive.fontSize(8.5), color: AppColors.mist),
              ),
              const SizedBox(height: 2),
              Text(
                caseData['courtname']?.toString() ?? '-',
                style: TextStyle(fontFamily: AppTypography.fontCondensed, fontSize: Responsive.fontSize(13), color: AppColors.white),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildVisitorItem(Map<String, dynamic> visitorData) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        border: Border.all(color: AppColors.lineSoft),
        color: AppColors.panel,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            flex: 2,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  visitorData['visitorname']?.toString().toUpperCase() ?? 'VISITOR',
                  style: TextStyle(
                    fontFamily: AppTypography.fontCondensed,
                    fontSize: Responsive.fontSize(14),
                    fontWeight: FontWeight.bold,
                    color: AppColors.white,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  visitorData['relation']?.toString().toUpperCase() ?? '-',
                  style: TextStyle(
                    fontFamily: AppTypography.fontMono,
                    fontSize: Responsive.fontSize(9),
                    color: AppColors.mist,
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            flex: 1,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  visitorData['visitdate']?.toString() ?? '-',
                  style: TextStyle(
                    fontFamily: AppTypography.fontMono,
                    fontSize: Responsive.fontSize(10),
                    color: AppColors.white,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  visitorData['visitstatus']?.toString().toUpperCase() ?? '-',
                  style: TextStyle(
                    fontFamily: AppTypography.fontMono,
                    fontSize: Responsive.fontSize(9),
                    color: visitorData['visitstatus'] == 'Completed' ? AppColors.green : AppColors.gold,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
