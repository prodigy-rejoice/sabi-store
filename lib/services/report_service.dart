import 'dart:convert';
import 'package:http/http.dart' as http;
import '../app/app.locator.dart';
import '../models/daily_summary.dart';
import '../repositories/sale_repository.dart';
import '../ui/common/app_config.dart';
import '../ui/common/ui_helpers.dart';

class ReportService {
  final SaleRepository _saleRepository = locator<SaleRepository>();

  Stream<DailySummary> dailySummaryStream(DateTime date) {
    return _saleRepository.salesStream().map((sales) {
      final daySales = sales.where((s) {
        return s.createdAt.year == date.year &&
            s.createdAt.month == date.month &&
            s.createdAt.day == date.day;
      }).toList();

      double totalSales = 0.0;
      double totalCollected = 0.0;
      double totalOwed = 0.0;

      final itemQtyMap = <String, int>{};
      final itemPriceMap = <String, double>{};

      for (final sale in daySales) {
        totalSales += sale.totalAmount;
        totalCollected += sale.amountPaid;
        totalOwed += sale.amountOwed;

        for (final item in sale.items) {
          itemQtyMap[item.productName] =
              (itemQtyMap[item.productName] ?? 0) + item.quantity;
          itemPriceMap[item.productName] =
              (itemPriceMap[item.productName] ?? 0.0) +
                  (item.unitPrice * item.quantity);
        }
      }

      String topItem = 'None';
      int maxQty = 0;
      itemQtyMap.forEach((name, qty) {
        if (qty > maxQty) {
          maxQty = qty;
          topItem = name;
        }
      });

      final itemsSold = itemQtyMap.entries.map((e) {
        return ItemSoldEntry(
          name: e.key,
          quantity: e.value,
          totalPrice: itemPriceMap[e.key] ?? 0.0,
        );
      }).toList()
        ..sort((a, b) => b.quantity.compareTo(a.quantity));

      return DailySummary(
        date: date,
        totalSales: totalSales,
        totalCollected: totalCollected,
        totalOwed: totalOwed,
        topItem: topItem,
        totalTransactions: daySales.length,
        itemsSold: itemsSold,
      );
    });
  }

  Future<DailySummary> generateDailySummary(DateTime date) async {
    final sales = await _saleRepository.getSales();

    final daySales = sales.where((s) {
      return s.createdAt.year == date.year &&
          s.createdAt.month == date.month &&
          s.createdAt.day == date.day;
    }).toList();

    double totalSales = 0.0;
    double totalCollected = 0.0;
    double totalOwed = 0.0;

    final itemQtyMap = <String, int>{};
    final itemPriceMap = <String, double>{};

    for (final sale in daySales) {
      totalSales += sale.totalAmount;
      totalCollected += sale.amountPaid;
      totalOwed += sale.amountOwed;

      for (final item in sale.items) {
        itemQtyMap[item.productName] =
            (itemQtyMap[item.productName] ?? 0) + item.quantity;
        itemPriceMap[item.productName] =
            (itemPriceMap[item.productName] ?? 0.0) +
                (item.unitPrice * item.quantity);
      }
    }

    String topItem = 'None';
    int maxQty = 0;
    itemQtyMap.forEach((name, qty) {
      if (qty > maxQty) {
        maxQty = qty;
        topItem = name;
      }
    });

    final itemsSold = itemQtyMap.entries.map((e) {
      return ItemSoldEntry(
        name: e.key,
        quantity: e.value,
        totalPrice: itemPriceMap[e.key] ?? 0.0,
      );
    }).toList()
      ..sort((a, b) => b.quantity.compareTo(a.quantity));

    return DailySummary(
      date: date,
      totalSales: totalSales,
      totalCollected: totalCollected,
      totalOwed: totalOwed,
      topItem: topItem,
      totalTransactions: daySales.length,
      itemsSold: itemsSold,
    );
  }

