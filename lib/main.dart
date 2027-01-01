import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // UI preview: Firebase activation is intentionally deferred until auth and rules are ready.
  SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
    statusBarColor: Colors.transparent,
    statusBarIconBrightness: Brightness.dark,
    systemNavigationBarColor: paper,
    systemNavigationBarIconBrightness: Brightness.dark,
  ));

  runApp(const ArraudhohSantriPayApp());
}

const Color forest = Color(0xFF064E3B);
const Color green = Color(0xFF087A55);
const Color gold = Color(0xFFD6A72C);
const Color paper = Color(0xFFF0F4EF);
const Color ink = Color(0xFF18352B);

class ArraudhohSantriPayApp extends StatelessWidget {
  const ArraudhohSantriPayApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Arraudhoh SantriPay',
        theme: ThemeData(
          useMaterial3: true,
          scaffoldBackgroundColor: paper,
          colorScheme: ColorScheme.fromSeed(seedColor: forest, primary: forest),
          fontFamily: 'Roboto',
          appBarTheme: const AppBarTheme(backgroundColor: Colors.transparent, foregroundColor: forest, elevation: 0),
          inputDecorationTheme: InputDecorationTheme(
            filled: true, fillColor: Colors.white.withOpacity(.82),
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(17), borderSide: BorderSide.none),
            enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(17), borderSide: const BorderSide(color: Color(0xFFDCE7DF))),
            focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(17), borderSide: const BorderSide(color: green, width: 1.5)),
          ),
          filledButtonTheme: FilledButtonThemeData(style: FilledButton.styleFrom(
            backgroundColor: forest, foregroundColor: Colors.white,
            minimumSize: const Size(0, 50),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(17)),
          )),
          snackBarTheme: const SnackBarThemeData(behavior: SnackBarBehavior.floating, backgroundColor: forest),
          bottomSheetTheme: const BottomSheetThemeData(backgroundColor: paper, showDragHandle: true),

        ),
        home: const RoleSelectionPage(),
      );
}

enum UserRole { santri, waliSantri, admin }

extension UserRoleInfo on UserRole {
  String get label => switch (this) {
        UserRole.santri => 'Santri',
        UserRole.waliSantri => 'Wali Santri',
        UserRole.admin => 'Admin',
      };

  IconData get icon => switch (this) {
        UserRole.santri => Icons.school_rounded,
        UserRole.waliSantri => Icons.family_restroom_rounded,
        UserRole.admin => Icons.admin_panel_settings_rounded,
      };

  String get description => switch (this) {
        UserRole.santri => 'Akses saldo dan aktivitas kartu santri',
        UserRole.waliSantri => 'Pantau informasi dan kebutuhan putra-putri',
        UserRole.admin => 'Kelola data dan pantau aktivitas aplikasi',
      };
}

class BrandMark extends StatelessWidget {
  const BrandMark({super.key, this.size = 64});
  final double size;
  @override
  Widget build(BuildContext context) => Container(
    width: size, height: size, padding: EdgeInsets.all(size * .065),
    decoration: BoxDecoration(
      shape: BoxShape.circle, color: Colors.white,
      border: Border.all(color: gold, width: 1.5),
      boxShadow: [BoxShadow(color: forest.withOpacity(.19), blurRadius: 22, offset: const Offset(0, 7))],
    ),
    child: ClipOval(child: Image.asset('assets/logo_arraudhoh.png', fit: BoxFit.contain)),
  );
}

class AmbientBackground extends StatelessWidget {
  const AmbientBackground({super.key, required this.child});
  final Widget child;
  @override
  Widget build(BuildContext context) => Stack(
    fit: StackFit.expand, children: [
      const DecoratedBox(decoration: BoxDecoration(gradient: LinearGradient(
        colors: [Color(0xFFDCEDE3), Color(0xFFF5F7F2), Color(0xFFE8EEE4)],
        begin: Alignment.topLeft, end: Alignment.bottomRight,
      ))),
      Positioned(top: -150, right: -130, child: Container(width: 340, height: 340, decoration: const BoxDecoration(
        shape: BoxShape.circle, gradient: RadialGradient(colors: [Color(0x8063B79A), Color(0x0063B79A)]),
      ))),
      Positioned(bottom: -80, left: -100, child: Container(width: 300, height: 300, decoration: const BoxDecoration(
        shape: BoxShape.circle, gradient: RadialGradient(colors: [Color(0x45D6A72C), Color(0x00D6A72C)]),
      ))),
      child,
    ],
  );
}

class GlassCard extends StatelessWidget {
  const GlassCard({super.key, required this.child, this.padding = const EdgeInsets.all(18), this.radius = 24});
  final Widget child;
  final EdgeInsets padding;
  final double radius;
  @override
  Widget build(BuildContext context) => Container(
    decoration: BoxDecoration(borderRadius: BorderRadius.circular(radius), boxShadow: [
      BoxShadow(color: forest.withOpacity(.055), blurRadius: 24, offset: const Offset(0, 9)),
    ]),
    child: ClipRRect(borderRadius: BorderRadius.circular(radius), child: BackdropFilter(
      filter: ImageFilter.blur(sigmaX: 16, sigmaY: 16),
      child: Container(
        padding: padding,
        decoration: BoxDecoration(
          gradient: LinearGradient(colors: [Colors.white.withOpacity(.91), Colors.white.withOpacity(.64)], begin: Alignment.topLeft, end: Alignment.bottomRight),
          borderRadius: BorderRadius.circular(radius), border: Border.all(color: Colors.white.withOpacity(.88)),
        ),
        child: child,
      ),
    )),
  );
}

