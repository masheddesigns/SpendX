import 'package:flutter_test/flutter_test.dart';
import 'package:spend_x/services/sms_import_service.dart';

void main() {
  final service = SmsImportService.instance;

  group('Credit card bill due & statement classification', () {
    test('detects CRED notification with "Tap to pay" as billReminder', () {
      const body =
          'CRED: Your HDFC Bank Credit Card **5007 bill of ₹15,240.00 is due in 3 days. Tap to pay now.';
      final res = service.classifyMessage(
        body,
        'APP:com.dreamplug.androidapp:CRED',
      );
      expect(res.eventType, SmsEventType.billReminder);
      expect(res.upcomingObligation, isNotNull);
      expect(res.upcomingObligation!.amount, closeTo(15240.0, 0.01));
      expect(res.upcomingObligation!.last4, '5007');
    });

    test('detects Tata Neu card bill mentioning NeuCoins', () {
      const body =
          'Your Tata Neu HDFC Bank Credit Card ending 1234 bill of Rs. 8,450.50 is due tomorrow. You have 420 NeuCoins.';
      final res = service.classifyMessage(body, 'AD-HDFCBK-S');
      expect(res.eventType, SmsEventType.billReminder);
      expect(res.upcomingObligation, isNotNull);
      expect(res.upcomingObligation!.amount, closeTo(8450.5, 0.01));
    });

    test('detects statement generated notice even when "spent" is mentioned', () {
      const body =
          'ICICI Bank Credit Card XX5007 statement generated. Total spent Rs 22,100.00. Total Amount Due Rs 22,100.00. Pay by 18-Dec-2026.';
      final res = service.classifyMessage(body, 'VM-ICICIB-S');
      expect(res.eventType, SmsEventType.billReminder);
      expect(res.upcomingObligation, isNotNull);
      expect(res.upcomingObligation!.amount, closeTo(22100.0, 0.01));
      expect(res.balance, isNotNull);
      expect(res.balance!.kind, BalanceKind.creditCard);
      expect(res.balance!.isStatementBill, isTrue);
    });
  });

  group('Retirement, PF, NPS, and Pension balance & transaction detection', () {
    test('detects EPF balance from EPFO SMS', () {
      const body =
          'Dear Member, contribution of Rs. 3,600.00 credited to your EPF A/c XX4321. Total PF balance is Rs. 2,45,000.00.';
      final res = service.classifyMessage(body, 'VM-EPFOHO-S');
      expect(res.balance, isNotNull);
      expect(res.balance!.accountTypeHint, 'epf');
      expect(res.balance!.amount, closeTo(245000.0, 0.01));
      expect(res.balance!.last4, '4321');
    });

    test('detects NPS / PRAN corpus without dropping as demat', () {
      const body =
          'Contribution of Rs. 5,000.00 credited to your NPS PRAN XXXX9876 via NSDL CRA. Total corpus value Rs. 1,85,400.00.';
      final res = service.classifyMessage(body, 'VM-NSDLCRA-S');
      expect(res.balance, isNotNull);
      expect(res.balance!.accountTypeHint, 'nps');
      expect(res.balance!.amount, closeTo(185400.0, 0.01));
      expect(res.balance!.last4, '9876');
    });

    test('detects PPF account balance', () {
      const body =
          'Your PPF A/c XX7788 has been credited with Rs. 10,000.00. Available balance is Rs. 1,50,000.00 - SBI';
      final res = service.classifyMessage(body, 'AD-CBSSBI-S');
      expect(res.balance, isNotNull);
      expect(res.balance!.accountTypeHint, 'ppf');
      expect(res.balance!.amount, closeTo(150000.0, 0.01));
    });

    test('detects Pension / APY credit without dropping as non-transaction', () {
      const body =
          'Pension of Rs. 15,000.00 credited to your Pension A/c XX2211. Closing balance is Rs. 45,000.00.';
      final res = service.classifyMessage(body, 'AD-PRAJIN-S');
      expect(res.transaction, isNotNull);
      expect(res.transaction!.isCredit, isTrue);
      expect(res.transaction!.amount, closeTo(15000.0, 0.01));
      expect(res.balance, isNotNull);
      expect(res.balance!.accountTypeHint, 'pension');
      expect(res.balance!.amount, closeTo(45000.0, 0.01));
    });
  });
}