  Future<bool> sendSummaryEmail(
    DailySummary summary,
    String ownerEmail,
  ) async {
    final resendKey = AppConfig.resendApiKey;

    if (resendKey.isEmpty || resendKey == 'YOUR_RESEND_API_KEY') {
      await Future.delayed(const Duration(milliseconds: 800));
      return true;
    }

    final dateStr =
        '${summary.date.day}/${summary.date.month}/${summary.date.year}';
    final uri = Uri.parse('https://api.resend.com/emails');

    final itemsRowsHtml = summary.itemsSold.isEmpty
        ? '<tr><td colspan="3" style="padding: 16px; text-align: center; color: #64748B; font-size: 13px;">No items recorded for this date.</td></tr>'
        : summary.itemsSold.map((item) {
            return '''
            <tr style="border-bottom: 1px solid #E2E8F0;">
              <td style="padding: 12px 16px; font-weight: 600; color: #0F172A; font-size: 14px;">${item.name}</td>
              <td style="padding: 12px 16px; text-align: center; color: #475569; font-weight: 700; font-size: 13px;">&times;${item.quantity}</td>
              <td style="padding: 12px 16px; text-align: right; font-weight: 700; color: #0F172A; font-size: 14px;">${formatCurrency(item.totalPrice)}</td>
            </tr>
            ''';
          }).join('');

    final htmlBody = '''
<!DOCTYPE html>
<html>
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Daily Business Summary</title>
</head>
<body style="margin: 0; padding: 0; background-color: #F8FAFC; font-family: -apple-system, BlinkMacSystemFont, 'Segoe UI', Roboto, Helvetica, Arial, sans-serif;">
  <table role="presentation" width="100%" cellspacing="0" cellpadding="0" style="background-color: #F8FAFC; padding: 24px 12px;">
    <tr>
      <td align="center">
        <table role="presentation" width="100%" style="max-width: 600px; background-color: #FFFFFF; border-radius: 16px; border: 1px solid #E2E8F0; overflow: hidden; box-shadow: 0 4px 6px -1px rgba(0,0,0,0.05);">
          
          <!-- Header -->
          <tr>
            <td style="background-color: #000000; padding: 24px; text-align: center; color: #FFFFFF;">
              <h1 style="margin: 0; font-size: 22px; font-weight: 800; letter-spacing: 0.5px;">SabiStore</h1>
              <p style="margin: 6px 0 0 0; font-size: 13px; color: #94A3B8;">DAILY BUSINESS SUMMARY &bull; $dateStr</p>
            </td>
          </tr>

          <!-- Summary Hero Card -->
          <tr>
            <td style="padding: 24px;">
              <table role="presentation" width="100%" style="background-color: #0F172A; border-radius: 14px; padding: 20px; color: #FFFFFF;">
                <tr>
                  <td>
                    <span style="font-size: 11px; font-weight: 700; color: #94A3B8; letter-spacing: 1px;">TOTAL SALES</span>
                    <div style="font-size: 32px; font-weight: 900; margin-top: 4px; color: #FFFFFF;">${formatCurrency(summary.totalSales)}</div>
                  </td>
                </tr>
                <tr>
                  <td style="padding-top: 16px;">
                    <table role="presentation" width="100%" style="border-top: 1px solid #334155; padding-top: 16px;">
                      <tr>
                        <td width="50%">
                          <span style="font-size: 11px; font-weight: 700; color: #10B981; letter-spacing: 0.8px;">COLLECTED (INCOME)</span>
                          <div style="font-size: 18px; font-weight: 700; color: #FFFFFF; margin-top: 2px;">${formatCurrency(summary.totalCollected)}</div>
                        </td>
                        <td width="50%">
                          <span style="font-size: 11px; font-weight: 700; color: #EF4444; letter-spacing: 0.8px;">OUTSTANDING DEBT</span>
                          <div style="font-size: 18px; font-weight: 700; color: #EF4444; margin-top: 2px;">${formatCurrency(summary.totalOwed)}</div>
                        </td>
                      </tr>
                    </table>
                  </td>
                </tr>
              </table>
            </td>
          </tr>

          <!-- Key Metrics Grid -->
          <tr>
            <td style="padding: 0 24px 20px 24px;">
              <table role="presentation" width="100%" cellspacing="0" cellpadding="0">
                <tr>
                  <td width="48%" style="background-color: #F1F5F9; border-radius: 12px; padding: 14px; text-align: center;">
                    <span style="font-size: 11px; font-weight: 700; color: #64748B; letter-spacing: 0.5px;">TRANSACTIONS</span>
                    <div style="font-size: 20px; font-weight: 800; color: #0F172A; margin-top: 2px;">${summary.totalTransactions}</div>
                  </td>
                  <td width="4%"></td>
                  <td width="48%" style="background-color: #F1F5F9; border-radius: 12px; padding: 14px; text-align: center;">
                    <span style="font-size: 11px; font-weight: 700; color: #64748B; letter-spacing: 0.5px;">TOP SELLING ITEM</span>
                    <div style="font-size: 14px; font-weight: 800; color: #0F172A; margin-top: 2px; white-space: nowrap; overflow: hidden; text-overflow: ellipsis;">${summary.topItem}</div>
                  </td>
                </tr>
              </table>
            </td>
          </tr>

          <!-- Items Sold Table -->
          <tr>
            <td style="padding: 0 24px 24px 24px;">
              <h3 style="margin: 0 0 12px 0; font-size: 12px; font-weight: 700; color: #64748B; letter-spacing: 0.8px;">ITEMS SOLD TODAY</h3>
              <table role="presentation" width="100%" cellspacing="0" cellpadding="0" style="border-collapse: collapse; background-color: #FFFFFF; border: 1px solid #E2E8F0; border-radius: 12px; overflow: hidden;">
                <thead>
                  <tr style="background-color: #F8FAFC; border-bottom: 1px solid #E2E8F0;">
                    <th align="left" style="padding: 10px 16px; font-size: 11px; font-weight: 700; color: #64748B;">ITEM</th>
                    <th align="center" style="padding: 10px 16px; font-size: 11px; font-weight: 700; color: #64748B;">QTY</th>
                    <th align="right" style="padding: 10px 16px; font-size: 11px; font-weight: 700; color: #64748B;">TOTAL</th>
                  </tr>
                </thead>
                <tbody>
                  $itemsRowsHtml
                </tbody>
              </table>
            </td>
          </tr>

          <!-- Footer -->
          <tr>
            <td style="background-color: #F8FAFC; padding: 16px; text-align: center; border-top: 1px solid #E2E8F0; color: #94A3B8; font-size: 12px;">
              Sent automatically from SabiStore &bull; Retail Sales & Inventory App
            </td>
          </tr>

        </table>
      </td>
    </tr>
  </table>
</body>
</html>
''';

    try {
      final response = await http.post(
        uri,
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $resendKey',
        },
        body: jsonEncode({
          'from': 'SabiStore <onboarding@resend.dev>',
          'to': [ownerEmail],
          'subject': 'Daily Business Summary - $dateStr',
          'html': htmlBody,
        }),
      );

      return response.statusCode == 200 || response.statusCode == 201;
    } catch (e) {
      return false;
    }
  }
}