class EmeraldPanel extends StatelessWidget {
  const EmeraldPanel({super.key, required this.child, this.padding = const EdgeInsets.all(22)});
  final Widget child;
  final EdgeInsets padding;
  @override
  Widget build(BuildContext context) => Container(
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(28),
      boxShadow: [BoxShadow(color: forest.withOpacity(.25), blurRadius: 25, offset: const Offset(0, 12))],
    ),
    child: ClipRRect(borderRadius: BorderRadius.circular(28), child: Stack(children: [
      const Positioned.fill(child: DecoratedBox(decoration: BoxDecoration(
        gradient: LinearGradient(colors: [Color(0xFF148A64), Color(0xFF064E3B), Color(0xFF062A23)], stops: [0, .55, 1], begin: Alignment.topLeft, end: Alignment.bottomRight),
      ))),
      Positioned(top: -90, right: -55, child: Container(width: 225, height: 225, decoration: const BoxDecoration(
        shape: BoxShape.circle, gradient: RadialGradient(colors: [Color(0x77E0C369), Color(0x00E0C369)]),
      ))),
      Positioned(right: -60, bottom: -110, child: Container(width: 260, height: 260, decoration: BoxDecoration(
        shape: BoxShape.circle, border: Border.all(color: Colors.white.withOpacity(.16), width: 35),
      ))),
      Container(padding: padding, decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(28), border: Border.all(color: Colors.white.withOpacity(.27)),
      ), child: child),
    ])),
  );
}

class RoleSelectionPage extends StatelessWidget {
  const RoleSelectionPage({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(
    body: AmbientBackground(child: SafeArea(child: ListView(
      padding: const EdgeInsets.fromLTRB(22, 20, 22, 26),
      children: [
        EmeraldPanel(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          const Row(children: [
            BrandMark(size: 58), SizedBox(width: 12),
            Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text('ARRAUDHOH', style: TextStyle(color: Colors.white, letterSpacing: 1.7, fontSize: 13, fontWeight: FontWeight.w800)),
              Text('SantriPay', style: TextStyle(color: Color(0xFFFFE19A), fontSize: 23, fontWeight: FontWeight.w900)),
            ])),
          ]),
          const SizedBox(height: 36),
          const Text('Satu tempat untuk\nsetiap kebutuhan santri.', style: TextStyle(fontSize: 28, height: 1.12, fontWeight: FontWeight.w800, color: Colors.white, letterSpacing: -.7)),
          const SizedBox(height: 12),
          const Text('Kelola saldo, pantau pengeluaran, dan terhubung dengan pondok.', style: TextStyle(color: Colors.white70, height: 1.5, fontSize: 13)),
          const SizedBox(height: 24),
          Row(children: [
            Container(width: 8, height: 8, decoration: const BoxDecoration(shape: BoxShape.circle, color: Color(0xFFFFD98A))),
            const SizedBox(width: 8),
            const Text('Pratinjau aplikasi', style: TextStyle(color: Colors.white70, fontSize: 11)),
          ]),
        ])),
        const SizedBox(height: 27),
        const Text('Masuk sebagai', style: TextStyle(color: ink, fontSize: 23, fontWeight: FontWeight.w800, letterSpacing: -.5)),
        const SizedBox(height: 7),
        const Text('Pilih jenis akun yang sesuai.', style: TextStyle(color: Colors.black54, fontSize: 13)),
        const SizedBox(height: 15),
        ...UserRole.values.map((role) => Padding(padding: const EdgeInsets.only(bottom: 11), child: InkWell(
          borderRadius: BorderRadius.circular(24),
          onTap: () { HapticFeedback.selectionClick(); Navigator.push(context, MaterialPageRoute(builder: (_) => LoginPage(role: role))); },
          child: GlassCard(padding: const EdgeInsets.all(15), child: Row(children: [
            Container(width: 54, height: 54, decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(17), gradient: const LinearGradient(colors: [Color(0xFFD5EBDD), Color(0xFFF0F6ED)]),
            ), child: Icon(role.icon, color: forest, size: 27)),
            const SizedBox(width: 14),
            Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(role.label, style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w800, color: ink)),
              const SizedBox(height: 4),
              Text(role.description, style: const TextStyle(fontSize: 12, color: Colors.black54, height: 1.3)),
            ])),
            const SizedBox(width: 8), const Icon(Icons.arrow_forward_rounded, color: green, size: 20),
          ])),
        ))),
        const SizedBox(height: 13),
        const Text('Pondok Pesantren Arraudhoh · Bogor', textAlign: TextAlign.center, style: TextStyle(color: Colors.black54, fontSize: 11)),
      ],
    ))),
  );
}

class LoginPage extends StatefulWidget {
  const LoginPage({super.key, required this.role});
  final UserRole role;

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final username = TextEditingController();
  final password = TextEditingController();
  bool obscure = true;

  @override
  void dispose() {
    username.dispose();
    password.dispose();
    super.dispose();
  }

