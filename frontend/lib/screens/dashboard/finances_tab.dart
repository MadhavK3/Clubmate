import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:animate_do/animate_do.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:smart_club_hub/theme/app_theme.dart';
import 'package:smart_club_hub/widgets/glass_card.dart';
import 'package:smart_club_hub/widgets/neumorphism_card.dart';
import 'package:smart_club_hub/widgets/animated_counter.dart';
import 'package:smart_club_hub/screens/finance/secure_finance_screen.dart';

class FinancesTab extends StatefulWidget {
  const FinancesTab({super.key});

  @override
  State<FinancesTab> createState() => _FinancesTabState();
}

class _FinancesTabState extends State<FinancesTab> {
  // Mock funding sources data
  final List<FundingSource> _fundingSources = [
    FundingSource(
      sourceName: "University Grant",
      amount: 5000.0,
      dateAllotted: DateTime.now().subtract(const Duration(days: 30)),
    ),
    FundingSource(
      sourceName: "Corporate Sponsorship",
      amount: 3000.0,
      dateAllotted: DateTime.now().subtract(const Duration(days: 15)),
    ),
  ];

  final List<TransactionData> _recentTransactions = [
    TransactionData(
      title: "Hackathon Prize Pool",
      amount: 2500.0,
      type: TransactionType.income,
      date: DateTime.now().subtract(const Duration(days: 2)),
      category: "Events",
    ),
    TransactionData(
      title: "Catering for Tech Talk",
      amount: 450.0,
      type: TransactionType.expense,
      date: DateTime.now().subtract(const Duration(days: 3)),
      category: "Events",
    ),
    TransactionData(
      title: "Club Membership Fees",
      amount: 1200.0,
      type: TransactionType.income,
      date: DateTime.now().subtract(const Duration(days: 5)),
      category: "Membership",
    ),
    TransactionData(
      title: "Equipment Purchase",
      amount: 800.0,
      type: TransactionType.expense,
      date: DateTime.now().subtract(const Duration(days: 7)),
      category: "Equipment",
    ),
    TransactionData(
      title: "Workshop Materials",
      amount: 300.0,
      type: TransactionType.expense,
      date: DateTime.now().subtract(const Duration(days: 10)),
      category: "Education",
    ),
  ];

