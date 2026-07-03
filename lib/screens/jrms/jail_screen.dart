import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../core/app_colors.dart';
import '../../core/app_typography.dart';
import '../../core/responsive.dart';
import '../../widgets/tag_widget.dart';
import '../../widgets/row_item.dart';
import '../../widgets/custom_card.dart';
import '../../api/jrms_api_service.dart';
import '../../components/jrms/jrms_filter_sheet.dart';
import '../../components/jrms/jrms_skeleton_loader.dart';
import 'jrms_details_screen.dart';

class JailScreen extends StatefulWidget {
  final String jailCode;
  
  const JailScreen({super.key, required this.jailCode});

  @override
  State<JailScreen> createState() => _JailScreenState();
}

class _JailScreenState extends State<JailScreen> {
  final JrmsApiService _apiService = JrmsApiService();
  
  late final TextEditingController _fromDateController;
  late final TextEditingController _toDateController;

  bool _isLoading = false;
  List<dynamic> _apiData = [];
  List<dynamic> _filteredData = [];

  // Filter state
  String _selectedReleaseType = 'All';
  String _selectedPrisonerType = 'All';
  String _selectedTendency = 'All';
  String _selectedGender = 'All';

  List<String> _releaseTypes = ['All'];
  List<String> _prisonerTypes = ['All'];
  List<String> _tendencies = ['All'];
  List<String> _genders = ['All'];

  @override
  void initState() {
    super.initState();
    final now = DateTime.now();
    final sevenDaysAgo = now.subtract(const Duration(days: 7));
    final formatter = DateFormat('dd/MM/yyyy');
    
    _fromDateController = TextEditingController(text: formatter.format(sevenDaysAgo));
    _toDateController = TextEditingController(text: formatter.format(now));
    
    _fetchData();
  }

  @override
  void dispose() {
    _fromDateController.dispose();
    _toDateController.dispose();
    super.dispose();
  }

  Future<void> _fetchData() async {
    setState(() {
      _isLoading = true;
    });

    final data = await _apiService.fetchPrisonerDetails(
      widget.jailCode,
      _fromDateController.text.trim(),
      _toDateController.text.trim(),
    );

    if (mounted) {
      setState(() {
        _apiData = data;
        _isLoading = false;
        _selectedReleaseType = 'All';
        _selectedPrisonerType = 'All';
        _selectedTendency = 'All';
        _selectedGender = 'All';
      });
      _extractFilterOptions();
      _applyFilters();
    }
  }

  void _extractFilterOptions() {
    final rt = <String>{};
    final pt = <String>{};
    final tt = <String>{};
    final g = <String>{};

    for (var item in _apiData) {
      if (item['releasetype'] != null) rt.add(item['releasetype'].toString().trim());
      if (item['prisonertype'] != null) pt.add(item['prisonertype'].toString().trim());
      if (item['tendencytype'] != null) tt.add(item['tendencytype'].toString().trim());
      if (item['gender'] != null) g.add(item['gender'].toString().trim());
    }

    setState(() {
      _releaseTypes = ['All']..addAll(rt.toList()..sort());
      _prisonerTypes = ['All']..addAll(pt.toList()..sort());
      _tendencies = ['All']..addAll(tt.toList()..sort());
      _genders = ['All']..addAll(g.toList()..sort());
    });
  }

  void _applyFilters() {
    setState(() {
      _filteredData = _apiData.where((item) {
        final rt = item['releasetype']?.toString().trim();
        final pt = item['prisonertype']?.toString().trim();
        final tt = item['tendencytype']?.toString().trim();
        final g = item['gender']?.toString().trim();

        if (_selectedReleaseType != 'All' && rt != _selectedReleaseType) return false;
        if (_selectedPrisonerType != 'All' && pt != _selectedPrisonerType) return false;
        if (_selectedTendency != 'All' && tt != _selectedTendency) return false;
        if (_selectedGender != 'All' && g != _selectedGender) return false;

        return true;
      }).toList();
    });
  }

