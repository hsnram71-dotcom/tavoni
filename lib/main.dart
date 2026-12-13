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
                         Icon(icon, color: color, size: 22),
            ],
          ),
          Text(
            value,
            style: const TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.bold,
              color: AppColors.textDark,
            ),
          ),
          Text(
            subtitle,
            style: TextStyle(fontSize: 11, color: Colors.grey.shade500),
          ),
        ],
      ),
    );
  }
}

class AdminMembersTab extends StatefulWidget {
  final VoidCallback onRefresh;
  const AdminMembersTab({super.key, required this.onRefresh});

  @override
  State<AdminMembersTab> createState() => _AdminMembersTabState();
}

class _AdminMembersTabState extends State<AdminMembersTab> {
  String _sortBy = 'totalCapital';
  bool _showPendingOnly = false;

  @override
  Widget build(BuildContext context) {
    final List<Member> list = AppRepository.members
        .where((m) => _showPendingOnly ? !m.isApproved : m.isApproved)
        .toList();

    list.sort((a, b) {
      switch (_sortBy) {
        case 'initialCapital':
          return b.initialCapital.compareTo(a.initialCapital);
        case 'cashback':
          return b.cashbackEarned.compareTo(a.cashbackEarned);
        case 'name':
          return a.fullName.compareTo(b.fullName);
        default:
          return b.totalCapital.compareTo(a.totalCapital);
      }
    });

    final int pendingCount = AppRepository.members.where((m) => !m.isApproved).length;

    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(12),
          color: Colors.white,
          child: Row(
            children: [
              Expanded(
                child: DropdownButtonFormField<String>(
                  value: _sortBy,
                  decoration: const InputDecoration(
                    labelText: 'مرتب‌سازی بر اساس',
                    contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  ),
                  items: const [
                    DropdownMenuItem(value: 'totalCapital', child: Text('بیشترین سرمایه کل')),
                    DropdownMenuItem(value: 'initialCapital', child: Text('بیشترین آورده')),
                    DropdownMenuItem(value: 'cashback', child: Text('بیشترین کش‌بک')),
                    DropdownMenuItem(value: 'name', child: Text('نام عضو (الفبا)')),
                  ],
                  onChanged: (val) {
                    if (val != null) setState(() => _sortBy = val);
                  },
                ),
              ),
              const SizedBox(width: 8),
              FilterChip(
                selected: _showPendingOnly,
                label: Text('درخواست‌ها ($pendingCount)'),
                selectedColor: AppColors.goldAccent.withOpacity(0.4),
                onSelected: (val) => setState(() => _showPendingOnly = val),
              ),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
          child: SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              icon: const Icon(Icons.person_add),
              label: const Text('افزودن عضو جدید به تعاونی'),
              onPressed: () async {
                await Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const RegistrationFormScreen(
                      isVendor: false,
                      isAdminAdding: true,
                    ),
                  ),
                );
                setState(() {});
                widget.onRefresh();
              },
            ),
          ),
        ),
        Expanded(
          child: list.isEmpty
              ? const Center(child: Text('موردی برای نمایش وجود ندارد'))
              : ListView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: list.length,
                  itemBuilder: (context, index) {
                    final m = list[index];
                    return Card(
                      margin: const EdgeInsets.only(bottom: 12),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                      child: ExpansionTile(
                        leading: CircleAvatar(
                          backgroundColor: AppColors.primaryGreen,
                          child: Text(
                            m.fullName.isNotEmpty ? m.fullName[0] : '؟',
                            style: const TextStyle(color: Colors.white),
                          ),
                        ),
                        title: Text(
                          m.fullName,
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                        subtitle: Text(
                          'سرمایه کل: ${AppRepository.formatMoney(m.totalCapital)}',
                          style: const TextStyle(color: AppColors.primaryGreen, fontSize: 12),
                        ),
                        children: [
                          Padding(
                            padding: const EdgeInsets.all(16),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                _infoRow('کد ملی:', m.nationalId),
                                _infoRow('شماره تماس:', m.phone),
                                _infoRow('تاریخ تولد:', m.birthDate),
                                _infoRow('تاریخ عضویت:', m.joinDate),
                                _infoRow('کد پستی:', m.postalCode),
                                _infoRow('آدرس:', m.address),
                                const Divider(),
                                _infoRow('میزان آورده:', AppRepository.formatMoney(m.initialCapital)),
                                _infoRow('کش‌بک کسب‌شده:', AppRepository.formatMoney(m.cashbackEarned)),
                                if (!m.isApproved) ...[
                                  const SizedBox(height: 12),
                                  SizedBox(
                                    width: double.infinity,
                                    child: ElevatedButton.icon(
                                      style: ElevatedButton.styleFrom(
                                        backgroundColor: Colors.green.shade700,
                                      ),
                                      icon: const Icon(Icons.check_circle),
                                      label: const Text('تایید درخواست عضویت'),
                                      onPressed: () {
                                        setState(() => m.isApproved = true);
                                        widget.onRefresh();
                                      },
                                    ),
                                  ),
                                ],
                              ],
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
        ),
      ],
    );
  }
}

class AdminVendorsTab extends StatefulWidget {
  final VoidCallback onRefresh;
  const AdminVendorsTab({super.key, required this.onRefresh});

  @override
  State<AdminVendorsTab> createState() => _AdminVendorsTabState();
}

class _AdminVendorsTabState extends State<AdminVendorsTab> {
  String _sortBy = 'cashbackPercent';

  @override
  Widget build(BuildContext context) {
    final List<Vendor> list = [...AppRepository.vendors];
    list.sort((a, b) {
      if (_sortBy == 'cashbackPercent') {
        return b.buyerCashbackPercent.compareTo(a.buyerCashbackPercent);
      } else if (_sortBy == 'guild') {
        return a.guild.compareTo(b.guild);
      } else {
        return b.initialCapital.compareTo(a.initialCapital);
      }
    });

    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(12),
          color: Colors.white,
          child: DropdownButtonFormField<String>(
            value: _sortBy,
            decoration: const InputDecoration(
              labelText: 'مرتب‌سازی فروشندگان بر اساس',
              contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            ),
            items: const [
              DropdownMenuItem(value: 'cashbackPercent', child: Text('بالاترین درصد کش‌بک')),
              DropdownMenuItem(value: 'guild', child: Text('صنف شغلی')),
              DropdownMenuItem(value: 'capital', child: Text('میزان سرمایه آورده')),
            ],
            onChanged: (val) {
              if (val != null) setState(() => _sortBy = val);
            },
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
          child: SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              icon: const Icon(Icons.add_business),
              label: const Text('افزودن فروشنده / پذیرنده جدید'),
              onPressed: () async {
                await Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const RegistrationFormScreen(
                      isVendor: true,
                      isAdminAdding: true,
                    ),
                  ),
                );
                setState(() {});
                widget.onRefresh();
              },
            ),
          ),
        ),
        Expanded(
          child: ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: list.length,
            itemBuilder: (context, index) {
              final v = list[index];
              return Card(
                margin: const EdgeInsets.only(bottom: 12),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                child: ExpansionTile(
                  leading: CircleAvatar(
                    backgroundColor: AppColors.goldAccent,
                    child: const Icon(Icons.store, color: AppColors.textDark),
                  ),
                  title: Text(
                    '${v.storeName} (کد: ${v.id})',
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  subtitle: Text(
                    'صنف: ${v.guild} | کش‌بک خریدار: ${v.buyerCashbackPercent}%',
                    style: const TextStyle(fontSize: 12, color: AppColors.primaryGreen),
                  ),
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        children: [
                          _infoRow('نام مالک:', v.ownerName),
                          _infoRow('صنف:', v.guild),
                          _infoRow('درصد کش‌بک خریدار:', '${v.buyerCashbackPercent}%'),
                          _infoRow('درصد کش‌بک فروشنده:', '${v.vendorCashbackPercent}%'),
                          _infoRow('کد ملی:', v.nationalId),
                          _infoRow('شماره تماس:', v.phone),
                          _infoRow('تاریخ تولد:', v.birthDate),
                          _infoRow('تاریخ عضویت:', v.joinDate),
                          _infoRow('کد پستی:', v.postalCode),
                          _infoRow('آدرس:', v.address),
                          const Divider(),
                          _infoRow('میزان آورده:', AppRepository.formatMoney(v.initialCapital)),
                          _infoRow('سهم کش‌بک در صندوق:', AppRepository.formatMoney(v.vendorCashbackShare)),
                        ],
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}

class RegistrationFormScreen extends StatefulWidget {
  final bool isVendor;
  final bool isAdminAdding;

  const RegistrationFormScreen({
    super.key,
    required this.isVendor,
    required this.isAdminAdding,
  });

  @override
  State<RegistrationFormScreen> createState() => _RegistrationFormScreenState();
}

class _RegistrationFormScreenState extends State<RegistrationFormScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameCtrl = TextEditingController();
  final _storeNameCtrl = TextEditingController();
  final _guildCtrl = TextEditingController();
  final _nationalIdCtrl = TextEditingController();
  final _phoneCtrl = TextEditingController();
  final _addressCtrl = TextEditingController();
  final _postalCtrl = TextEditingController();
  final _birthDateCtrl = TextEditingController();
  final _capitalCtrl = TextEditingController();
  final _joinDateCtrl = TextEditingController(text: '1405/09/22');
  final _buyerCbCtrl = TextEditingController(text: '5');
  final _vendorCbCtrl = TextEditingController(text: '1.5');

  @override
  void dispose() {
    _nameCtrl.dispose();
    _storeNameCtrl.dispose();
    _guildCtrl.dispose();
    _nationalIdCtrl.dispose();
    _phoneCtrl.dispose();
    _addressCtrl.dispose();
    _postalCtrl.dispose();
    _birthDateCtrl.dispose();
    _capitalCtrl.dispose();
    _joinDateCtrl.dispose();
    _buyerCbCtrl.dispose();
    _vendorCbCtrl.dispose();
    super.dispose();
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;

    final double capital = double.tryParse(_capitalCtrl.text.replaceAll(',', '')) ?? 0;

    if (widget.isVendor) {
      final String newId = (1000 + AppRepository.vendors.length + 1).toString();
      AppRepository.vendors.add(
        Vendor(
          id: newId,
          storeName: _storeNameCtrl.text.trim(),
          ownerName: _nameCtrl.text.trim(),
          guild: _guildCtrl.text.trim(),
          nationalId: _nationalIdCtrl.text.trim(),
          phone: _phoneCtrl.text.trim(),
          address: _addressCtrl.text.trim(),
          postalCode: _postalCtrl.text.trim(),
          birthDate: _birthDateCtrl.text.trim(),
          initialCapital: capital,
          buyerCashbackPercent: double.tryParse(_buyerCbCtrl.text) ?? 5.0,
          vendorCashbackPercent: double.tryParse(_vendorCbCtrl.text) ?? 1.5,
          joinDate: _joinDateCtrl.text.trim(),
        ),
      );
    } else {
      AppRepository.members.add(
        Member(
          id: 'M${100 + AppRepository.members.length + 1}',
          fullName: _nameCtrl.text.trim(),
          nationalId: _nationalIdCtrl.text.trim(),
          phone: _phoneCtrl.text.trim(),
          address: _addressCtrl.text.trim(),
          postalCode: _postalCtrl.text.trim(),
          birthDate: _birthDateCtrl.text.trim(),
          initialCapital: capital,
          joinDate: _joinDateCtrl.text.trim(),
          isApproved: widget.isAdminAdding,
        ),
      );
    }

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          widget.isAdminAdding
              ? 'اطلاعات با موفقیت ثبت شد'
              : 'درخواست عضویت شما برای مدیر ارسال شد',
        ),
        backgroundColor: AppColors.primaryGreen,
      ),
    );
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.isVendor
              ? 'فرم ثبت فروشنده'
              : (widget.isAdminAdding ? 'افزودن عضو جدید' : 'فرم درخواست عضویت'),
        ),
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            if (widget.isVendor) ...[
              _field(_storeNameCtrl, 'نام فروشگاه', Icons.store),
              _field(_guildCtrl, 'صنف (مثلاً: پوشاک، سوپرمارکت...)', Icons.category),
            ],
            _field(_nameCtrl, 'نام و نام خانوادگی', Icons.person),
            _field(_nationalIdCtrl, 'کد ملی', Icons.badge, isNumber: true),
            _field(_phoneCtrl, 'شماره تماس', Icons.phone, isNumber: true),
            _field(_birthDateCtrl, 'تاریخ تولد (مثلاً 1370/01/01)', Icons.cake),
            _field(_postalCtrl, 'کد پستی', Icons.markunread_mailbox, isNumber: true),
            _field(_addressCtrl, 'آدرس دقیق', Icons.location_on, maxLines: 2),
            _field(_capitalCtrl, 'میزان سرمایه آورده (تومان)', Icons.attach_money, isNumber: true),
            _field(_joinDateCtrl, 'تاریخ عضویت', Icons.calendar_today),
            if (widget.isVendor) ...[
              const SizedBox(height: 8),
              Row(
                children: [
                  Expanded(
                    child: _field(_buyerCbCtrl, 'درصد کش‌بک خریدار (%)', Icons.percent, isNumber: true),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _field(_vendorCbCtrl, 'درصد کش‌بک فروشنده (%)', Icons.percent, isNumber: true),
                  ),
                ],
              ),
            ],
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: _submit,
              child: const Text('ثبت نهایی اطلاعات', style: TextStyle(fontSize: 16)),
            ),
          ],
        ),
      ),
    );
  }

  Widget _field(
    TextEditingController ctrl,
    String label,
    IconData icon, {
    bool isNumber = false,
    int maxLines = 1,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: TextFormField(
        controller: ctrl,
        maxLines: maxLines,
        keyboardType: isNumber ? TextInputType.number : TextInputType.text,
        validator: (v) => (v == null || v.trim().isEmpty) ? 'این فیلد الزامی است' : null,
        decoration: InputDecoration(
          labelText: label,
          prefixIcon: Icon(icon, color: AppColors.primaryGreen),
        ),
      ),
    );
  }
}

