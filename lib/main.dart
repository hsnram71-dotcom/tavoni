import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:intl/intl.dart' as intl;

void main() {
  runApp(const TaavoniApp());
}

// پالت رنگی شیک سازمانی
class AppColors {
  static const Color primaryGreen = Color(0xFF0B6E4F);
  static const Color darkEmerald = Color(0xFF074A35);
  static const Color creamBg = Color(0xFFF7F5EF);
  static const Color goldAccent = Color(0xFFD4A94F);
  static const Color cardWhite = Color(0xFFFFFFFF);
  static const Color textDark = Color(0xFF1E293B);
}

// مدل داده عضو
class Member {
  String id;
  String fullName;
  String nationalId;
  String phone;
  String address;
  String postalCode;
  String birthDate;
  double initialCapital; // سرمایه آورده
  double cashbackEarned; // کش‌بک کسب شده
  String joinDate;
  bool isApproved;

  Member({
    required this.id,
    required this.fullName,
    required this.nationalId,
    required this.phone,
    required this.address,
    required this.postalCode,
    required this.birthDate,
    required this.initialCapital,
    this.cashbackEarned = 0,
    required this.joinDate,
    this.isApproved = true,
  });

  double get totalCapital => initialCapital + cashbackEarned;
}

// مدل داده فروشنده
class Vendor {
  String id; // کد فروشگاه (برای اسکن یا ورود دستی)
  String storeName;
  String ownerName;
  String guild; // صنف
  String nationalId;
  String phone;
  String address;
  String postalCode;
  String birthDate;
  double initialCapital; // آورده اولیه
  double vendorCashbackShare; // سهم کش‌بک فروشنده در صندوق
  double buyerCashbackPercent; // درصد کش‌بک خریدار
  double vendorCashbackPercent; // درصد کش‌بک فروشنده
  String joinDate;

  Vendor({
    required this.id,
    required this.storeName,
    required this.ownerName,
    required this.guild,
    required this.nationalId,
    required this.phone,
    required this.address,
    required this.postalCode,
    required this.birthDate,
    required this.initialCapital,
    this.vendorCashbackShare = 0,
    required this.buyerCashbackPercent,
    required this.vendorCashbackPercent,
    required this.joinDate,
  });
}

// مخزن داده‌های نمونه در حافظه برنامه
class AppRepository {
  static List<Member> members = [
    Member(
      id: 'M101',
      fullName: 'علی رضایی',
      nationalId: '2291234567',
      phone: '09171112233',
      address: 'شیراز، معالی‌آباد، کوچه ۱۰',
      postalCode: '7188811111',
      birthDate: '1368/05/12',
      initialCapital: 15000000,
      cashbackEarned: 1250000,
      joinDate: '1405/08/01',
      isApproved: true,
    ),
    Member(
      id: 'M102',
      fullName: 'سارا محمدی',
      nationalId: '2289876543',
      phone: '09174445566',
      address: 'شیراز، ستارخان، پلاک ۴۲',
      postalCode: '7177722222',
      birthDate: '1372/11/20',
      initialCapital: 25000000,
      cashbackEarned: 2100000,
      joinDate: '1405/08/10',
      isApproved: true,
    ),
    Member(
      id: 'M103',
      fullName: 'امیرحسین کریمی',
      nationalId: '2295556677',
      phone: '09178889900',
      address: 'شیراز، فرهنگ‌شهر',
      postalCode: '7166633333',
      birthDate: '1375/02/15',
      initialCapital: 10000000,
      cashbackEarned: 0,
      joinDate: '1405/09/18',
      isApproved: false, // در انتظار تایید مدیر
    ),
  ];

  static List<Vendor> vendors = [
    Vendor(
      id: '1001',
      storeName: 'هایپرمارکت بزرگ پارس',
      ownerName: 'مهدی کاظمی',
      guild: 'مواد غذایی و پروتئینی',
      nationalId: '2293334455',
      phone: '09173004050',
      address: 'شیراز، بلوار چمران',
      postalCode: '7194612345',
      birthDate: '1362/04/10',
      initialCapital: 50000000,
      vendorCashbackShare: 1800000,
      buyerCashbackPercent: 4.0,
      vendorCashbackPercent: 1.5,
      joinDate: '1405/08/02',
    ),
    Vendor(
      id: '1002',
      storeName: 'پوشاک و بوتیک گلستان',
      ownerName: 'زهرا نادری',
      guild: 'پوشاک',
      nationalId: '2281122334',
      phone: '09176007080',
      address: 'شیراز، خیابان عفیف‌آباد',
      postalCode: '7183654321',
      birthDate: '1370/07/07',
      initialCapital: 30000000,
      vendorCashbackShare: 950000,
      buyerCashbackPercent: 6.0,
      vendorCashbackPercent: 2.0,
      joinDate: '1405/08/15',
    ),
  ];

