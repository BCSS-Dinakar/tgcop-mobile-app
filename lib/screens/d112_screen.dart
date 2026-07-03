import 'package:flutter/material.dart';
import '../core/app_colors.dart';
import '../core/app_typography.dart';
import '../core/responsive.dart';
import '../widgets/eyebrow_text.dart';
import '../widgets/tag_widget.dart';
import '../widgets/row_item.dart';
import '../widgets/custom_card.dart';

class D112Screen extends StatefulWidget {
  final bool hasIncident;
  const D112Screen({super.key, this.hasIncident = true});

  @override
  State<D112Screen> createState() => _D112ScreenState();
}

class _D112ScreenState extends State<D112Screen> {
  int _stage = 0; // 0: Dispatch, 1: Accept, 2: En-route, 3: On-scene, 4: Closed
  final List<String> _stages = ['DISPATCHED', 'ACCEPTED', 'EN-ROUTE', 'ON-SCENE', 'CLOSED'];
  final List<String> _btnLabels = ['Accept incident', 'Mark en-route', 'Arrived on scene', 'Close incident'];

  @override
  Widget build(BuildContext context) {
    if (!widget.hasIncident) {
      return Scaffold(
        body: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(18),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildBackButton(context),
                const EyebrowText('Dial 112 · ERSS', color: AppColors.red),
                _buildTitle('Emergency Dispatch'),
                const SizedBox(height: 12),
                CustomCard(
                  padding: const EdgeInsets.all(26),
                  child: Center(
                    child: Column(
                      children: [
                        Text('📡', style: TextStyle(fontSize: Responsive.fontSize(26))),
                        const SizedBox(height: 8),
                        Text(
                          'Unit MN-21 · AVAILABLE',
                          style: TextStyle(
                            fontFamily: AppTypography.fontCondensed,
                            fontSize: Responsive.fontSize(15),
                            color: AppColors.mist,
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
      );
    }

    bool isClosed = _stage == 4;

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(18),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildBackButton(context),
              const EyebrowText('Dial 112 · ERSS · Live', color: AppColors.red),
              _buildTitle('ERSS-112-048213'),
              const SizedBox(height: 12),
              CustomCard(
                borderColor: isClosed ? AppColors.green : AppColors.red,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        TagWidget.red('P1 · HIGH'),
                        Text(
                          '21:42 IST',
                          style: TextStyle(
                            fontFamily: AppTypography.fontMono,
                            fontSize: Responsive.fontSize(9.5),
                            color: AppColors.mist,
                          ),
                        ),
                      ],
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 9),
                      child: Text(
                        'Domestic disturbance — caller reports altercation',
                        style: TextStyle(
                          fontSize: Responsive.fontSize(13.5),
                          color: AppColors.white,
                        ),
                      ),
                    ),
                    const RowItem(keyText: 'LOCATION', valueText: 'Ameerpet Metro Gate 2'),
                    const RowItem(keyText: 'DISTANCE', valueText: '1.8 km · ETA 6 min', valueColor: AppColors.goldSoft),
                    const SizedBox(height: 13),
                    _buildPipeline(),
                    const SizedBox(height: 12),
                    if (!isClosed)
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: () {
                            if (_stage < 4) {
                              setState(() {
                                _stage++;
                              });
                            }
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: _stage == 0 ? AppColors.green : AppColors.gold,
                            foregroundColor: const Color(0xFF06130C),
                            padding: const EdgeInsets.symmetric(vertical: 11),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(7)),
                          ),
                          child: Text(
                            _btnLabels[_stage].toUpperCase(),
                            style: TextStyle(
                              fontFamily: AppTypography.fontCondensed,
                              fontWeight: FontWeight.w700,
                              fontSize: Responsive.fontSize(13.5),
                            ),
                          ),
                        ),
                      )
                    else
                      Container(
                        padding: const EdgeInsets.all(4),
                        alignment: Alignment.center,
                        child: Text(
                          '✓ Closed · Logged to response register',
                          style: TextStyle(
                            fontFamily: AppTypography.fontCondensed,
                            color: AppColors.green,
                            fontSize: Responsive.fontSize(13.5),
                          ),
                        ),
                      ),
                  ],
                ),
              ),
              const SizedBox(height: 10),
              Wrap(
                spacing: 7,
                runSpacing: 7,
                children: [
                  _buildSmallBtn('Backup', AppColors.blue, isGhost: false),
                  _buildSmallBtn('108 Med', AppColors.blue, isGhost: false),
                  _buildSmallBtn('101 Fire', AppColors.blue, isGhost: false),
                  _buildSmallBtn('Open e-Sakshya', AppColors.violet, isGhost: true),
                ],
              ),
              const SizedBox(height: 9),
              Text(
                '📶 GPS streaming to TGICCC every 5s',
                style: TextStyle(
                  fontFamily: AppTypography.fontMono,
                  fontSize: Responsive.fontSize(9),
                  color: AppColors.mist,
                  height: 1.6,
                ),
              ),
              if (isClosed)
                Container(
                  margin: const EdgeInsets.only(top: 11),
                  width: double.infinity,
                  child: OutlinedButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    style: OutlinedButton.styleFrom(
                      side: const BorderSide(color: AppColors.gold),
                      foregroundColor: AppColors.gold,
                    ),
                    child: const Text('RETURN TO AVAILABLE'),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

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
          letterSpacing: 0.2, // 0.02em approx
        ),
      ),
    );
  }

  Widget _buildPipeline() {
    return Row(
      children: List.generate(_stages.length * 2 - 1, (index) {
        if (index % 2 == 0) {
          int step = index ~/ 2;
          bool isOn = step <= _stage;
          return Expanded(
            flex: 2,
            child: Column(
              children: [
                Container(
                  width: 11,
                  height: 11,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: isOn ? AppColors.gold : AppColors.panel2,
                    border: Border.all(
                      color: isOn ? AppColors.gold : AppColors.line,
                      width: 2,
                    ),
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  _stages[step],
                  style: TextStyle(
                    fontFamily: AppTypography.fontMono,
                    fontSize: Responsive.fontSize(6.8),
                    color: isOn ? AppColors.goldSoft : AppColors.mist,
                  ),
                ),
              ],
            ),
          );
        } else {
          int step = index ~/ 2;
          bool isOn = step < _stage;
          return Expanded(
            flex: 3,
            child: Container(
              height: 2,
              margin: const EdgeInsets.only(bottom: 12), // Align with dot
              color: isOn ? AppColors.gold : AppColors.line,
            ),
          );
        }
      }),
    );
  }

  Widget _buildSmallBtn(String label, Color color, {bool isGhost = false}) {
    return ElevatedButton(
      onPressed: () {},
      style: ElevatedButton.styleFrom(
        backgroundColor: isGhost ? Colors.transparent : color,
        foregroundColor: isGhost ? color : const Color(0xFF06130C),
        side: isGhost ? BorderSide(color: color) : null,
        padding: const EdgeInsets.symmetric(vertical: 7, horizontal: 11),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(7)),
      ),
      child: Text(
        label.toUpperCase(),
        style: TextStyle(
          fontFamily: AppTypography.fontCondensed,
          fontWeight: FontWeight.w700,
          fontSize: Responsive.fontSize(11.5),
        ),
      ),
    );
  }
}