  Future<void> _selectDate(TextEditingController controller) async {
    DateTime? initialDate;
    try {
      initialDate = DateFormat('dd/MM/yyyy').parse(controller.text);
    } catch (_) {
      initialDate = DateTime.now();
    }

    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: initialDate,
      firstDate: DateTime(2000),
      lastDate: DateTime(2101),
      builder: (context, child) {
        return Theme(
          data: ThemeData.dark().copyWith(
            colorScheme: const ColorScheme.dark(
              primary: AppColors.gold,
              onPrimary: AppColors.bg,
              surface: AppColors.panel,
              onSurface: AppColors.white,
            ),
          ),
          child: child!,
        );
      },
    );
    if (picked != null) {
      setState(() {
        controller.text = DateFormat('dd/MM/yyyy').format(picked);
      });
    }
  }

  void _showFilterSheet() {
    showModalBottomSheet(
      context: context,
      backgroundColor: AppColors.panel,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (context) {
        return JrmsFilterSheet(
          releaseTypes: _releaseTypes,
          prisonerTypes: _prisonerTypes,
          tendencies: _tendencies,
          genders: _genders,
          initialRelease: _selectedReleaseType,
          initialPrisoner: _selectedPrisonerType,
          initialTendency: _selectedTendency,
          initialGender: _selectedGender,
          onApply: (r, p, t, g) {
            setState(() {
              _selectedReleaseType = r;
              _selectedPrisonerType = p;
              _selectedTendency = t;
              _selectedGender = g;
            });
            _applyFilters();
          },
        );
      },
    );
  }



  Widget _buildDateField(String label, TextEditingController controller) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(fontFamily: AppTypography.fontMono, fontSize: Responsive.fontSize(8.5), color: AppColors.mist, letterSpacing: 1.0),
        ),
        const SizedBox(height: 4),
        GestureDetector(
          onTap: () => _selectDate(controller),
          child: AbsorbPointer(
            child: SizedBox(
              height: 36,
              child: TextField(
                controller: controller,
                style: TextStyle(fontFamily: AppTypography.fontMono, fontSize: Responsive.fontSize(11), color: AppColors.white),
                decoration: InputDecoration(
                  filled: true,
                  fillColor: AppColors.panel,
                  contentPadding: const EdgeInsets.symmetric(horizontal: 10, vertical: 0),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(2),
                    borderSide: const BorderSide(color: AppColors.lineSoft),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(2),
                    borderSide: const BorderSide(color: AppColors.goldSoft),
                  ),
                  suffixIcon: const Icon(Icons.calendar_today, color: AppColors.mist, size: 14),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }



  @override
  Widget build(BuildContext context) {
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
          'PRISONER REGISTRY',
          style: TextStyle(
            fontFamily: AppTypography.fontMono,
            fontSize: Responsive.fontSize(12),
            letterSpacing: 2.0,
            color: AppColors.mist,
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.filter_list, color: AppColors.cyan, size: 20),
            onPressed: _showFilterSheet,
          ),
        ],
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1.0),
          child: Container(color: AppColors.line, height: 1.0),
        ),
      ),
      body: SafeArea(
        child: Column(
          children: [
            // Cleaner, more organized Header Control Panel
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              decoration: const BoxDecoration(
                color: AppColors.panel,
                border: Border(bottom: BorderSide(color: AppColors.lineSoft)),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Expanded(child: _buildDateField('START DATE', _fromDateController)),
                  const SizedBox(width: 8),
                  Expanded(child: _buildDateField('END DATE', _toDateController)),
                  const SizedBox(width: 8),
                  GestureDetector(
                    onTap: _fetchData,
                    child: Container(
                      height: 36,
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      decoration: BoxDecoration(
                        color: AppColors.gold,
                        borderRadius: BorderRadius.circular(2),
                      ),
                      child: Row(
                        children: [
                          const Icon(Icons.sync, color: AppColors.bg, size: 14),
                          const SizedBox(width: 4),
                          Text(
                            'FETCH',
                            style: TextStyle(
                              fontFamily: AppTypography.fontMono,
                              fontSize: Responsive.fontSize(10),
                              fontWeight: FontWeight.bold,
                              color: AppColors.bg,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
            
            // Sub-header stats bar
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              color: AppColors.bg,
              child: Row(
                children: [
                  const Icon(Icons.bar_chart, color: AppColors.mist, size: 14),
                  const SizedBox(width: 6),
                  Text(
                    _isLoading ? 'FETCHING RECORDS...' : 'SHOWING ${_filteredData.length} RECORDS',
                    style: TextStyle(
                      fontFamily: AppTypography.fontMono,
                      fontSize: Responsive.fontSize(9.5),
                      color: AppColors.mist,
                      letterSpacing: 1.0,
                    ),
                  ),
                ],
              ),
            ),
            
            Expanded(
              child: _isLoading 
                ? const JrmsSkeletonLoader()
                : _filteredData.isEmpty 
                  ? Center(
                      child: Text(
                        'NO DATA FOR THIS DATE RANGE',
                        style: TextStyle(fontFamily: AppTypography.fontMono, color: AppColors.mist),
                      ),
                    )
                  : ListView.builder(
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                      itemCount: _filteredData.length,
                      itemBuilder: (context, index) {
                        final item = _filteredData[index] as Map<String, dynamic>;
                        bool isBailed = item['releasetype']?.toString().toUpperCase() == 'BAILED OUT';
                        
                        return GestureDetector(
                          behavior: HitTestBehavior.opaque,
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => JrmsDetailsScreen(data: item),
                              ),
                            );
                          },
                          child: Padding(
                            padding: const EdgeInsets.only(bottom: 12),
                            child: CustomCard(
                              borderColor: isBailed ? AppColors.green : AppColors.gold,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      isBailed 
                                          ? TagWidget.green(item['releasetype']?.toString() ?? 'RELEASED')
                                          : TagWidget.gold(item['releasetype']?.toString() ?? 'RELEASED'),
                                      Text(
                                        'PID: ${item['pidno']}',
                                        style: TextStyle(
                                          fontFamily: AppTypography.fontMono,
                                          fontSize: Responsive.fontSize(10),
                                          color: AppColors.mist,
                                        ),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 8),
                                  Text(
                                    item['prisonername']?.toString() ?? 'Unknown',
                                    style: TextStyle(
                                      fontFamily: AppTypography.fontCondensed,
                                      fontSize: Responsive.fontSize(16),
                                      fontWeight: FontWeight.w700,
                                      color: AppColors.white,
                                    ),
                                  ),
                                  const SizedBox(height: 6),
                                  RowItem(keyText: 'PRISON', valueText: item['jailname']?.toString() ?? '-'),
                                  RowItem(keyText: 'TYPE / TENDENCY', valueText: '${item['prisonertype'] ?? '-'} / ${item['tendencytype'] ?? '-'}'),
                                  RowItem(keyText: 'RELEASE DATE', valueText: item['releasedate']?.toString() ?? '-', valueColor: AppColors.mist),
                                ],
                              ),
                            ),
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