  static String formatMoney(double amount) {
    final formatter = intl.NumberFormat('#,###');
    return '${formatter.format(amount.round())} تومان';
  }
}

class TaavoniApp extends StatelessWidget {
  const TaavoniApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'سامانه هوشمند تعاونی',
      debugShowCheckedModeBanner: false,
      locale: const Locale('fa', 'IR'),
      supportedLocales: const [Locale('fa', 'IR')],
      localizationsDelegates: const [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      theme: ThemeData(
        scaffoldBackgroundColor: AppColors.creamBg,
        primaryColor: AppColors.primaryGreen,
        colorScheme: ColorScheme.fromSeed(
          seedColor: AppColors.primaryGreen,
          primary: AppColors.primaryGreen,
          secondary: AppColors.goldAccent,
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: AppColors.primaryGreen,
          foregroundColor: Colors.white,
          elevation: 0,
          centerTitle: true,
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.primaryGreen,
            foregroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 20),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14),
            ),
          ),
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: Colors.white,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(color: Colors.grey.shade300),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(color: Colors.grey.shade300),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: AppColors.primaryGreen, width: 2),
          ),
        ),
      ),
      home: const RoleSelectionScreen(),
    );
  }
}

// ==========================================
// صفحه ۱: انتخاب نقش ورود (مدیر / عضو / فروشنده)
// ==========================================
class RoleSelectionScreen extends StatelessWidget {
  const RoleSelectionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [AppColors.primaryGreen, AppColors.darkEmerald],
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.12),
                    shape: BoxShape.circle,
                    border: Border.all(color: AppColors.goldAccent, width: 2),
                  ),
                  child: const Icon(
                    Icons.account_balance,
                    size: 64,
                    color: AppColors.goldAccent,
                  ),
                ),
                const SizedBox(height: 20),
                const Text(
                  'سامانه مدیریت تعاونی و کش‌بک',
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'لطفاً نقش خود را برای ورود انتخاب کنید',
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.white.withOpacity(0.85),
                  ),
                ),
                const SizedBox(height: 40),
                _buildRoleCard(
                  context,
                  title: 'ورود به پنل مدیر تعاونی',
                  subtitle: 'مدیریت سرمایه کل، اعضا، فروشندگان و تایید درخواست‌ها',
                  icon: Icons.admin_panel_settings,
                  accent: AppColors.goldAccent,
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const AdminMainScreen()),
                  ),
                ),
                const SizedBox(height: 16),
                _buildRoleCard(
                  context,
                  title: 'ورود به پنل عضو تعاونی',
                  subtitle: 'مشاهده آورده، کش‌بک شخصی، اسکن خرید و درخواست عضویت',
                  icon: Icons.person_pin,
                  accent: AppColors.primaryGreen,
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const MemberDashboardScreen()),
                  ),
                ),
                const SizedBox(height: 16),
                _buildRoleCard(
                  context,
                  title: 'ورود به پنل فروشنده / پذیرنده',
                  subtitle: 'مشاهده سهم کش‌بک فروشگاه و کد اختصاصی پذیرش',
                  icon: Icons.storefront,
                  accent: Colors.teal.shade700,
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const VendorDashboardScreen()),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildRoleCard(
    BuildContext context, {
    required String title,
    required String subtitle,
    required IconData icon,
    required Color accent,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(18),
      child: Container(
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: AppColors.creamBg,
          borderRadius: BorderRadius.circular(18),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.18),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: accent.withOpacity(0.15),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Icon(icon, color: AppColors.primaryGreen, size: 30),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textDark,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    subtitle,
                    style: TextStyle(fontSize: 12, color: Colors.grey.shade700),
                  ),
                ],
              ),
            ),
            const Icon(Icons.arrow_forward_ios, size: 16, color: AppColors.primaryGreen),
          ],
        ),
      ),
    );
  }
}

// ==========================================
// صفحه ۲: پنل اصلی مدیر (دارای ۳ تب: داشبورد، اعضا، فروشندگان)
// ==========================================
class AdminMainScreen extends StatefulWidget {
  const AdminMainScreen({super.key});

  @override
  State<AdminMainScreen> createState() => _AdminMainScreenState();
}

class _AdminMainScreenState extends State<AdminMainScreen> {
  int _selectedIndex = 0;

  void _refresh() => setState(() {});

