import 'package:uuid/uuid.dart';

class BankAccount {
  final String id;
  final String userId;
  final String name; // e.g. "SBI Savings"
  final String bank; // e.g. "State Bank of India"
  final String
  accountType; // 'savings' | 'current' | 'fd' | 'wallet' | 'ppf' | 'epf' | 'nps' | 'pension' | 'stock' | 'mutual_fund' | 'gold' | 'real_estate' | 'cash'
  final double balance;
  final String color; // Hex color for display
  final String icon; // Icon name
  final bool isAsset; // true = asset, false = liability
  final String? last4; // Last 4 digits of the account number (for SMS matching)
  final DateTime createdAt;
  final DateTime updatedAt;

  BankAccount({
    String? id,
    this.userId = 'offline_user',
    required this.name,
    required this.bank,
    this.accountType = 'savings',
    required this.balance,
    this.color = '#10B981',
    this.icon = 'account_balance',
    this.isAsset = true,
    this.last4,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) : id = id ?? const Uuid().v4(),
       createdAt = createdAt ?? DateTime.now(),
       updatedAt = updatedAt ?? DateTime.now();

  static String iconForType(String type) {
    switch (type) {
      case 'savings':
        return 'account_balance';
      case 'current':
        return 'account_balance_wallet';
      case 'fd':
        return 'lock';
      case 'cash':
        return 'payments';
      case 'wallet':
        return 'wallet';
      case 'ppf':
      case 'epf':
        return 'savings';
      case 'nps':
      case 'pension':
        return 'assured_workload';
      case 'stock':
        return 'trending_up';
      case 'mutual_fund':
        return 'pie_chart';
      case 'gold':
        return 'monetization_on';
      case 'real_estate':
        return 'home_work';
      default:
        return 'account_balance';
    }
  }

  static String colorForType(String type) {
    switch (type) {
      case 'savings':
        return '#10B981';
      case 'current':
        return '#3B82F6';
      case 'fd':
        return '#F59E0B';
      case 'cash':
        return '#22C55E';
      case 'wallet':
        return '#8B5CF6';
      case 'ppf':
        return '#06B6D4';
      case 'epf':
        return '#0EA5E9';
      case 'nps':
        return '#14B8A6';
      case 'pension':
        return '#6366F1';
      case 'stock':
        return '#10B981';
      case 'mutual_fund':
        return '#EC4899';
      case 'gold':
        return '#EAB308';
      case 'real_estate':
        return '#6366F1';
      default:
        return '#10B981';
    }
  }

  Map<String, dynamic> toMap() => {
    'id': id,
    'user_id': userId,
    'name': name,
    'bank': bank,
    'account_type': accountType,
    'balance': balance,
    'color': color,
    'icon': icon,
    'is_asset': isAsset ? 1 : 0,
    'last4': last4,
    'created_at': createdAt.toIso8601String(),
    'updated_at': updatedAt.toIso8601String(),
  };

  factory BankAccount.fromMap(Map<String, dynamic> map) => BankAccount(
    id: map['id'] as String,
    userId: map['user_id'] as String? ?? 'offline_user',
    name: map['name'] as String,
    bank: map['bank'] as String? ?? '',
    accountType: map['account_type'] as String? ?? 'savings',
    balance: (map['balance'] as num).toDouble(),
    color: map['color'] as String? ?? '#10B981',
    icon: map['icon'] as String? ?? 'account_balance',
    isAsset: (map['is_asset'] as int? ?? 1) == 1,
    last4: map['last4'] as String?,
    createdAt: map['created_at'] != null
        ? DateTime.parse(map['created_at'] as String)
        : DateTime.now(),
    updatedAt: map['updated_at'] != null
        ? DateTime.parse(map['updated_at'] as String)
        : DateTime.now(),
  );

  BankAccount copyWith({
    String? id,
    double? balance,
    String? name,
    String? bank,
    String? accountType,
    String? color,
    String? icon,
    bool? isAsset,
    String? last4,
  }) => BankAccount(
        id: id ?? this.id,
        userId: userId,
        name: name ?? this.name,
        bank: bank ?? this.bank,
        accountType: accountType ?? this.accountType,
        balance: balance ?? this.balance,
        color: color ?? this.color,
        icon: icon ?? this.icon,
        isAsset: isAsset ?? this.isAsset,
        last4: last4 ?? this.last4,
        createdAt: createdAt,
        updatedAt: DateTime.now(),
      );
}
