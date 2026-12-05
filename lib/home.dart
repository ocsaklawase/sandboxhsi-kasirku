import 'package:material_ui/material_ui.dart';
import 'package:kasirku/colors.dart';
import 'package:kasirku/components/components.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

class HomePage extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          spacing: 12,
          children: [
            CircleAvatar(
              foregroundImage: AssetImage('assets/images/profile.jpg'),
            ),
            Text('Hi, Eko Puji!'),
          ],
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: IconButton(onPressed: () {}, icon: Icon(LucideIcons.bell)),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: 16,
          children: [
            Container(
              padding: EdgeInsets.all(14),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: AppColors.secondary),
              ),
              child: Column(
                spacing: 4,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    spacing: 8,
                    children: [
                      Row(
                        spacing: 16,
                        children: [
                          Expanded(child: _buildLabel('Total Penjualan')),
                          RegularText.semiBold('Semua waktu', size: 12),
                        ],
                      ),
                      HeadingText(text: 'Rp 27.000.000'),
                    ],
                  ),
                  Divider(),
                  Row(
                    spacing: 8,
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          spacing: 4,
                          children: [
                            _buildLabel('Transaksi'),
                            SubtitleText(text: '4.321'),
                          ],
                        ),
                      ),
                      SizedBox(height: 42, child: VerticalDivider()),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          spacing: 4,
                          children: [
                            _buildLabel('Produk'),
                            SubtitleText(text: '24'),
                          ],
                        ),
                      ),
                    ],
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

RegularText _buildLabel(String text) => RegularText(text: text, size: 12);