  @override
  Widget build(BuildContext context) {
    final pages = [
      AdminDashboardTab(onRefresh: _refresh),
      AdminMembersTab(onRefresh: _refresh),
      AdminVendorsTab(onRefresh: _refresh),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('پنل مدیریت تعاونی'),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            tooltip: 'تغییر نقش',
            onPressed: () => Navigator.pop(context),
          )
        ],
      ),
      body: pages[_selectedIndex],
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        backgroundColor: Colors.white,
        indicatorColor: AppColors.goldAccent.withOpacity(0.35),
        onDestinationSelected: (idx) => setState(() => _selectedIndex = idx),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.dashboard_outlined),
            selectedIcon: Icon(Icons.dashboard, color: AppColors.primaryGreen),
            label: 'داشبورد',
          ),
          NavigationDestination(
            icon: Icon(Icons.people_outline),
            selectedIcon: Icon(Icons.people, color: AppColors.primaryGreen),
            label: 'اعضا',
          ),
          NavigationDestination(
            icon: Icon(Icons.store_outlined),
            selectedIcon: Icon(Icons.store, color: AppColors.primaryGreen),
            label: 'فروشندگان',
          ),
        ],
      ),
    );
  }
}

// --- تب داشبورد مدیر ---
class AdminDashboardTab extends StatelessWidget {
  final VoidCallback onRefresh;
  const AdminDashboardTab({super.key, required this.onRefresh});

  @override
  Widget build(BuildContext context) {
    final approvedMembers = AppRepository.members.where((m) => m.isApproved).toList();
    final pendingCount = AppRepository.members.where((m) => !m.isApproved).length;

    double totalMemberInitial =
        approvedMembers.fold(0, (sum, m) => sum + m.initialCapital);
    double totalVendorInitial =
        AppRepository.vendors.fold(0, (sum, v) => sum + v.initialCapital);
    double totalInitialCapital = totalMemberInitial + totalVendorInitial;

    double totalMemberCashback =
        approvedMembers.fold(0, (sum, m) => sum + m.cashbackEarned);
    double totalVendorCashback =
        AppRepository.vendors.fold(0, (sum, v) => sum + v.vendorCashbackShare);
    double totalCashback = totalMemberCashback + totalVendorCashback;

    // سرمایه کل شرکت = کش‌بک کل + سرمایه آورده
    double grandTotalCapital = totalCashback + totalInitialCapital;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // کارت ویژه سرمایه کل شرکت
          Container(
            padding: const EdgeInsets.all(22),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [AppColors.primaryGreen, AppColors.darkEmerald],
              ),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: AppColors.goldAccent, width: 1.5),
              boxShadow: [
                BoxShadow(
                  color: AppColors.primaryGreen.withOpacity(0.3),
                  blurRadius: 12,
                  offset: const Offset(0, 6),
                )
              ],
            ),
            child: Column(
              children: [
                const Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.account_balance_wallet, color: AppColors.goldAccent),
                    SizedBox(width: 8),
                    Text(
                      'سرمایه کل شرکت تعاونی',
                      style: TextStyle(color: Colors.white70, fontSize: 15),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Text(
                  AppRepository.formatMoney(grandTotalCapital),
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.12),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Text(
                    'حاصل جمع: سرمایه آورده + کش‌بک کل صندوق',
                    style: TextStyle(color: AppColors.goldAccent, fontSize: 11),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),

          // کارت‌های آمار ۲ ستونه
          GridView.count(
            crossAxisCount: 2,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            mainAxisSpacing: 12,
            crossAxisSpacing: 12,
            childAspectRatio: 1.35,
            children: [
              _statCard(
                title: 'کش‌بک کل صندوق',
                value: AppRepository.formatMoney(totalCashback),
                subtitle: 'سهم اعضا و فروشندگان',
                icon: Icons.savings,
                color: Colors.amber.shade800,
              ),
              _statCard(
                title: 'سرمایه آورده اعضا',
                value: AppRepository.formatMoney(totalInitialCapital),
                subtitle: 'مجموع واریزی اولیه',
                icon: Icons.monetization_on,
                color: AppColors.primaryGreen,
              ),
              _statCard(
                title: 'تعداد اعضا',
                value: '${approvedMembers.length} نفر',
                subtitle: pendingCount > 0 ? '$pendingCount درخواست جدید' : 'همه تایید شده',
                icon: Icons.groups,
                color: Colors.blue.shade800,
              ),
              _statCard(
                title: 'تعداد فروشگاه‌ها',
                value: '${AppRepository.vendors.length} فروشگاه',
                subtitle: 'پذیرندگان فعال کش‌بک',
                icon: Icons.storefront,
                color: Colors.teal.shade800,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _statCard({
    required String title,
    required String value,
    required String subtitle,
    required IconData icon,
    required Color color,
  }) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.cardWhite,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  title,
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: Colors.grey.shade700,
                  ),
                ),
              ),
       