  void signIn({bool preview = false}) {
    if (!preview && (username.text.trim().isEmpty || password.text.isEmpty)) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Isi nama pengguna dan kata sandi terlebih dahulu.'),
        ),
      );
      return;
    }

    // Prototipe: kredensial dan role belum diverifikasi oleh server.
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(
        builder: (_) => HomeShell(
          role: widget.role,
          username: preview ? 'Pengguna demo' : username.text.trim(),
        ),
      ),
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(
          title: Text('Masuk sebagai ${widget.role.label}'),
          backgroundColor: paper,
        ),
        body: AmbientBackground(child: SafeArea(
          child: ListView(
            padding: const EdgeInsets.fromLTRB(24, 22, 24, 28),
            children: [
              const Align(alignment: Alignment.centerLeft, child: BrandMark(size: 76)),
              const SizedBox(height: 22),
              Text(
                'Selamat datang, ${widget.role.label}',
                style: const TextStyle(
                  color: forest,
                  fontSize: 23,
                  fontWeight: FontWeight.w900,
                ),
              ),
              const SizedBox(height: 7),
              const Text(
                'Masukkan data akun untuk melanjutkan.',
                style: TextStyle(color: Colors.black54, fontSize: 13),
              ),
              const SizedBox(height: 25),
              TextField(
                controller: username,
                textInputAction: TextInputAction.next,
                decoration: const InputDecoration(
                  labelText: 'Username / ID akun',
                  prefixIcon: Icon(Icons.person_outline),
                  filled: true,
                  fillColor: Colors.white,

                ),
              ),
              const SizedBox(height: 14),
              TextField(
                controller: password,
                obscureText: obscure,
                onSubmitted: (_) => signIn(),
                decoration: InputDecoration(
                  labelText: 'Kata sandi',
                  prefixIcon: const Icon(Icons.lock_outline),
                  filled: true,
                  fillColor: Colors.white,

                  suffixIcon: IconButton(
                    onPressed: () => setState(() => obscure = !obscure),
                    icon: Icon(
                      obscure
                          ? Icons.visibility_outlined
                          : Icons.visibility_off_outlined,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 22),
              SizedBox(
                height: 52,
                child: FilledButton(
                  onPressed: () => signIn(),
                  style: FilledButton.styleFrom(
                    backgroundColor: forest,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                  child: const Text(
                    'Masuk ke pratinjau',
                    style: TextStyle(fontWeight: FontWeight.w800),
                  ),
                ),
              ),
              const SizedBox(height: 8),
              TextButton(onPressed: () => signIn(preview: true), child: const Text('Lihat demo tanpa akun')),
              const SizedBox(height: 10),
              Container(
                padding: const EdgeInsets.all(13),
                decoration: BoxDecoration(
                  color: const Color(0xFFE8F2E9),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: const Text(
                  'Mode demo. Gunakan nama dan kata sandi contoh, bukan kredensial asli. Autentikasi belum aktif.',
                  style: TextStyle(color: forest, fontSize: 11, height: 1.5),
                ),
              ),
            ],
          ),
        )),
      );
}

class HomeShell extends StatefulWidget {
  const HomeShell({
    super.key,
    required this.role,
    required this.username,
  });

  final UserRole role;
  final String username;

  @override
  State<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends State<HomeShell> {
  int selected = 0;
  bool showBalance = true;
  int transactionFilter = 0;
  bool unread = true;
  int balance = 75000;
  int childIndex = 0;
  final List<Map<String, String>> students = [
    {'name': 'Santri contoh 1', 'nis': 'AR-1025'},
    {'name': 'Santri contoh 2', 'nis': 'AR-1026'},
    {'name': 'Santri contoh 3', 'nis': 'AR-1027'},
  ];
  String studentSearch = '';
  String money(int value) {
    final digits = value.toString();
    final out = StringBuffer();
    for (var i = 0; i < digits.length; i++) {
      if (i > 0 && (digits.length - i) % 3 == 0) out.write('.');
      out.write(digits[i]);
    }
    return 'Rp ' + out.toString();
  }

  final List<Map<String, dynamic>> transactions = [
    {
      'title': 'Top up saldo',
      'detail': 'Pengisian saldo · Contoh',
      'amount': '+ Rp50.000',
      'in': true,
      'icon': Icons.add_card_rounded,
    },
    {
      'title': 'Pembayaran kantin',
      'detail': 'Kantin pondok · Contoh',
      'amount': '- Rp12.000',
      'in': false,
      'icon': Icons.restaurant_rounded,
    },
    {
      'title': 'Pembelian perlengkapan',
      'detail': 'Koperasi · Contoh',
      'amount': '- Rp25.000',
      'in': false,
      'icon': Icons.shopping_bag_rounded,
    },
  ];

  int totalFor(bool incoming) => transactions.where((item) => item['in'] == incoming).fold<int>(
    0, (sum, item) => sum + (int.tryParse((item['amount'] as String).replaceAll(RegExp(r'[^0-9]'), '')) ?? 0),
  );

  List<NavigationDestination> get destinations {
    switch (widget.role) {
      case UserRole.santri:
        return const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home_rounded),
            label: 'Beranda',
          ),
          NavigationDestination(
            icon: Icon(Icons.receipt_long_outlined),
            selectedIcon: Icon(Icons.receipt_long_rounded),
            label: 'Transaksi',
          ),
          NavigationDestination(
            icon: Icon(Icons.qr_code_2_outlined),
            selectedIcon: Icon(Icons.qr_code_2_rounded),
            label: 'Kartu',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline_rounded),
            selectedIcon: Icon(Icons.person_rounded),
            label: 'Profil',
          ),
        ];
      case UserRole.waliSantri:
        return const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home_rounded),
            label: 'Beranda',
          ),
          NavigationDestination(
            icon: Icon(Icons.child_care_outlined),
            selectedIcon: Icon(Icons.child_care_rounded),
            label: 'Data Anak',
          ),
          NavigationDestination(
            icon: Icon(Icons.receipt_long_outlined),
            selectedIcon: Icon(Icons.receipt_long_rounded),
            label: 'Transaksi',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline_rounded),
            selectedIcon: Icon(Icons.person_rounded),
            label: 'Profil',
          ),
        ];
      case UserRole.admin:
        return const [
          NavigationDestination(
            icon: Icon(Icons.dashboard_outlined),
            selectedIcon: Icon(Icons.dashboard_rounded),
            label: 'Dashboard',
          ),
          NavigationDestination(
            icon: Icon(Icons.groups_outlined),
            selectedIcon: Icon(Icons.groups_rounded),
            label: 'Santri',
          ),
          NavigationDestination(
            icon: Icon(Icons.receipt_long_outlined),
            selectedIcon: Icon(Icons.receipt_long_rounded),
            label: 'Transaksi',
          ),
          NavigationDestination(
            icon: Icon(Icons.analytics_outlined),
            selectedIcon: Icon(Icons.analytics_rounded),
            label: 'Laporan',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline_rounded),
            selectedIcon: Icon(Icons.person_rounded),
            label: 'Profil',
          ),
        ];
    }
  }

  List<Widget> get pages {
    switch (widget.role) {
      case UserRole.santri:
        return [santriDashboard(), historyPage(), santriCardPage(), profilePage()];
      case UserRole.waliSantri:
        return [waliDashboard(), childPage(), historyPage(), profilePage()];
      case UserRole.admin:
        return [
          adminDashboard(),
          studentManagementPage(),
          historyPage(),
          reportsPage(),
          profilePage(),
        ];
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AmbientBackground(child: SafeArea(
        child: AnimatedSwitcher(
          duration: const Duration(milliseconds: 260),
          switchInCurve: Curves.easeOutCubic,
          child: KeyedSubtree(key: ValueKey(selected), child: pages[selected]),
        ),
      )),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(color: paper, boxShadow: [BoxShadow(color: forest.withOpacity(.08), blurRadius: 24, offset: const Offset(0, -6))]),
        child: NavigationBar(
          height: 72, backgroundColor: const Color(0xFFF9FCF8),
          indicatorColor: const Color(0xFFD8ECDE),
          selectedIndex: selected,
          onDestinationSelected: (i) { HapticFeedback.selectionClick(); setState(() => selected = i); },
          destinations: destinations,
        ),
      ),
    );
  }

  Widget brandHeader() => Row(
        children: [
          const BrandMark(size: 54),
          const SizedBox(width: 12),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'ARRAUDHOH',
                  style: TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w900,
                    letterSpacing: 1.2,
                    color: forest,
                  ),
                ),
                Text(
                  'SANTRIPAY',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 2.4,
                    color: gold,
                  ),
                ),
                Text(
                  'Pondok Pesantren Ar-Raudhoh',
                  style: TextStyle(fontSize: 10, color: Colors.black54),
                ),
              ],
            ),
          ),
          IconButton(
            tooltip: 'Notifikasi',
            onPressed: openNotifications,
            icon: Stack(clipBehavior: Clip.none, children: [
              const Icon(Icons.notifications_none_rounded, color: forest, size: 27),
              if (unread) const Positioned(right: -1, top: -1, child: CircleAvatar(radius: 4, backgroundColor: gold)),
            ]),
          ),
        ],
      );

  Widget pageHeading(String title, String subtitle) => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 23,
              fontWeight: FontWeight.w900,
              color: forest,
            ),
          ),
          const SizedBox(height: 5),
          Text(
            subtitle,
            style: const TextStyle(color: Colors.black54, fontSize: 12),
          ),
        ],
      );

  Widget whiteCard({required Widget child, EdgeInsets padding = const EdgeInsets.all(17)}) =>
    GlassCard(child: child, padding: padding);

  Widget balanceCard({String label = 'Saldo santri'}) => EmeraldPanel(
    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Row(children: [
        const Icon(Icons.account_balance_wallet_outlined, color: Colors.white70, size: 20),
        const SizedBox(width: 10),
        Expanded(child: Text(label, style: const TextStyle(color: Colors.white70, fontSize: 13, fontWeight: FontWeight.w500))),
        IconButton(
          visualDensity: VisualDensity.compact,
          tooltip: showBalance ? 'Sembunyikan saldo' : 'Tampilkan saldo',
          onPressed: () { HapticFeedback.selectionClick(); setState(() => showBalance = !showBalance); },
          icon: Icon(showBalance ? Icons.visibility_outlined : Icons.visibility_off_outlined, color: Colors.white70, size: 21),
        ),
      ]),
      const SizedBox(height: 7),
      AnimatedSwitcher(duration: const Duration(milliseconds: 180), child: Text(
        showBalance ? money(widget.role == UserRole.waliSantri && childIndex == 1 ? 42000 : balance) : '••••••••', key: ValueKey(showBalance),
        style: const TextStyle(color: Colors.white, fontSize: 34, fontWeight: FontWeight.w800, letterSpacing: -1.5),
      )),
      const SizedBox(height: 5),
      const Text('Saldo simulasi', style: TextStyle(color: Colors.white70, fontSize: 12)),
      const SizedBox(height: 26),
      Row(children: [
        Container(padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 7), decoration: BoxDecoration(
          color: Colors.white.withOpacity(.12), borderRadius: BorderRadius.circular(30), border: Border.all(color: Colors.white.withOpacity(.2)),
        ), child: const Row(children: [Icon(Icons.credit_card_rounded, size: 15, color: Colors.white), SizedBox(width: 7), Text('Saldo virtual', style: TextStyle(color: Colors.white, fontSize: 11))])),
        const Spacer(),
        const Text('SantriPay', style: TextStyle(color: Color(0xFFFFD98A), fontSize: 15, fontWeight: FontWeight.w800)),
      ]),
    ]),
  );

  void openNotifications() {
    setState(() => unread = false);
    showModalBottomSheet<void>(context: context, isScrollControlled: true, builder: (context) => SafeArea(child: Padding(
      padding: const EdgeInsets.fromLTRB(22, 0, 22, 24),
      child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.start, children: [
        pageHeading('Notifikasi', 'Contoh pemberitahuan aplikasi.'),
        const SizedBox(height: 15),
        whiteCard(child: const ListTile(contentPadding: EdgeInsets.zero, leading: CircleAvatar(backgroundColor: Color(0xFFDCEEE3), child: Icon(Icons.check_rounded, color: forest)), title: Text('Pembayaran tercatat'), subtitle: Text('Contoh: admin mencatat pengisian saldo Rp50.000.'))),
        const SizedBox(height: 10),
        whiteCard(child: const ListTile(contentPadding: EdgeInsets.zero, leading: CircleAvatar(backgroundColor: Color(0xFFFFF2D4), child: Icon(Icons.info_outline, color: forest)), title: Text('Selamat datang di SantriPay'), subtitle: Text('Notifikasi online akan tersedia setelah layanan diaktifkan.'))),
      ]),
    )));
  }

  Widget santriDashboard() => ListView(
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
        children: [
          brandHeader(),
          const SizedBox(height: 25),
          const Text(
            'Assalamu’alaikum',
            style: TextStyle(
              fontSize: 23,
              fontWeight: FontWeight.w800,
              color: ink,
            ),
          ),
          Text(
            'Selamat datang, ${widget.username}',
            style: const TextStyle(color: Colors.black54, fontSize: 13),
          ),
          const SizedBox(height: 20),
          balanceCard(),
          const SizedBox(height: 22),
          const Text(
            'Akses cepat',
            style: TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.w800,
              color: ink,
            ),
          ),
          const SizedBox(height: 13),
          Row(
            children: [
              quickAction(Icons.qr_code_2_rounded, 'Kartu QR',
                  () => setState(() => selected = 2)),
              quickAction(Icons.receipt_long_rounded, 'Transaksi',
                  () => setState(() => selected = 1)),
              quickAction(Icons.person_rounded, 'Profil',
                  () => setState(() => selected = 3)),
            ],
          ),
          const SizedBox(height: 23),
          whiteCard(
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Informasi Santri',
                  style: TextStyle(
                    color: forest,
                    fontWeight: FontWeight.w900,
                    fontSize: 16,
                  ),
                ),
                SizedBox(height: 12),
                InfoLine(label: 'Nama', value: 'Nama santri contoh'),
                InfoLine(label: 'NIS', value: 'AR-1025'),
                InfoLine(label: 'Status', value: 'Aktif'),
              ],
            ),
          ),
          const SizedBox(height: 18),
          const Text(
            'Transaksi terbaru',
            style: TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.w800,
              color: ink,
            ),
          ),
          const SizedBox(height: 10),
          ...transactions.take(2).map(transactionTile),
        ],
      );

  Widget waliDashboard() => ListView(
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
        children: [
          brandHeader(),
          const SizedBox(height: 25),
          const Text(
            'Assalamu’alaikum',
            style: TextStyle(
              fontSize: 23,
              fontWeight: FontWeight.w800,
              color: ink,
            ),
          ),
          Text(
            'Selamat datang, ${widget.username}',
            style: const TextStyle(color: Colors.black54, fontSize: 13),
          ),
          const SizedBox(height: 20),
          DropdownButtonFormField<int>(
            value: childIndex, isExpanded: true,
            decoration: const InputDecoration(labelText: 'Pilih putra / putri', prefixIcon: Icon(Icons.school_outlined)),
            items: const [
              DropdownMenuItem(value: 0, child: Text('Santri contoh 1 · AR-1025')),
              DropdownMenuItem(value: 1, child: Text('Santri contoh 2 · AR-1026')),
            ],
            onChanged: (value) => setState(() => childIndex = value ?? 0),
          ),
          const SizedBox(height: 14),
          balanceCard(label: 'Saldo anak'),
          const SizedBox(height: 16),
          adminMenu(Icons.account_balance_rounded, 'Panduan pembayaran', 'Transfer ke rekening resmi pondok', openPaymentGuide),
          const SizedBox(height: 12),
          whiteCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Putra / Putri Anda',
                  style: TextStyle(
                    color: forest,
                    fontWeight: FontWeight.w900,
                    fontSize: 17,
                  ),
                ),
                const SizedBox(height: 14),
                const CircleAvatar(
                  radius: 29,
                  backgroundColor: Color(0xFFE8F2E9),
                  child: Icon(Icons.school_rounded, color: forest, size: 30),
                ),
                const SizedBox(height: 10),
                Text(
                  students[childIndex]['name']!,
                  style: const TextStyle(
                    color: ink,
                    fontWeight: FontWeight.w900,
                    fontSize: 16,
                  ),
                ),
                Text(
                  'NIS: ' + students[childIndex]['nis']! + ' · Status: Aktif',
                  style: const TextStyle(color: Colors.black54, fontSize: 11),
                ),
                const SizedBox(height: 15),
                const Divider(),
                InfoLine(label: 'Saldo saat ini', value: money(childIndex == 0 ? balance : 42000)),
                const InfoLine(label: 'Jenis data', value: 'Simulasi'),
              ],
            ),
          ),
          const SizedBox(height: 18),
          const Text(
            'Pemantauan',
            style: TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.w800,
              color: ink,
            ),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              quickAction(Icons.child_care_rounded, 'Data Anak',
                  () => setState(() => selected = 1)),
              quickAction(Icons.receipt_long_rounded, 'Transaksi',
                  () => setState(() => selected = 2)),
              quickAction(Icons.person_rounded, 'Profil',
                  () => setState(() => selected = 3)),
            ],
          ),
          const SizedBox(height: 18),
          const Text(
            'Catatan: data anak dan saldo masih contoh tampilan.',
            style: TextStyle(color: Colors.black54, fontSize: 11),
          ),
        ],
      );

  Widget adminDashboard() => ListView(
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
        children: [
          brandHeader(),
          const SizedBox(height: 25),
          const Text(
            'Dashboard Admin',
            style: TextStyle(
              fontSize: 23,
              fontWeight: FontWeight.w900,
              color: ink,
            ),
          ),
          Text(
            'Selamat bertugas, ${widget.username}',
            style: const TextStyle(color: Colors.black54, fontSize: 13),
          ),
          const SizedBox(height: 20),
          EmeraldPanel(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            const Text('Pencatatan pembayaran', style: TextStyle(color: Colors.white70, fontSize: 13)),
            const SizedBox(height: 8),
            const Text('Terima & verifikasi', style: TextStyle(color: Colors.white, fontSize: 26, letterSpacing: -.6, fontWeight: FontWeight.w800)),
            const SizedBox(height: 8),
            const Text('Catat transfer wali santri yang sudah diterima di rekening pondok.', style: TextStyle(color: Colors.white70, height: 1.4, fontSize: 12)),
            const SizedBox(height: 14),
            FilledButton.icon(onPressed: openRecordPayment, style: FilledButton.styleFrom(backgroundColor: const Color(0xFFF6D78A), foregroundColor: forest), icon: const Icon(Icons.add_rounded), label: const Text('Input pembayaran')),
          ])),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: AdminMetric(
                  title: 'Total Santri',
                  value: students.length.toString(),
                  icon: Icons.groups_rounded,
                ),
              ),
              SizedBox(width: 11),
              Expanded(
                child: AdminMetric(
                  title: 'Transaksi',
                  value: transactions.length.toString(),
                  icon: Icons.receipt_long_rounded,
                ),
              ),
            ],
          ),
          const SizedBox(height: 11),
          Row(
            children: [
              Expanded(
                child: AdminMetric(
                  title: 'Pemasukan',
                  value: money(totalFor(true)),
                  icon: Icons.trending_up_rounded,
                ),
              ),
              SizedBox(width: 11),
              Expanded(
                child: AdminMetric(
                  title: 'Pengeluaran',
                  value: money(totalFor(false)),
                  icon: Icons.trending_down_rounded,
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),
          const Text(
            'Menu pengelolaan',
            style: TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.w800,
              color: ink,
            ),
          ),
          const SizedBox(height: 12),
          adminMenu(
            Icons.groups_rounded,
            'Kelola Data Santri',
            'Lihat daftar santri',
            () => setState(() => selected = 1),
          ),
          adminMenu(
            Icons.receipt_long_rounded,
            'Pantau Transaksi',
            'Lihat aktivitas transaksi',
            () => setState(() => selected = 2),
          ),
          adminMenu(
            Icons.analytics_rounded,
            'Laporan Keuangan',
            'Ringkasan pemasukan dan pengeluaran',
            () => setState(() => selected = 3),
          ),
          const SizedBox(height: 12),
          const Text(
            'Angka pada dashboard ini masih data contoh.',
            style: TextStyle(color: Colors.black54, fontSize: 11),
          ),
        ],
      );

  Widget quickAction(IconData icon, String label, VoidCallback onTap) =>
      Expanded(
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(18),
          child: Column(
            children: [
              Container(
                width: 55,
                height: 55,
                decoration: BoxDecoration(
                  gradient: const LinearGradient(colors: [Color(0xFFEAF5EC), Color(0xFFCEE8D9)], begin: Alignment.topLeft, end: Alignment.bottomRight),
                  borderRadius: BorderRadius.circular(19),
                  border: Border.all(color: Colors.white),
                  boxShadow: [BoxShadow(color: forest.withOpacity(.06), blurRadius: 12, offset: const Offset(0, 5))],
                ),
                child: Icon(icon, color: green, size: 25),
              ),
              const SizedBox(height: 8),
              Text(
                label,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 11,
                  color: ink,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
        ),
      );

  Widget adminMenu(
    IconData icon,
    String title,
    String subtitle,
    VoidCallback onTap,
  ) =>
      Padding(
        padding: const EdgeInsets.only(bottom: 10),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(16),
          child: whiteCard(
            child: Row(
              children: [
                Container(
                  width: 43,
                  height: 43,
                  decoration: BoxDecoration(
                    color: const Color(0xFFE8F2E9),
                    borderRadius: BorderRadius.circular(13),
                  ),
                  child: Icon(icon, color: forest),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: const TextStyle(
                          color: forest,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                      const SizedBox(height: 3),
                      Text(
                        subtitle,
                        style: const TextStyle(
                          color: Colors.black54,
                          fontSize: 11,
                        ),
                      ),
                    ],
                  ),
                ),
                const Icon(
                  Icons.arrow_forward_ios_rounded,
                  color: gold,
                  size: 16,
                ),
              ],
            ),
          ),
        ),
      );

  Widget childPage() => ListView(
    padding: const EdgeInsets.all(20), children: [
      pageHeading('Data anak', 'Pilih santri untuk melihat ringkasan saldo.'),
      const SizedBox(height: 18),
      for (var i = 0; i < 2; i++)
        Padding(padding: const EdgeInsets.only(bottom: 12), child: InkWell(
          borderRadius: BorderRadius.circular(24),
          onTap: () { setState(() { childIndex = i; selected = 0; }); HapticFeedback.selectionClick(); },
          child: whiteCard(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Row(children: [
              const CircleAvatar(backgroundColor: Color(0xFFDCEEE3), radius: 26, child: Icon(Icons.school_outlined, color: forest)),
              const SizedBox(width: 12),
              Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(students[i]['name']!, style: const TextStyle(color: ink, fontSize: 17, fontWeight: FontWeight.w800)),
                Text(students[i]['nis']!, style: const TextStyle(color: Colors.black54)),
              ])),
              const Icon(Icons.arrow_forward_rounded, color: green),
            ]),
            const SizedBox(height: 17),
            InfoLine(label: 'Saldo simulasi', value: money(i == 0 ? balance : 42000)),
            const InfoLine(label: 'Status akun', value: 'Aktif (contoh)'),
          ])),
        )),
      const Text('Hubungan akun wali dan santri belum diverifikasi.', style: TextStyle(color: Colors.black54, fontSize: 12)),
    ],
  );

  Widget studentManagementPage() => ListView(
    padding: const EdgeInsets.all(20), children: [
      pageHeading('Kelola santri', 'Daftar santri dalam mode demo.'),
      const SizedBox(height: 18),
      TextFormField(
        initialValue: studentSearch,
        decoration: const InputDecoration(hintText: 'Cari nama atau NIS', prefixIcon: Icon(Icons.search_rounded)),
        onChanged: (value) => setState(() => studentSearch = value.toLowerCase().trim()),
      ),
      const SizedBox(height: 12),
      FilledButton.icon(onPressed: openAddStudent, icon: const Icon(Icons.person_add_alt_1_rounded), label: const Text('Tambah data santri')),
      const SizedBox(height: 18),
      for (final student in students.where((item) => item.values.any((v) => v.toLowerCase().contains(studentSearch))))
        studentTile(student['name']!, student['nis']!, 'Aktif'),
      if (!students.any((item) => item.values.any((v) => v.toLowerCase().contains(studentSearch))))
        const Center(child: Padding(padding: EdgeInsets.all(22), child: Text('Tidak ada santri yang cocok.'))),
    ],
  );

  Future<void> openAddStudent() async {
    String name = '', nis = '';
    final result = await showDialog<bool>(context: context, builder: (dialogContext) => AlertDialog(
      title: const Text('Tambah santri (demo)'),
      content: SingleChildScrollView(child: Column(mainAxisSize: MainAxisSize.min, children: [
        TextField(decoration: const InputDecoration(labelText: 'Nama santri'), onChanged: (v) => name = v),
        const SizedBox(height: 10),
        TextField(decoration: const InputDecoration(labelText: 'NIS'), onChanged: (v) => nis = v),
      ])),
      actions: [
        TextButton(onPressed: () => Navigator.pop(dialogContext, false), child: const Text('Batal')),
        FilledButton(onPressed: () => Navigator.pop(dialogContext, true), child: const Text('Simpan')),
      ],
    ));
    if (!mounted || result != true) return;
    if (name.trim().isEmpty || nis.trim().isEmpty) { toast('Nama dan NIS harus diisi.'); return; }
    if (students.any((item) => item['nis']!.toLowerCase() == nis.trim().toLowerCase())) { toast('NIS sudah ada.'); return; }
    setState(() => students.add({'name': name.trim(), 'nis': nis.trim()}));
    toast('Data ditambahkan sementara pada sesi demo.');
  }

  Future<void> openRecordPayment() async {
    int student = 0;
    String amount = '';
    bool confirmed = false;
    final result = await showDialog<bool>(context: context, builder: (dialogContext) => StatefulBuilder(
      builder: (context, update) => AlertDialog(
        title: const Text('Catat pembayaran'),
        content: SingleChildScrollView(child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.start, children: [
          const Text('Simulasi saja. Tidak memindahkan uang.', style: TextStyle(color: Colors.black54, fontSize: 12)),
          const SizedBox(height: 12),
          DropdownButtonFormField<int>(
            isExpanded: true, value: student, decoration: const InputDecoration(labelText: 'Santri'),
            items: List.generate(students.length, (i) => DropdownMenuItem(value: i, child: Text(students[i]['name']!, overflow: TextOverflow.ellipsis))),
            onChanged: (i) => update(() => student = i ?? 0),
          ),
          const SizedBox(height: 12),
          TextField(keyboardType: TextInputType.number, inputFormatters: [FilteringTextInputFormatter.digitsOnly, LengthLimitingTextInputFormatter(9)], decoration: const InputDecoration(labelText: 'Nominal (Rp)'), onChanged: (v) => update(() => amount = v)),
          const SizedBox(height: 8),
          CheckboxListTile(contentPadding: EdgeInsets.zero, value: confirmed, onChanged: (v) => update(() => confirmed = v ?? false),
            title: const Text('Transfer sudah diterima (simulasi)', style: TextStyle(fontSize: 13))),
        ])),
        actions: [
          TextButton(onPressed: () => Navigator.pop(dialogContext, false), child: const Text('Batal')),
          FilledButton(onPressed: confirmed && (int.tryParse(amount) ?? 0) > 0 ? () => Navigator.pop(dialogContext, true) : null, child: const Text('Catat')),
        ],
      ),
    ));
    if (!mounted || result != true) return;
    final value = int.tryParse(amount) ?? 0;
    if (value <= 0) return;
    setState(() {
      if (student == 0) balance += value;
      transactions.insert(0, {'title': 'Pembayaran tercatat', 'detail': students[student]['name']! + ' · Simulasi', 'amount': '+ ' + money(value), 'in': true, 'icon': Icons.account_balance_rounded});
      unread = true;
    });
    HapticFeedback.mediumImpact();
    toast('Pembayaran simulasi tercatat pada sesi admin.');
  }

  void openPaymentGuide() {
    showModalBottomSheet<void>(context: context, isScrollControlled: true, builder: (context) => SafeArea(child: SingleChildScrollView(child: Padding(
      padding: const EdgeInsets.fromLTRB(22, 0, 22, 24),
      child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.start, children: [
        pageHeading('Pembayaran ke pondok', 'Alur pembayaran wali santri.'),
        const SizedBox(height: 16),
        whiteCard(child: const Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          InfoLine(label: 'Bank', value: 'Belum dikonfigurasi'),
          InfoLine(label: 'Rekening', value: 'Belum tersedia'),
          Divider(),
          Text('1. Transfer melalui rekening resmi pondok.\n2. Simpan bukti transfer.\n3. Admin memverifikasi dan mencatat pembayaran.\n4. Status pembayaran muncul setelah layanan online aktif.', style: TextStyle(color: ink, height: 1.65, fontSize: 13)),
        ])),
        const SizedBox(height: 12),
        const Text('Jangan melakukan transfer berdasarkan tampilan demo ini.', style: TextStyle(color: Colors.black54, fontSize: 12)),
      ]),
    ))));
  }

  Widget studentTile(String name, String nis, String status) => Padding(
        padding: const EdgeInsets.only(bottom: 10),
        child: whiteCard(
          child: Row(
            children: [
              const CircleAvatar(
                backgroundColor: Color(0xFFE8F2E9),
                child: Icon(Icons.school_rounded, color: forest),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      name,
                      style: const TextStyle(
                        color: forest,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                    Text(
                      nis,
                      style: const TextStyle(
                        color: Colors.black54,
                        fontSize: 11,
                      ),
                    ),
                  ],
                ),
              ),
              Text(
                status,
                style: const TextStyle(
                  color: green,
                  fontWeight: FontWeight.w800,
                  fontSize: 11,
                ),
              ),
            ],
          ),
        ),
      );

  Widget historyPage() => ListView(
        padding: const EdgeInsets.all(20),
        children: [
          pageHeading(
            'Riwayat Transaksi',
            widget.role == UserRole.admin
                ? 'Pantau transaksi pada aplikasi.'
                : 'Pantau aktivitas saldo.',
          ),
          const SizedBox(height: 15),
          whiteCard(
            child: const Row(
              children: [
                Icon(Icons.info_outline, color: forest),
                SizedBox(width: 10),
                Expanded(
                  child: Text(
                    'Riwayat di bawah merupakan data contoh untuk pratinjau desain.',
                    style: TextStyle(fontSize: 11, color: forest),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),
          Wrap(spacing: 8, runSpacing: 6, children: [
            for (var i = 0; i < 3; i++) ChoiceChip(
              label: Text(['Semua', 'Masuk', 'Keluar'][i]),
              selected: transactionFilter == i,
              onSelected: (_) => setState(() => transactionFilter = i),
            ),
          ]),
          const SizedBox(height: 12),
          if (widget.role == UserRole.waliSantri && childIndex == 1)
            whiteCard(child: const Text('Belum ada transaksi untuk santri contoh 2.'))
          else
            ...transactions.where((t) => transactionFilter == 0 || (transactionFilter == 1 && t['in'] == true) || (transactionFilter == 2 && t['in'] == false)).map(transactionTile),
        ],
      );

  Widget reportsPage() => ListView(
        padding: const EdgeInsets.all(20),
        children: [
          pageHeading('Laporan Keuangan', 'Ringkasan aktivitas transaksi aplikasi.'),
          const SizedBox(height: 16),
          reportCard('Total pemasukan', money(totalFor(true)), Icons.trending_up_rounded, green),
          reportCard('Total pengeluaran', money(totalFor(false)), Icons.trending_down_rounded, const Color(0xFFC65B4B)),
          reportCard('Saldo santri contoh 1', money(balance), Icons.account_balance_wallet_rounded, gold),
          const SizedBox(height: 8),
          const Text(
            'Angka ini hanya contoh visual, bukan laporan keuangan aktual.',
            style: TextStyle(color: Colors.black54, fontSize: 11),
          ),
        ],
      );

  Widget reportCard(String title, String value, IconData icon, Color color) =>
      Padding(
        padding: const EdgeInsets.only(bottom: 11),
        child: whiteCard(
          child: Row(
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: color.withOpacity(.12),
                  borderRadius: BorderRadius.circular(13),
                ),
                child: Icon(icon, color: color),
              ),
              const SizedBox(width: 13),
              Expanded(
                child: Text(
                  title,
                  style: const TextStyle(color: Colors.black54, fontSize: 12),
                ),
              ),
              Text(
                value,
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w900,
                  color: forest,
                ),
              ),
            ],
          ),
        ),
      );

  Widget santriCardPage() => ListView(
        padding: const EdgeInsets.all(20),
        children: [
          pageHeading('Kartu Santri', 'Identitas kartu Arraudhoh SantriPay.'),
          const SizedBox(height: 18),
          Container(
            padding: const EdgeInsets.all(22),
            decoration: BoxDecoration(
              color: forest,
              borderRadius: BorderRadius.circular(24),
              gradient: const LinearGradient(
                colors: [forest, Color(0xFF147451)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: BrandMark(size: 75),
                ),
                const SizedBox(height: 16),
                const Center(
                  child: Text(
                    'KARTU SANTRI',
                    style: TextStyle(
                      color: gold,
                      fontSize: 18,
                      fontWeight: FontWeight.w900,
                      letterSpacing: 1.5,
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                const Text(
                  'NAMA SANTRI',
                  style: TextStyle(color: Colors.white70, fontSize: 10),
                ),
                const Text(
                  'Nama santri contoh',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w900,
                    fontSize: 18,
                  ),
                ),
                const SizedBox(height: 12),
                const Text(
                  'NIS: AR-1025',
                  style: TextStyle(color: Colors.white70),
                ),
                const SizedBox(height: 15),
                const Center(
                  child: Icon(
                    Icons.qr_code_2_rounded,
                    color: Colors.white,
                    size: 90,
                  ),
                ),
                const Center(
                  child: Text(
                    'QR ilustrasi · belum dapat digunakan untuk pembayaran',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: Colors.white70, fontSize: 9),
                  ),
                ),
              ],
            ),
          ),
        ],
      );

  Widget profilePage() => ListView(
        padding: const EdgeInsets.all(20),
        children: [
          pageHeading('Profil Akun', 'Informasi akun yang sedang digunakan.'),
          const SizedBox(height: 18),
          whiteCard(
            child: Column(
              children: [
                CircleAvatar(
                  radius: 35,
                  backgroundColor: const Color(0xFFE8F2E9),
                  child: Icon(widget.role.icon, color: forest, size: 34),
                ),
                const SizedBox(height: 12),
                Text(
                  widget.username,
                  style: const TextStyle(
                    color: forest,
                    fontWeight: FontWeight.w900,
                    fontSize: 18,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  widget.role.label,
                  style: const TextStyle(color: Colors.black54),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),
          whiteCard(
            child: const Column(
              children: [
                InfoLine(label: 'Aplikasi', value: 'Arraudhoh SantriPay'),
                InfoLine(label: 'Mode aplikasi', value: 'Pratinjau desain'),
                InfoLine(label: 'Autentikasi', value: 'Belum terhubung database'),
              ],
            ),
          ),
          const SizedBox(height: 18),
          SizedBox(
            height: 50,
            child: OutlinedButton.icon(
              onPressed: () => Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (_) => const RoleSelectionPage()),
                (route) => false,
              ),
              icon: const Icon(Icons.logout_rounded),
              label: const Text('Keluar dari akun'),
              style: OutlinedButton.styleFrom(
                foregroundColor: forest,
                side: const BorderSide(color: forest),
              ),
            ),
          ),
        ],
      );

  Widget transactionTile(Map<String, dynamic> item) {
    final bool incoming = item['in'] as bool;
    return Padding(
      padding: const EdgeInsets.only(bottom: 9),
      child: whiteCard(
        padding: const EdgeInsets.all(13),
        child: Row(
          children: [
            Container(
              width: 42,
              height: 42,
              decoration: BoxDecoration(
                color: incoming
                    ? const Color(0xFFE7F4E9)
                    : const Color(0xFFFFF0E8),
                borderRadius: BorderRadius.circular(13),
              ),
              child: Icon(
                item['icon'] as IconData,
                color: incoming ? green : const Color(0xFFCB713A),
                size: 21,
              ),
            ),
            const SizedBox(width: 11),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item['title'] as String,
                    style: const TextStyle(
                      fontWeight: FontWeight.w800,
                      color: ink,
                      fontSize: 13,
                    ),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    item['detail'] as String,
                    style: const TextStyle(color: Colors.black45, fontSize: 10),
                  ),
                ],
              ),
            ),
            Text(
              item['amount'] as String,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w900,
                color: incoming ? green : const Color(0xFFC65B4B),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void toast(String message) => ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(message),
          behavior: SnackBarBehavior.floating,
        ),
      );
}

class InfoLine extends StatelessWidget {
  const InfoLine({super.key, required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 6),
        child: Row(
          children: [
            Expanded(
              child: Text(
                label,
                style: const TextStyle(color: Colors.black54, fontSize: 12),
              ),
            ),
            Text(
              value,
              textAlign: TextAlign.end,
              style: const TextStyle(
                color: ink,
                fontWeight: FontWeight.w800,
                fontSize: 12,
              ),
            ),
          ],
        ),
      );
}

class AdminMetric extends StatelessWidget {
  const AdminMetric({
    super.key,
    required this.title,
    required this.value,
    required this.icon,
  });

  final String title;
  final String value;
  final IconData icon;

  @override
  Widget build(BuildContext context) => Container(
        padding: const EdgeInsets.all(15),
        decoration: BoxDecoration(
          gradient: const LinearGradient(colors: [Colors.white, Color(0xDDF2F8F2)], begin: Alignment.topLeft, end: Alignment.bottomRight),
          borderRadius: BorderRadius.circular(22),
          border: Border.all(color: Colors.white),
          boxShadow: [BoxShadow(color: forest.withOpacity(.055), blurRadius: 18, offset: const Offset(0, 7))],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, color: green, size: 22),
            const SizedBox(height: 12),
            Text(
              value,
              style: const TextStyle(
                color: forest,
                fontSize: 20,
                fontWeight: FontWeight.w900,
              ),
            ),
            const SizedBox(height: 3),
            Text(
              title,
              style: const TextStyle(color: Colors.black54, fontSize: 10),
            ),
          ],
        ),
      );
}
