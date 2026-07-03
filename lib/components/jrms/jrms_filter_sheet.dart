import 'package:flutter/material.dart';
import '../../core/app_colors.dart';
import '../../core/app_typography.dart';
import '../../core/responsive.dart';

class JrmsFilterSheet extends StatefulWidget {
  final List<String> releaseTypes;
  final List<String> prisonerTypes;
  final List<String> tendencies;
  final List<String> genders;
  
  final String initialRelease;
  final String initialPrisoner;
  final String initialTendency;
  final String initialGender;

  final Function(String release, String prisoner, String tendency, String gender) onApply;

  const JrmsFilterSheet({
    super.key,
    required this.releaseTypes,
    required this.prisonerTypes,
    required this.tendencies,
    required this.genders,
    required this.initialRelease,
    required this.initialPrisoner,
    required this.initialTendency,
    required this.initialGender,
    required this.onApply,
  });

  @override
  State<JrmsFilterSheet> createState() => _JrmsFilterSheetState();
}

class _JrmsFilterSheetState extends State<JrmsFilterSheet> {
  late String _tempRelease;
  late String _tempPrisoner;
  late String _tempTendency;
  late String _tempGender;

  @override
  void initState() {
    super.initState();
    _tempRelease = widget.initialRelease;
    _tempPrisoner = widget.initialPrisoner;
    _tempTendency = widget.initialTendency;
    _tempGender = widget.initialGender;
  }

  Widget _buildDropdown(String label, List<String> options, String value, ValueChanged<String?> onChanged) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(fontFamily: AppTypography.fontMono, fontSize: Responsive.fontSize(9), color: AppColors.mist, letterSpacing: 1.0),
        ),
        const SizedBox(height: 6),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          decoration: BoxDecoration(
            color: AppColors.bg,
            border: Border.all(color: AppColors.line),
            borderRadius: BorderRadius.circular(4),
          ),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<String>(
              value: value,
              isExpanded: true,
              dropdownColor: AppColors.panel2,
              icon: const Icon(Icons.arrow_drop_down, color: AppColors.mist),
              style: TextStyle(fontFamily: AppTypography.fontCondensed, fontSize: Responsive.fontSize(14), color: AppColors.white),
              items: options.map((opt) => DropdownMenuItem(value: opt, child: Text(opt))).toList(),
              onChanged: onChanged,
            ),
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        left: 20, right: 20, top: 20,
        bottom: MediaQuery.of(context).viewInsets.bottom + 20,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'ADVANCED FILTERS',
                style: TextStyle(
                  fontFamily: AppTypography.fontCondensed,
                  fontSize: Responsive.fontSize(20),
                  fontWeight: FontWeight.bold,
                  color: AppColors.white,
                ),
              ),
              IconButton(
                icon: const Icon(Icons.close, color: AppColors.mist),
                onPressed: () => Navigator.pop(context),
              ),
            ],
          ),
          const SizedBox(height: 16),
          _buildDropdown('RELEASE TYPE', widget.releaseTypes, _tempRelease, (val) => setState(() => _tempRelease = val!)),
          const SizedBox(height: 12),
          _buildDropdown('PRISONER TYPE', widget.prisonerTypes, _tempPrisoner, (val) => setState(() => _tempPrisoner = val!)),
          const SizedBox(height: 12),
          _buildDropdown('TENDENCY', widget.tendencies, _tempTendency, (val) => setState(() => _tempTendency = val!)),
          const SizedBox(height: 12),
          _buildDropdown('GENDER', widget.genders, _tempGender, (val) => setState(() => _tempGender = val!)),
          const SizedBox(height: 24),
          Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: () {
                    setState(() {
                      _tempRelease = 'All';
                      _tempPrisoner = 'All';
                      _tempTendency = 'All';
                      _tempGender = 'All';
                    });
                  },
                  style: OutlinedButton.styleFrom(
                    side: const BorderSide(color: AppColors.line),
                    foregroundColor: AppColors.mist,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                  ),
                  child: Text('RESET', style: TextStyle(fontFamily: AppTypography.fontMono, fontSize: Responsive.fontSize(11))),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                flex: 2,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.pop(context);
                    widget.onApply(_tempRelease, _tempPrisoner, _tempTendency, _tempGender);
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.gold,
                    foregroundColor: AppColors.bg,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                  ),
                  child: Text('APPLY FILTERS', style: TextStyle(fontFamily: AppTypography.fontMono, fontWeight: FontWeight.bold, fontSize: Responsive.fontSize(11))),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