class MemberDashboardScreen extends StatefulWidget {
  const MemberDashboardScreen({super.key});

  @override
  State<MemberDashboardScreen> createState() => _MemberDashboardScreenState();
}

class _MemberDashboardScreenState extends State<MemberDashboardScreen> {
  Member get currentMember => AppRepository.members.first;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('پنل عضو: ${currentMember.fullName}'),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () => Navigator.pop(context),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [AppColors.primaryGreen, AppColors.darkEmerald],
                ),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: AppColors.goldAccent, width: 1.5),
              ),
              child: Column(
                children: [
                  const Text(
                    'مجموع دارایی شما در تعاونی',
                    style: TextStyle(color: Colors.white70, fontSize: 14),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    AppRepository.formatMoney(currentMember.totalCapital),
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const Divider(color: Colors.white24, height: 28),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                          const Text(
                            'سرمایه آورده',
                            style: TextStyle(color: Colors.white70, fontSize: 12),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            AppRepository.formatMoney(currentMember.initialCapital),
                            style: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                      Container(width: 1, height: 35, color: Colors.white24),
                      Column(
                        children: [
                          const Text(
                            'کش‌بک کسب‌شده',
                            style: TextStyle(color: AppColors.goldAccent, fontSize: 12),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            AppRepository.formatMoney(currentMember.cashbackEarned),
                            style: const TextStyle(
                              color: AppColors.goldAccent,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 28),
            ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.goldAccent,
                foregroundColor: AppColors.textDark,
                padding: const EdgeInsets.symmetric(vertical: 18),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              ),
              icon: const Icon(Icons.qr_code_scanner, size: 28),
              label: const Text(
                'خرید از فروشگاه (اسکن QR / ورود کد)',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
              onPressed: () async {
                await Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => PurchaseScannerScreen(member: currentMember),
                  ),
                );
                setState(() {});
              },
            ),
            const SizedBox(height: 16),
            OutlinedButton.icon(
              style: OutlinedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 15),
                side: const BorderSide(color: AppColors.primaryGreen, width: 1.5),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              ),
              icon: const Icon(Icons.person_add_alt_1, color: AppColors.primaryGreen),
              label: const Text(
                'ثبت درخواست عضویت جدید',
                style: TextStyle(color: AppColors.primaryGreen, fontWeight: FontWeight.bold),
              ),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const RegistrationFormScreen(
                      isVendor: false,
                      isAdminAdding: false,
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

class PurchaseScannerScreen extends StatefulWidget {
  final Member member;
  const PurchaseScannerScreen({super.key, required this.member});

  @override
  State<PurchaseScannerScreen> createState() => _PurchaseScannerScreenState();
}

class _PurchaseScannerScreenState extends State<PurchaseScannerScreen> {
  final _storeIdCtrl = TextEditingController();
  final _amountCtrl = TextEditingController();
  bool _isCameraActive = true;

  @override
  void dispose() {
    _storeIdCtrl.dispose();
    _amountCtrl.dispose();
    super.dispose();
  }

  void _processPurchase() {
    final String storeCode = _storeIdCtrl.text.trim();
    final double amount = double.tryParse(_amountCtrl.text.replaceAll(',', '')) ?? 0;

    if (storeCode.isEmpty || amount <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('لطفاً کد فروشگاه و مبلغ خرید را معتبر وارد کنید')),
      );
      return;
    }

    final int vendorIndex = AppRepository.vendors.indexWhere((v) => v.id == storeCode);
    if (vendorIndex == -1) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('فروشگاهی با این کد در سامانه یافت نشد (کدهای نمونه: 1001 یا 1002)'),
        ),
      );
      return;
    }

    final Vendor vendor = AppRepository.vendors[vendorIndex];
    final double buyerCashback = amount * (vendor.buyerCashbackPercent / 100);
    final double vendorCashback = amount * (vendor.vendorCashbackPercent / 100);

    widget.member.cashbackEarned += buyerCashback;
    vendor.vendorCashbackShare += vendorCashback;

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('خرید با موفقیت ثبت شد'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('فروشگاه: ${vendor.storeName}'),
            Text('مبلغ خرید: ${AppRepository.formatMoney(amount)}'),
            const Divider(),
            Text(
              'کش‌بک واریزی به حساب شما (${vendor.buyerCashbackPercent}%): ${AppRepository.formatMoney(buyerCashback)}',
              style: const TextStyle(color: AppColors.primaryGreen, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 6),
            Text(
              'کش‌بک سهم فروشنده در صندوق (${vendor.vendorCashbackPercent}%): ${AppRepository.formatMoney(vendorCashback)}',
              style: const TextStyle(fontSize: 12),
            ),
          ],
        ),
        actions: [
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              Navigator.pop(context);
            },
            child: const Text('تایید و بازگشت'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('اسکن کد فروشگاه و ثبت خرید')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Container(
              height: 240,
              decoration: BoxDecoration(
                color: Colors.black,
                borderRadius: BorderRadius.circular(18),
                border: Border.all(color: AppColors.goldAccent, width: 2),
              ),
              clipBehavior: Clip.hardEdge,
              child: _isCameraActive
                  ? MobileScanner(
                      onDetect: (capture) {
                        final barcodes = capture.barcodes;
                        if (barcodes.isNotEmpty && barcodes.first.rawValue != null) {
                          setState(() {
                            _storeIdCtrl.text = barcodes.first.rawValue!;
                            _isCameraActive = false;
                          });
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text('کد فروشگاه اسکن شد: ${_storeIdCtrl.text}'),
                              backgroundColor: AppColors.primaryGreen,
                            ),
                          );
                        }
                      },
                    )
                  : Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Icon(Icons.check_circle, color: Colors.greenAccent, size: 48),
                          const SizedBox(height: 8),
                          Text(
                            'کد اسکن شد: ${_storeIdCtrl.text}',
                            style: const TextStyle(color: Colors.white),
                          ),
                          TextButton(
                            onPressed: () => setState(() => _isCameraActive = true),
                            child: const Text(
                              'اسکن مجدد',
                              style: TextStyle(color: AppColors.goldAccent),
                            ),
                          ),
                        ],
                      ),
                    ),
            ),
            const SizedBox(height: 16),
            const Center(
              child: Text(
                'دوربین را مقابل QR کد فروشگاه بگیرید یا کد فروشگاه را دستی وارد کنید',
                style: TextStyle(fontSize: 12, color: Colors.grey),
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _storeIdCtrl,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'شماره / کد فروشگاه (مثلاً 1001)',
                prefixIcon: Icon(Icons.store, color: AppColors.primaryGreen),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _amountCtrl,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'مبلغ کل خرید (تومان)',
                prefixIcon: Icon(Icons.payments, color: AppColors.primaryGreen),
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton.icon(
              icon: const Icon(Icons.check),
              label: const Text('ثبت خرید و محاسبه کش‌بک', style: TextStyle(fontSize: 16)),
              onPressed: _processPurchase,
            ),
          ],
        ),
      ),
    );
  }
}