  final List<ExpenseCategory> _expenseCategories = [
    ExpenseCategory("Events", 1200.0, AppTheme.primaryPurple),
    ExpenseCategory("Equipment", 800.0, AppTheme.primaryBlue),
    ExpenseCategory("Education", 300.0, AppTheme.primaryPink),
    ExpenseCategory("Marketing", 200.0, AppTheme.secondaryPurple),
    ExpenseCategory("Miscellaneous", 150.0, AppTheme.secondaryBlue),
  ];

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: EdgeInsets.all(20.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          FadeInDown(
            child: Row(
              children: [
                Text(
                  "Club Finances",
                  style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                const Spacer(),
                ElevatedButton.icon(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const SecureFinanceScreen()),
                    );
                  },
                  icon: Icon(Icons.lock_rounded, size: 16.sp),
                  label: Text("Secure Access"),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppTheme.primaryPurple,
                    foregroundColor: Colors.white,
                    padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20.r),
                    ),
                  ),
                ),
              ],
            ),
          ),
          
          SizedBox(height: 20.h),
          
          // Financial Overview Cards
          FadeInUp(
            child: Row(
              children: [
                Expanded(
                  child: _buildFinancialCard(
                    title: "Total Income",
                    amount: _getTotalIncome(),
                    icon: Icons.trending_up_rounded,
                    color: AppTheme.success,
                  ),
                ),
                SizedBox(width: 12.w),
                Expanded(
                  child: _buildFinancialCard(
                    title: "Total Expenses",
                    amount: _getTotalExpenses(),
                    icon: Icons.trending_down_rounded,
                    color: AppTheme.error,
                  ),
                ),
              ],
            ),
          ),
          
          SizedBox(height: 20.h),
          
          // Funding Information
          FadeInUp(
            delay: const Duration(milliseconds: 200),
            child: _buildFundingSection(),
          ),
          
          SizedBox(height: 20.h),
          
          // AI Insights Card
          FadeInUp(
            delay: const Duration(milliseconds: 200),
            child: _buildAIInsightsCard(),
          ),
          
          SizedBox(height: 20.h),
          
          // Expense Breakdown Chart
          FadeInUp(
            delay: const Duration(milliseconds: 300),
            child: _buildExpenseChart(),
          ),
          
          SizedBox(height: 20.h),
          
          // Recent Transactions
          FadeInUp(
            delay: const Duration(milliseconds: 400),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Recent Transactions",
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                SizedBox(height: 12.h),
                ..._recentTransactions.take(3).map((transaction) {
                  return Padding(
                    padding: EdgeInsets.only(bottom: 8.h),
                    child: _buildTransactionItem(transaction),
                  );
                }).toList(),
                
                SizedBox(height: 16.h),
                
                // Download Report Button
                SizedBox(
                  width: double.infinity,
                  child: OutlinedButton.icon(
                    onPressed: _downloadFinanceReport,
                    icon: const Icon(Icons.download_rounded),
                    label: const Text("Download PDF Report"),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: AppTheme.primaryBlue,
                      side: BorderSide(color: AppTheme.primaryBlue),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12.r),
                      ),
                      padding: EdgeInsets.symmetric(vertical: 12.h),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFinancialCard({
    required String title,
    required double amount,
    required IconData icon,
    required Color color,
  }) {
    return NeumorphismCard(
      onTap: () {
        // Add haptic feedback or animation
      },
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 40.w,
                height: 40.h,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [color, color.withOpacity(0.7)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(10.r),
                  boxShadow: [
                    BoxShadow(
                      color: color.withOpacity(0.3),
                      blurRadius: 8,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Icon(
                  icon,
                  color: Colors.white,
                  size: 20.w,
                ),
              ),
              const Spacer(),
              AnimatedCounter(
                value: amount,
                prefix: '\$',
                textStyle: Theme.of(context).textTheme.headlineMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: color,
                ),
              ),
            ],
          ),
          SizedBox(height: 8.h),
          Text(
            title,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: Colors.grey,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAIInsightsCard() {
    return GlassCard(
      child: Padding(
        padding: EdgeInsets.all(20.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  width: 40.w,
                  height: 40.h,
                  decoration: BoxDecoration(
                    gradient: AppTheme.primaryGradient,
                    borderRadius: BorderRadius.circular(10.r),
                  ),
                  child: const Icon(
                    Icons.psychology_rounded,
                    color: Colors.white,
                    size: 20,
                  ),
                ),
                SizedBox(width: 12.w),
                Text(
                  "AI Insights",
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            SizedBox(height: 16.h),
            Container(
              padding: EdgeInsets.all(12.w),
              decoration: BoxDecoration(
                color: AppTheme.success.withOpacity(0.1),
                borderRadius: BorderRadius.circular(8.r),
              ),
              child: Row(
                children: [
                  Icon(
                    Icons.trending_up_rounded,
                    color: AppTheme.success,
                    size: 16.w,
                  ),
                  SizedBox(width: 8.w),
                  Expanded(
                    child: Text(
                      "Your club's financial health is excellent! Revenue increased by 23% this month.",
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: AppTheme.success,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 12.h),
            Container(
              padding: EdgeInsets.all(12.w),
              decoration: BoxDecoration(
                color: AppTheme.warning.withOpacity(0.1),
                borderRadius: BorderRadius.circular(8.r),
              ),
              child: Row(
                children: [
                  Icon(
                    Icons.lightbulb_rounded,
                    color: AppTheme.warning,
                    size: 16.w,
                  ),
                  SizedBox(width: 8.w),
                  Expanded(
                    child: Text(
                      "Consider setting aside 15% for emergency fund based on your spending patterns.",
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: AppTheme.warning,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildExpenseChart() {
    return GlassCard(
      child: Padding(
        padding: EdgeInsets.all(20.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Expense Breakdown",
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 20.h),
            SizedBox(
              height: 200.h,
              child: Row(
                children: [
                  // Pie Chart
                  Expanded(
                    flex: 2,
                    child: PieChart(
                      PieChartData(
                        sections: _expenseCategories.map((data) {
                          return PieChartSectionData(
                            color: data.color,
                            value: data.value,
                            title: '${data.value.toInt()}',
                            radius: 60.r,
                            titleStyle: Theme.of(context).textTheme.bodySmall?.copyWith(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                          );
                        }).toList(),
                        centerSpaceRadius: 40.r,
                        sectionsSpace: 2,
                      ),
                    ),
                  ),
                  
                  // Legend
                  Expanded(
                    flex: 1,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: _expenseCategories.map((data) {
                        return Padding(
                          padding: EdgeInsets.only(bottom: 8.h),
                          child: Row(
                            children: [
                              Container(
                                width: 12.w,
                                height: 12.h,
                                decoration: BoxDecoration(
                                  color: data.color,
                                  shape: BoxShape.circle,
                                ),
                              ),
                              SizedBox(width: 8.w),
                              Expanded(
                                child: Text(
                                  data.label,
                                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                    color: Colors.grey,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        );
                      }).toList(),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTransactionItem(TransactionData transaction) {
    return Container(
      padding: EdgeInsets.all(12.w),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(
          color: Colors.grey.withOpacity(0.2),
        ),
      ),
      child: Row(
        children: [
          Container(
            width: 40.w,
            height: 40.h,
            decoration: BoxDecoration(
              color: transaction.type == TransactionType.income
                  ? AppTheme.success.withOpacity(0.2)
                  : AppTheme.error.withOpacity(0.2),
              borderRadius: BorderRadius.circular(10.r),
            ),
            child: Icon(
              transaction.type == TransactionType.income
                  ? Icons.arrow_downward_rounded
                  : Icons.arrow_upward_rounded,
              color: transaction.type == TransactionType.income
                  ? AppTheme.success
                  : AppTheme.error,
              size: 20.w,
            ),
          ),
          SizedBox(width: 12.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  transaction.title,
                  style: Theme.of(context).textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Text(
                  "${_formatDate(transaction.date)} • ${transaction.category}",
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: Colors.grey,
                  ),
                ),
              ],
            ),
          ),
          Text(
            "${transaction.type == TransactionType.income ? '+' : '-'}\$${transaction.amount.toStringAsFixed(0)}",
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
              color: transaction.type == TransactionType.income
                  ? AppTheme.success
                  : AppTheme.error,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }


  double _getTotalIncome() {
    return _recentTransactions
        .where((t) => t.type == TransactionType.income)
        .fold(0.0, (sum, t) => sum + t.amount);
  }

  double _getTotalExpenses() {
    return _recentTransactions
        .where((t) => t.type == TransactionType.expense)
        .fold(0.0, (sum, t) => sum + t.amount);
  }

  String _formatDate(DateTime date) {
    final now = DateTime.now();
    final difference = now.difference(date).inDays;
    
    if (difference == 0) {
      return "Today";
    } else if (difference == 1) {
      return "Yesterday";
    } else {
      return "${difference}d ago";
    }
  }

  Widget _buildFundingSection() {
    final totalFunding = _fundingSources.fold(0.0, (sum, source) => sum + source.amount);
    
    return GlassCard(
      child: Padding(
        padding: EdgeInsets.all(20.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Funding Information",
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            SizedBox(height: 16.h),
            
            // Total Funding
            Row(
              children: [
                Icon(
                  Icons.account_balance_rounded,
                  color: AppTheme.success,
                  size: 24.w,
                ),
                SizedBox(width: 12.w),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Total Funding",
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: Colors.white.withOpacity(0.8),
                        ),
                      ),
                      Text(
                        "\$${totalFunding.toStringAsFixed(0)}",
                        style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          color: AppTheme.success,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            
            SizedBox(height: 16.h),
            
            // Funding Sources List
            ..._fundingSources.map((source) => Padding(
              padding: EdgeInsets.only(bottom: 8.h),
              child: Row(
                children: [
                  Container(
                    width: 8.w,
                    height: 8.h,
                    decoration: BoxDecoration(
                      color: AppTheme.primaryBlue,
                      shape: BoxShape.circle,
                    ),
                  ),
                  SizedBox(width: 12.w),
                  Expanded(
                    child: Text(
                      source.sourceName,
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                  Text(
                    "\$${source.amount.toStringAsFixed(0)}",
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: AppTheme.success,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            )).toList(),
          ],
        ),
      ),
    );
  }

  void _downloadFinanceReport() async {
    try {
      // In a real implementation, this would call the backend API
      // GET /finance/{club_id}/transactions/download
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text('Finance report downloaded successfully!'),
          backgroundColor: AppTheme.success,
          behavior: SnackBarBehavior.floating,
        ),
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Error downloading report: $e'),
          backgroundColor: AppTheme.error,
          behavior: SnackBarBehavior.floating,
        ),
      );
    }
  }
}

class FundingSource {
  final String sourceName;
  final double amount;
  final DateTime dateAllotted;

  FundingSource({
    required this.sourceName,
    required this.amount,
    required this.dateAllotted,
  });
}

class TransactionData {
  final String title;
  final double amount;
  final TransactionType type;
  final DateTime date;
  final String category;

  TransactionData({
    required this.title,
    required this.amount,
    required this.type,
    required this.date,
    required this.category,
  });
}

class ExpenseCategory {
  final String label;
  final double value;
  final Color color;

  ExpenseCategory(this.label, this.value, this.color);
}

enum TransactionType { income, expense }
