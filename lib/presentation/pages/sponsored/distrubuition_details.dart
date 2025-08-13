import 'package:dartz/dartz.dart' as distribution;
import 'package:flutter/material.dart';
import 'package:qr_code_scanner_plus/qr_code_scanner_plus.dart';

import '../../../core/constants/colors.dart';
import '../../../core/theme/style_manager.dart';
import '../../../data/models/distribution_model.dart';

class DistributionDetailsScreen extends StatelessWidget {
  final DistributionModel distribution;

  const DistributionDetailsScreen({required this.distribution, super.key});

  @override
  Widget build(BuildContext context) {
    final (icon, primaryColor) = _getAidProperties(distribution.aidType);
    final statusColor = distribution.isDelivered ? Colors.green : Colors.orange;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'تفاصيل التوزيع',
          style: getBoldStyle(color: AppColors.whileColor),
        ),
        centerTitle: true,
        backgroundColor: primaryColor,
        iconTheme: const IconThemeData(color: Colors.white),
      ),

      body: Stack(
        children: [
          SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildHeaderSection(icon, primaryColor, statusColor),
                const SizedBox(height: 24),
                _buildFamilySection(),
                const SizedBox(height: 16),
                _buildProgramSection(),
                const SizedBox(height: 16),
                _buildDistributionSection(),
                const SizedBox(height: 16),
                _buildDeliverySection(statusColor),
                // Add extra space at the bottom for the button
                const SizedBox(height: 80),
              ],
            ),
          ),
          // Positioned QR Scan Button
          if (!distribution.isDelivered) // Only show if not delivered
            Positioned(
              bottom: 20,
              left: 20,
              right: 20,
              child: Center(
                child: ElevatedButton.icon(
                  onPressed: () {
                    // Add your QR scan logic here
                    _scanQRCode(context);
                  },
                  icon: const Icon(Icons.qr_code_scanner, size: 24),
                  label: Text(
                    'مسح رمز الاستلام',
                    style: getBoldStyle(fontSize: 16, color: AppColors.grey),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: primaryColor,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 24,
                      vertical: 16,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    elevation: 4,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildHeaderSection(IconData icon, Color color, Color statusColor) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Icon(icon, size: 32, color: color),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    distribution.aidType,
                    style: getBoldStyle(
                      color: AppColors.darkGrey,
                      fontSize: 18,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'رقم التوزيع: ${distribution.id}',
                    style: getRegularStyle(color: Colors.grey.shade600),
                  ),
                ],
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: statusColor.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                distribution.isDelivered ? 'تم التسليم' : 'قيد التوزيع',
                style: TextStyle(
                  color: statusColor,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFamilySection() {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'معلومات العائلة',
              style: getBoldStyle(color: AppColors.darkGrey, fontSize: 16),
            ),
            const Divider(height: 24),
            DetailItem(
              icon: Icons.family_restroom,
              label: 'اسم العائلة',
              value: distribution.familyName,
            ),
            if (distribution.childId != null)
              DetailItem(
                icon: Icons.child_care,
                label: 'رقم الطفل',
                value: distribution.childId.toString(),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildProgramSection() {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'معلومات البرنامج',
              style: getBoldStyle(color: AppColors.darkGrey, fontSize: 16),
            ),
            const Divider(height: 24),
            DetailItem(
              icon: Icons.assignment,
              label: 'اسم البرنامج',
              value: distribution.programName,
            ),
            if (distribution.startDate != null)
              DetailItem(
                icon: Icons.calendar_today,
                label: 'تاريخ البدء',
                value: _formatDate(distribution.startDate!),
              ),
            if (distribution.endDate != null)
              DetailItem(
                icon: Icons.calendar_today,
                label: 'تاريخ الانتهاء',
                value: _formatDate(distribution.endDate!),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildDistributionSection() {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'معلومات التوزيع',
              style: getBoldStyle(color: AppColors.darkGrey, fontSize: 16),
            ),
            const Divider(height: 24),
            DetailItem(
              icon: Icons.date_range,
              label: 'تاريخ التوزيع',
              value: _formatDate(distribution.date),
            ),
            if (distribution.value != null)
              DetailItem(
                icon: Icons.attach_money,
                label: 'قيمة المساعدة',
                value: '${distribution.value}',
              ),
            if (distribution.shopId != null)
              DetailItem(
                icon: Icons.store,
                label: 'رقم المتجر',
                value: distribution.shopId.toString(),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildDeliverySection(Color statusColor) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'حالة التسليم',
              style: getBoldStyle(color: AppColors.darkGrey, fontSize: 16),
            ),
            const Divider(height: 24),
            Row(
              children: [
                Icon(
                  distribution.isDelivered
                      ? Icons.check_circle
                      : Icons.access_time,
                  color: statusColor,
                ),
                const SizedBox(width: 8),
                Text(
                  distribution.isDelivered
                      ? 'تم التسليم بنجاح'
                      : 'في انتظار التوزيع',
                  style: TextStyle(
                    color: statusColor,
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
              ],
            ),
            if (distribution.isDelivered &&
                distribution.receivedBy != null) ...[
              const SizedBox(height: 12),
              DetailItem(
                icon: Icons.person,
                label: 'تم الاستلام بواسطة',
                value: distribution.receivedBy!,
              ),
            ],
            if (distribution.isDelivered &&
                distribution.receivedAt != null) ...[
              const SizedBox(height: 8),
              DetailItem(
                icon: Icons.access_time,
                label: 'وقت الاستلام',
                value: _formatDateTime(distribution.receivedAt!),
              ),
            ],
          ],
        ),
      ),
    );
  }

  String _formatDate(DateTime date) {
    return '${date.year}/${date.month}/${date.day}';
  }

  String _formatDateTime(DateTime date) {
    return '${_formatDate(date)} - ${date.hour}:${date.minute}';
  }

  (IconData, Color) _getAidProperties(String aidType) {
    return switch (aidType) {
      'لباس شتوي' => (Icons.person, Colors.blue.shade600),
      'لباس صيفي' => (Icons.wb_sunny_rounded, Colors.orange.shade600),
      'قرطاسية' => (Icons.menu_book_rounded, Colors.green.shade600),
      _ => (Icons.card_giftcard_rounded, Colors.purple.shade600),
    };
  }
}

class DetailItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const DetailItem({
    super.key,
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 18, color: Colors.grey.shade500),
          const SizedBox(width: 8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: Theme.of(
                    context,
                  ).textTheme.bodySmall?.copyWith(color: Colors.grey.shade600),
                ),
                const SizedBox(height: 2),
                Text(
                  value,
                  style: Theme.of(
                    context,
                  ).textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w500),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

void _scanQRCode(BuildContext context) {
  // Implement your QR scanning logic here
  showDialog(
    context: context,
    builder: (context) => AlertDialog(
      title: const Text('مسح رمز الاستلام'),
      content: const Text('سيتم الآن فتح الكاميرا لمسح رمز الاستلام'),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('إلغاء'),
        ),
        TextButton(
          onPressed: () {
            _startQRScan(context);
            Navigator.pop(context);
            // Add your confirmation logic here
            // ScaffoldMessenger.of(context).showSnackBar(
            //   const SnackBar(content: Text('تم تأكيد الاستلام بنجاح')),
            // );
          },
          child: const Text('تأكيد'),
        ),
      ],
    ),
  );
}
















class QRScanScreen extends StatefulWidget {
  final Function(String) onScanComplete;

  const QRScanScreen({super.key, required this.onScanComplete});

  @override
  State<QRScanScreen> createState() => _QRScanScreenState();
}

class _QRScanScreenState extends State<QRScanScreen> {
  final GlobalKey qrKey = GlobalKey(debugLabel: 'QR');
  QRViewController? controller;
  bool isScanning = true;

  @override
  void dispose() {
    controller?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('مسح رمز الاستلام'),
        centerTitle: true,
      ),
      body: Column(
        children: [
          Expanded(
            flex: 5,
            child: QRView(
              key: qrKey,
              onQRViewCreated: _onQRViewCreated,
              overlay: QrScannerOverlayShape(
                borderColor: Colors.green,
                borderRadius: 10,
                borderLength: 30,
                borderWidth: 10,
                cutOutSize: MediaQuery.of(context).size.width * 0.8,
              ),
            ),
          ),
          Expanded(
            flex: 1,
            child: Center(
              child: Text(
                isScanning ? 'توجيه الكاميرا نحو رمز الاستلام' : 'جاري التحقق...',
                style: const TextStyle(fontSize: 18),
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _onQRViewCreated(QRViewController controller) {
    this.controller = controller;
    controller.scannedDataStream.listen((scanData) {
      if (isScanning) {
        setState(() => isScanning = false);
        controller.pauseCamera();

        // التحقق من صحة الرمز
        if (_validateQRCode(scanData.code)) {
          widget.onScanComplete(scanData.code!);
          Navigator.pop(context);
        } else {
          _showInvalidCodeDialog();
          Future.delayed(const Duration(seconds: 2), () {
            setState(() => isScanning = true);
            controller.resumeCamera();
          });
        }
      }
    });
  }

  bool _validateQRCode(String? code) {
    // هنا يمكنك إضافة منطق التحقق من صحة الرمز
    // مثلاً: التأكد من أنه يحتوي على ID التوزيع
    return code != null && code.isNotEmpty && code.contains(distribution.id.toString());
  }

  void _showInvalidCodeDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('رمز غير صالح'),
        content: const Text('الرمز الممسوح لا يتطابق مع هذه العملية'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('حاول مرة أخرى'),
          ),
        ],
      ),
    );
  }
}
void _startQRScan(BuildContext context) async {
  final result = await Navigator.push<String>(
    context,
    MaterialPageRoute(
      builder: (context) => QRScanScreen(
        onScanComplete: (code) => _processQRScan(code),
      ),
    ),
  );

  if (result != null) {
    _confirmDelivery(context);
  }
}

void _processQRScan(String code) {
  // معالجة النتيجة هنا
  print('Scanned QR Code: $code');
}

void _confirmDelivery(BuildContext context) {
  showDialog(
    context: context,
    builder: (context) => AlertDialog(
      title: const Text('تأكيد الاستلام'),
      content: const Text('هل تريد تأكيد استلام هذه المساعدة؟'),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('إلغاء'),
        ),
        TextButton(
          onPressed: () {
            Navigator.pop(context);
            // تحديث حالة التسليم في قاعدة البيانات
            _updateDeliveryStatus();
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('تم تسجيل الاستلام بنجاح')),
            );
          },
          child: const Text('تأكيد'),
        ),
      ],
    ),
  );
}

void _updateDeliveryStatus() {
  // هنا يتم تحديث حالة التسليم في قاعدة البيانات
  // distribution.isDelivered = true;
  // distribution.receivedAt = DateTime.now();
  // distribution.receivedBy = 'اسم المستخدم';
}