class VendorDashboardScreen extends StatelessWidget {
  const VendorDashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final Vendor vendor = AppRepository.vendors.first;

    return Scaffold(
      appBar: AppBar(
        title: Text('پنل فروشنده: ${vendor.storeName}'),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () => Navigator.pop(context),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Container(
              padding: const EdgeInsets.all(22),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [AppColors.primaryGreen, AppColors.darkEmerald],
                ),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: AppColors.goldAccent, width: 1.5),
              ),
              child: Column(
                children: [
                  Text(
                    'صنف: ${vendor.guild}',
                    style: const TextStyle(color: AppColors.goldAccent, fontSize: 13),
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    'سهم کش‌بک شما در صندوق تعاونی',
                    style: TextStyle(color: Colors.white70, fontSize: 14),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    AppRepository.formatMoney(vendor.vendorCashbackShare),
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const Divider(color: Colors.white24, height: 28),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      Text(
                        'کش‌بک خریدار: ${vendor.buyerCashbackPercent}%',
                        style: const TextStyle(color: Colors.white, fontSize: 13),
                      ),
                      Text(
                        'کش‌بک فروشنده: ${vendor.vendorCashbackPercent}%',
                        style: const TextStyle(color: Colors.white, fontSize: 13),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: Colors.grey.shade300),
              ),
              child: Column(
                children: [
                  const Icon(Icons.qr_code_2, size: 120, color: AppColors.textDark),
                  const SizedBox(height: 12),
                  Text(
                    'کد اختصاصی پذیرنده: ${vendor.id}',
                    style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 6),
                  const Text(
                    'اعضا می‌توانند این کد را هنگام خرید اسکن یا وارد کنند',
                    style: TextStyle(fontSize: 12, color: Colors.grey),
                    textAlign: TextAlign.center,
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

Widget _infoRow(String label, String value) {
  return Padding(
    padding: const EdgeInsets.symmetric(vertical: 4),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: TextStyle(color: Colors.grey.shade700, fontSize: 13)),
        Flexible(
          child: Text(
            value,
            style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13),
            textAlign: TextAlign.left,
          ),
        ),
      ],
    ),
  );
}
