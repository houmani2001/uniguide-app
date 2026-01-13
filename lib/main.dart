import 'package:flutter/material.dart';

void main() {
  runApp(
    AppUiScope(
      notifier: AppUiController(),
      child: AppStateScope(
        notifier: AppState(TipRepository()),
        child: const UniGuideApp(),
      ),
    ),
  );
}


/* =========================
   UI CONTROLLER (Theme + Navigation)
========================= */
class AppUiController extends ChangeNotifier {
  ThemeMode themeMode = ThemeMode.light;

  int tabIndex = 0;

  // Wenn du aus ModuleDetail "Add Tip" klickst
  String? postDraftModuleId;

  void toggleTheme() {
    themeMode = (themeMode == ThemeMode.light) ? ThemeMode.dark : ThemeMode.light;
    notifyListeners();
  }

  void setTab(int index) {
    tabIndex = index;
    notifyListeners();
  }

  void goToPostForModule(String moduleId) {
    postDraftModuleId = moduleId;
    tabIndex = 1; // 0=Feed, 1=Post, 2=Modules
    notifyListeners();
  }

  void clearPostDraft() {
    postDraftModuleId = null;
    notifyListeners();
  }
}

class AppUiScope extends InheritedNotifier<AppUiController> {
  const AppUiScope({
    super.key,
    required AppUiController notifier,
    required Widget child,
  }) : super(notifier: notifier, child: child);

  static AppUiController of(BuildContext context) {
    final scope = context.dependOnInheritedWidgetOfExactType<AppUiScope>();
    if (scope == null) throw Exception("AppUiScope not found");
    return scope.notifier!;
  }
}


/* =========================
   APP ROOT
========================= */
class UniGuideApp extends StatelessWidget {
  const UniGuideApp({super.key});

  @override
  Widget build(BuildContext context) {
    final ui = AppUiScope.of(context);

    // Light scheme
    final scheme = ColorScheme.fromSeed(
      seedColor: const Color(0xFF2563EB),
      brightness: Brightness.light,
    );

    // Dark scheme
    final darkScheme = ColorScheme.fromSeed(
      seedColor: const Color(0xFF2563EB),
      brightness: Brightness.dark,
    );

    return MaterialApp(
      title: 'UniGuide',
      debugShowCheckedModeBanner: false,

      // ✅ Dark Mode Steuerung
      themeMode: ui.themeMode,

      // ✅ LIGHT THEME
      theme: ThemeData(
        useMaterial3: true,

        colorScheme: scheme,
        scaffoldBackgroundColor: const Color(0xFFF6F7FB),

        textTheme: TextTheme(
          headlineSmall: const TextStyle(fontSize: 24, fontWeight: FontWeight.w800),
          titleLarge: const TextStyle(fontSize: 22, fontWeight: FontWeight.w800),
          titleMedium: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
          bodyMedium: const TextStyle(fontSize: 14, height: 1.35),
          bodySmall: TextStyle(fontSize: 12, color: Colors.black.withOpacity(0.60)),
        ),

        appBarTheme: AppBarTheme(
          elevation: 0,
          scrolledUnderElevation: 0,
          backgroundColor: Colors.transparent,
          surfaceTintColor: Colors.transparent,
          foregroundColor: Colors.black,
          titleTextStyle: const TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.w800,
            color: Colors.black,
          ),
          iconTheme: const IconThemeData(color: Colors.black),
        ),

        cardTheme: const CardThemeData(
          color: Colors.white,
          elevation: 0,
          margin: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.all(Radius.circular(18)),
          ),
        ),

        dividerTheme: DividerThemeData(
          thickness: 1,
          space: 1,
          color: const Color(0xFF0F172A).withOpacity(0.08),
        ),

        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: Colors.white,
          isDense: true,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: const BorderSide(color: Color(0xFFE6E8F0)),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: const BorderSide(color: Color(0xFFE6E8F0)),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: BorderSide(color: scheme.primary, width: 1.4),
          ),
          contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
        ),

        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: scheme.primary,
            foregroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(vertical: 14),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
            textStyle: const TextStyle(fontWeight: FontWeight.w700),
          ),
        ),
        outlinedButtonTheme: OutlinedButtonThemeData(
          style: OutlinedButton.styleFrom(
            foregroundColor: scheme.primary,
            side: BorderSide(color: scheme.primary.withOpacity(0.28)),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
            textStyle: const TextStyle(fontWeight: FontWeight.w700),
            padding: const EdgeInsets.symmetric(vertical: 14),
          ),
        ),
        textButtonTheme: TextButtonThemeData(
          style: TextButton.styleFrom(
            foregroundColor: scheme.primary,
            textStyle: const TextStyle(fontWeight: FontWeight.w700),
          ),
        ),

        listTileTheme: const ListTileThemeData(
          contentPadding: EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        ),

        chipTheme: ChipThemeData(
          backgroundColor: scheme.primary.withOpacity(0.10),
          labelStyle: TextStyle(fontWeight: FontWeight.w700, color: scheme.primary),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(999)),
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
          side: BorderSide(color: scheme.primary.withOpacity(0.12)),
        ),

        navigationBarTheme: NavigationBarThemeData(
          backgroundColor: Colors.white,
          indicatorColor: scheme.primary.withOpacity(0.14),
          labelTextStyle: const WidgetStatePropertyAll(
            TextStyle(fontWeight: FontWeight.w700),
          ),
        ),

        floatingActionButtonTheme: FloatingActionButtonThemeData(
          backgroundColor: scheme.primary,
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
        ),
      ),

      // ✅ DARK THEME
      darkTheme: ThemeData(
        useMaterial3: true,

        colorScheme: darkScheme,
        scaffoldBackgroundColor: const Color(0xFF0B1220),

        textTheme: TextTheme(
          headlineSmall: const TextStyle(fontSize: 24, fontWeight: FontWeight.w800, color: Colors.white),
          titleLarge: const TextStyle(fontSize: 22, fontWeight: FontWeight.w800, color: Colors.white),
          titleMedium: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: Colors.white),
          bodyMedium: const TextStyle(fontSize: 14, height: 1.35, color: Colors.white),
          bodySmall: TextStyle(fontSize: 12, color: Colors.white.withOpacity(0.70)),
        ),

        appBarTheme: AppBarTheme(
          elevation: 0,
          scrolledUnderElevation: 0,
          backgroundColor: Colors.transparent,
          surfaceTintColor: Colors.transparent,
          foregroundColor: Colors.white,
          titleTextStyle: const TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.w800,
            color: Colors.white,
          ),
          iconTheme: const IconThemeData(color: Colors.white),
        ),

        cardTheme: const CardThemeData(
          color: Color(0xFF111A2C),
          elevation: 0,
          margin: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.all(Radius.circular(18)),
          ),
        ),

        dividerTheme: DividerThemeData(
          thickness: 1,
          space: 1,
          color: Colors.white.withOpacity(0.10),
        ),

        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: const Color(0xFF0F172A),
          isDense: true,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: BorderSide(color: Colors.white.withOpacity(0.12)),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: BorderSide(color: Colors.white.withOpacity(0.12)),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: BorderSide(color: darkScheme.primary, width: 1.4),
          ),
          contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
        ),

        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: darkScheme.primary,
            foregroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(vertical: 14),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
            textStyle: const TextStyle(fontWeight: FontWeight.w700),
          ),
        ),
        outlinedButtonTheme: OutlinedButtonThemeData(
          style: OutlinedButton.styleFrom(
            foregroundColor: darkScheme.primary,
            side: BorderSide(color: darkScheme.primary.withOpacity(0.35)),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
            textStyle: const TextStyle(fontWeight: FontWeight.w700),
            padding: const EdgeInsets.symmetric(vertical: 14),
          ),
        ),
        textButtonTheme: TextButtonThemeData(
          style: TextButton.styleFrom(
            foregroundColor: darkScheme.primary,
            textStyle: const TextStyle(fontWeight: FontWeight.w700),
          ),
        ),

        chipTheme: ChipThemeData(
          backgroundColor: darkScheme.primary.withOpacity(0.18),
          labelStyle: TextStyle(fontWeight: FontWeight.w700, color: darkScheme.primary),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(999)),
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
          side: BorderSide(color: darkScheme.primary.withOpacity(0.20)),
        ),

        navigationBarTheme: NavigationBarThemeData(
          backgroundColor: const Color(0xFF0F172A),
          indicatorColor: darkScheme.primary.withOpacity(0.20),
          labelTextStyle: const WidgetStatePropertyAll(
            TextStyle(fontWeight: FontWeight.w700, color: Colors.white),
          ),
          iconTheme: WidgetStatePropertyAll(
            IconThemeData(color: Colors.white.withOpacity(0.85)),
          ),
        ),

        floatingActionButtonTheme: FloatingActionButtonThemeData(
          backgroundColor: darkScheme.primary,
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
        ),
      ),

      home: const LoginScreen(),
    );
  }
}


/* =========================
   DATA MODELS
========================= */
class Module {
  final String id;
  final String name;
  final String semester;

  const Module({
    required this.id,
    required this.name,
    required this.semester,
  });
}

class TipPost {
  final String id;
  final String moduleId;
  final String moduleName;
  final String semester;
  final String text;
  final String author;
  int likes;
  final DateTime createdAt;

  TipPost({
    required this.id,
    required this.moduleId,
    required this.moduleName,
    required this.semester,
    required this.text,
    required this.author,
    this.likes = 0,
    DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now();
}

/* =========================
   FAKE REPOSITORY (later Hive/API)
========================= */
class TipRepository {
  List<TipPost> loadInitialPosts(List<Module> modules) {
    Module m1 = modules.firstWhere((m) => m.id == "m1");
    Module p1 = modules.firstWhere((m) => m.id == "p1");
    Module db = modules.firstWhere((m) => m.id == "db");

    return [
      TipPost(
        id: "t1",
        moduleId: db.id,
        moduleName: db.name,
        semester: db.semester,
        text: "Understand ER diagrams well.",
        author: "Student G",
        likes: 11,
      ),
      TipPost(
        id: "t2",
        moduleId: db.id,
        moduleName: db.name,
        semester: db.semester,
        text: "Practice SQL regularly.",
        author: "Student F",
        likes: 7,
      ),
      TipPost(
        id: "t3",
        moduleId: p1.id,
        moduleName: p1.name,
        semester: p1.semester,
        text: "Write code yourself, don’t only read.",
        author: "Student E",
        likes: 15,
      ),
      TipPost(
        id: "t4",
        moduleId: p1.id,
        moduleName: p1.name,
        semester: p1.semester,
        text: "Start practicing early.",
        author: "Student D",
        likes: 9,
      ),
      TipPost(
        id: "t5",
        moduleId: m1.id,
        moduleName: m1.name,
        semester: m1.semester,
        text: "Weekly exercises are very similar to the exam.",
        author: "Student B",
        likes: 12,
      ),
      TipPost(
        id: "t6",
        moduleId: m1.id,
        moduleName: m1.name,
        semester: m1.semester,
        text: "Practice old exams as early as possible.",
        author: "Student C",
        likes: 20,
      ),
    ];
  }
}

/* =========================
   APP STATE (single source of truth)
========================= */
class AppState extends ChangeNotifier {
  final TipRepository _repo;

  AppState(this._repo) {
    _modules = const [
      Module(id: "m1", name: "Mathematics 1", semester: "1st semester"),
      Module(id: "m2", name: "Mathematics 2", semester: "2nd semester"),
      Module(id: "p1", name: "Programming 1", semester: "1st semester"),
      Module(id: "db", name: "Databases", semester: "2nd semester"),
    ];

    _posts = _repo.loadInitialPosts(_modules);
    _sortPosts();
  }

  late List<Module> _modules;
  late List<TipPost> _posts;

  List<Module> get modules => List.unmodifiable(_modules);
  List<TipPost> get latestPosts => List.unmodifiable(_posts);

  List<TipPost> postsByModule(String moduleId) {
    return _posts.where((p) => p.moduleId == moduleId).toList();
  }

  void addPost({
    required Module module,
    required String text,
    required String author,
  }) {
    final newPost = TipPost(
      id: DateTime.now().microsecondsSinceEpoch.toString(),
      moduleId: module.id,
      moduleName: module.name,
      semester: module.semester,
      text: text,
      author: author.trim().isEmpty ? "Anonymous" : author.trim(),
      likes: 0,
    );
    _posts.insert(0, newPost);
    notifyListeners();
  }

  void likePost(TipPost post) {
    post.likes++;
    notifyListeners();
  }

  void _sortPosts() {
    _posts.sort((a, b) => b.createdAt.compareTo(a.createdAt));
  }
}

/* =========================
   SIMPLE PROVIDER (no package)
========================= */
class AppStateScope extends InheritedNotifier<AppState> {
  const AppStateScope({
    super.key,
    required AppState notifier,
    required Widget child,
  }) : super(notifier: notifier, child: child);

  static AppState of(BuildContext context) {
    final scope = context.dependOnInheritedWidgetOfExactType<AppStateScope>();
    if (scope == null) throw Exception("AppStateScope not found");
    return scope.notifier!;
  }
}

/* =========================
   LOGIN
========================= */
class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _userController = TextEditingController();
  final _passController = TextEditingController();
  bool _obscure = true;

  @override
  void dispose() {
    _userController.dispose();
    _passController.dispose();
    super.dispose();
  }

  void _login() {
    if (_formKey.currentState!.validate()) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const MainShell()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(title: const Text("Login")),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 440),
              child: Card(
                child: Padding(
                  padding: const EdgeInsets.all(18),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      children: [
                        const SizedBox(height: 6),
                        CircleAvatar(
                          radius: 44,
                          backgroundColor: scheme.primary.withOpacity(0.10),
                          child: Icon(Icons.school, size: 44, color: scheme.primary),
                        ),
                        const SizedBox(height: 14),
                        Text("UniGuide", style: Theme.of(context).textTheme.titleLarge),
                        const SizedBox(height: 4),
                        Text(
                          "Log in to view & share student tips",
                          style: Theme.of(context).textTheme.bodySmall,
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 18),

                        TextFormField(
                          controller: _userController,
                          decoration: const InputDecoration(
                            labelText: "Username",
                            prefixIcon: Icon(Icons.person_outline),
                          ),
                          textInputAction: TextInputAction.next,
                          validator: (v) =>
                              (v == null || v.trim().isEmpty) ? "Bitte Username eingeben" : null,
                        ),
                        const SizedBox(height: 12),

                        TextFormField(
                          controller: _passController,
                          obscureText: _obscure,
                          decoration: InputDecoration(
                            labelText: "Password",
                            prefixIcon: const Icon(Icons.lock_outline),
                            suffixIcon: IconButton(
                              onPressed: () => setState(() => _obscure = !_obscure),
                              icon: Icon(_obscure ? Icons.visibility : Icons.visibility_off),
                            ),
                          ),
                          onFieldSubmitted: (_) => _login(),
                          textInputAction: TextInputAction.done,
                          validator: (v) =>
                              (v == null || v.trim().length < 4) ? "Mindestens 4 Zeichen" : null,
                        ),

                        const SizedBox(height: 14),

                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton(
                            onPressed: _login,
                            child: const Text("Login"),
                          ),
                        ),

                        const SizedBox(height: 6),

                        TextButton(
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(builder: (_) => const ForgotPasswordScreen()),
                            );
                          },
                          child: const Text("Forgot Password?"),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/* =========================
   FORGOT PASSWORD
========================= */
class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

  void _reset() {
    if (_formKey.currentState!.validate()) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Reset-Link (Dummy) wurde gesendet ✅")),
      );
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(title: const Text("Reset Password")),
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 460),
              child: Card(
                child: Padding(
                  padding: const EdgeInsets.all(18),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.lock_reset, size: 54, color: scheme.primary),
                        const SizedBox(height: 10),
                        Text("Reset your password", style: Theme.of(context).textTheme.titleMedium),
                        const SizedBox(height: 6),
                        Text(
                          "Gib deine Email ein. Wir senden dir einen Reset-Link (Dummy).",
                          style: Theme.of(context).textTheme.bodySmall,
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 14),

                        TextFormField(
                          controller: _emailController,
                          decoration: const InputDecoration(
                            labelText: "Email",
                            prefixIcon: Icon(Icons.email_outlined),
                          ),
                          keyboardType: TextInputType.emailAddress,
                          textInputAction: TextInputAction.done,
                          onFieldSubmitted: (_) => _reset(),
                          validator: (v) =>
                              (v == null || !v.contains("@")) ? "Bitte gültige Email eingeben" : null,
                        ),
                        const SizedBox(height: 14),

                        Row(
                          children: [
                            Expanded(
                              child: OutlinedButton(
                                onPressed: () => Navigator.pop(context),
                                child: const Text("Cancel"),
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: ElevatedButton(
                                onPressed: _reset,
                                child: const Text("Reset"),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/* =========================
   MAIN SHELL
========================= */
class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  final _pages = const [
    FeedScreen(),
    PostScreen(),
    ModulesScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    final ui = AppUiScope.of(context);

    return Scaffold(
      body: _pages[ui.tabIndex],
      bottomNavigationBar: NavigationBar(
        selectedIndex: ui.tabIndex,
        onDestinationSelected: (i) => ui.setTab(i),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home_outlined), label: "Home"),
          NavigationDestination(icon: Icon(Icons.edit_outlined), label: "Post"),
          NavigationDestination(icon: Icon(Icons.menu_book_outlined), label: "Modules"),
        ],
      ),
    );
  }
}

/* =========================
   FEED (shows latest posts)
========================= */
class FeedScreen extends StatelessWidget {
  const FeedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final state = AppStateScope.of(context);
    final posts = state.latestPosts;
    final ui = AppUiScope.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text("UniGuide – Home"),
        actions: [
          IconButton(
            tooltip: ui.themeMode == ThemeMode.dark
                ? "Switch to light mode"
                : "Switch to dark mode",
            onPressed: ui.toggleTheme,
            icon: Icon(
              ui.themeMode == ThemeMode.dark
                  ? Icons.light_mode_outlined
                  : Icons.dark_mode_outlined,
            ),
          ),
        ],
      ),
      body: SafeArea(
        child: MaxWidth(
          child: posts.isEmpty
              ? const _EmptyState(
                  icon: Icons.lightbulb_outline,
                  title: "No tips yet",
                  subtitle: "Be the first to share a helpful study tip.",
                )
              : ListView.builder(
                  padding: const EdgeInsets.all(12),
                  itemCount: posts.length,
                  itemBuilder: (context, index) {
                    final p = posts[index];
                    return _PostCard(
                      post: p,
                      onLike: () => state.likePost(p),
                    );
                  },
                ),
        ),
      ),
    );
  }
}

/* =========================
   POST SCREEN (creates post)
========================= */
class PostScreen extends StatefulWidget {
  const PostScreen({super.key});

  @override
  State<PostScreen> createState() => _PostScreenState();
}

class _PostScreenState extends State<PostScreen> {
  final _formKey = GlobalKey<FormState>();
  final _tipController = TextEditingController();
  final _nameController = TextEditingController(text: "Anonymous");
  bool _anonymous = true;

  String? _selectedModuleId;

  @override
  void dispose() {
    _tipController.dispose();
    _nameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = AppStateScope.of(context);
    final modules = state.modules;

    _selectedModuleId ??= modules.first.id;
    final selectedModule = modules.firstWhere((m) => m.id == _selectedModuleId);

    void submit() {
      if (_formKey.currentState!.validate()) {
        state.addPost(
          module: selectedModule,
          text: _tipController.text.trim(),
          author: _anonymous ? "Anonymous" : _nameController.text.trim(),
        );

        _tipController.clear();
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Post erstellt ✅ Jetzt im Feed sichtbar!")),
        );
      }
    }

    return Scaffold(
      appBar: AppBar(title: const Text("Post a Tip")),
      body: SafeArea(
        child: MaxWidth(
          max: 980,
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(12),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 680),
              child: Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("Share something helpful", style: Theme.of(context).textTheme.titleMedium),
                        const SizedBox(height: 6),
                        Text(
                          "Your tip will appear on the Home feed for other students.",
                          style: Theme.of(context).textTheme.bodySmall,
                        ),
                        const SizedBox(height: 14),

                        TextFormField(
                          controller: _tipController,
                          decoration: const InputDecoration(
                            labelText: "Your tip",
                            hintText: "e.g. Practice old exams early…",
                            prefixIcon: Icon(Icons.lightbulb_outline),
                          ),
                          maxLines: 4,
                          validator: (v) =>
                              (v == null || v.trim().length < 10) ? "Mindestens 10 Zeichen" : null,
                        ),
                        const SizedBox(height: 12),

                        DropdownButtonFormField<String>(
                          value: _selectedModuleId,
                          decoration: const InputDecoration(
                            labelText: "Module",
                            prefixIcon: Icon(Icons.menu_book_outlined),
                          ),
                          items: [
                            for (final m in modules)
                              DropdownMenuItem(
                                value: m.id,
                                child: Text(m.name),
                              )
                          ],
                          onChanged: (v) => setState(() => _selectedModuleId = v),
                        ),

                        const SizedBox(height: 12),

                        Row(
                          children: [
                            Expanded(
                              child: TextFormField(
                                controller: _nameController,
                                enabled: !_anonymous,
                                decoration: const InputDecoration(
                                  labelText: "Name (optional)",
                                  prefixIcon: Icon(Icons.person_outline),
                                ),
                              ),
                            ),
                            const SizedBox(width: 12),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text("Anonymous"),
                                Switch(
                                  value: _anonymous,
                                  onChanged: (v) => setState(() => _anonymous = v),
                                ),
                              ],
                            ),
                          ],
                        ),

                        const SizedBox(height: 14),

                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton.icon(
                            onPressed: submit,
                            icon: const Icon(Icons.send),
                            label: const Text("Publish"),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/* =========================
   MODULES SCREEN + SEARCH
========================= */
class ModulesScreen extends StatefulWidget {
  const ModulesScreen({super.key});

  @override
  State<ModulesScreen> createState() => _ModulesScreenState();
}

class _ModulesScreenState extends State<ModulesScreen> {
  final _search = TextEditingController();
  String _q = "";

  @override
  void initState() {
    super.initState();
    _search.addListener(() {
      setState(() => _q = _search.text.trim().toLowerCase());
    });
  }

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = AppStateScope.of(context);
    final modules = state.modules.where((m) {
      if (_q.isEmpty) return true;
      return m.name.toLowerCase().contains(_q);
    }).toList();

    return Scaffold(
      appBar: AppBar(title: const Text("Modules")),
      body: SafeArea(
        child: MaxWidth(
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              children: [
                TextField(
                  controller: _search,
                  decoration: const InputDecoration(
                    hintText: "Search module...",
                    prefixIcon: Icon(Icons.search),
                  ),
                ),
                const SizedBox(height: 12),

                if (modules.isEmpty)
                  const Expanded(
                    child: _EmptyState(
                      icon: Icons.search_off_outlined,
                      title: "No modules found",
                      subtitle: "Try a different search query.",
                    ),
                  )
                else
                  Expanded(
                    child: ListView.builder(
                      itemCount: modules.length,
                      itemBuilder: (context, index) {
                        final m = modules[index];
                        final count = state.postsByModule(m.id).length;

                        return Card(
                          child: ListTile(
                            leading: _ModuleIcon(title: m.name),
                            title: Text(m.name, style: const TextStyle(fontWeight: FontWeight.w800)),
                            subtitle: Text("${m.semester} • $count tips"),
                            trailing: const Icon(Icons.arrow_forward),
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(builder: (_) => ModuleDetailScreen(module: m)),
                              );
                            },
                          ),
                        );
                      },
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/* =========================
   MODULE DETAIL (shows tips for module)
========================= */
class ModuleDetailScreen extends StatelessWidget {
  final Module module;

  const ModuleDetailScreen({super.key, required this.module});

  @override
  Widget build(BuildContext context) {
    final state = AppStateScope.of(context);
    final posts = state.postsByModule(module.id);

    return Scaffold(
      appBar: AppBar(title: Text(module.name)),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text("Poste neue Tipps über den Post-Tab ✅")),
          );
        },
        icon: const Icon(Icons.add),
        label: const Text("Add Tip"),
      ),
      body: SafeArea(
        child: MaxWidth(
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              children: [
                // header card
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(14),
                    child: Row(
                      children: [
                        _ModuleIcon(title: module.name, size: 44),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(module.name, style: Theme.of(context).textTheme.titleMedium),
                              const SizedBox(height: 4),
                              Wrap(
                                spacing: 8,
                                runSpacing: 8,
                                children: [
                                  Chip(label: Text(module.semester)),
                                  Chip(label: Text("${posts.length} tips")),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 6),

                Expanded(
                  child: posts.isEmpty
                      ? const _EmptyState(
                          icon: Icons.chat_bubble_outline,
                          title: "No tips for this module",
                          subtitle: "Be the first to share one via the Post tab.",
                        )
                      : ListView.builder(
                          padding: EdgeInsets.zero,
                          itemCount: posts.length,
                          itemBuilder: (context, index) {
                            final p = posts[index];
                            return _PostCard(
                              post: p,
                              onLike: () => state.likePost(p),
                              compactHeader: true,
                            );
                          },
                        ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/* =========================
   UI HELPERS
========================= */

class _PostCard extends StatelessWidget {
  final TipPost post;
  final VoidCallback onLike;
  final bool compactHeader;

  const _PostCard({
    required this.post,
    required this.onLike,
    this.compactHeader = false,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                _AvatarInitials(name: post.author),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(post.author, style: const TextStyle(fontWeight: FontWeight.w800)),
                      const SizedBox(height: 2),
                      Text(
                        "${post.moduleName} • ${post.semester}",
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                    ],
                  ),
                ),
                if (!compactHeader)
                  Chip(
                    label: Text(post.moduleName),
                  ),
              ],
            ),
            const SizedBox(height: 10),
            const Divider(),
            const SizedBox(height: 10),
            Text(post.text),
            const SizedBox(height: 8),
            Row(
              children: [
                InkWell(
                  borderRadius: BorderRadius.circular(999),
                  onTap: onLike,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                    child: Row(
                      children: [
                        Icon(Icons.thumb_up_alt_outlined, size: 18, color: scheme.primary),
                        const SizedBox(width: 8),
                        Text(
                          "${post.likes}",
                          style: const TextStyle(fontWeight: FontWeight.w800),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _EmptyState extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;

  const _EmptyState({
    required this.icon,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 420),
        child: Card(
          child: Padding(
            padding: const EdgeInsets.all(18),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                CircleAvatar(
                  radius: 32,
                  backgroundColor: scheme.primary.withOpacity(0.10),
                  child: Icon(icon, size: 34, color: scheme.primary),
                ),
                const SizedBox(height: 12),
                Text(title, style: Theme.of(context).textTheme.titleMedium),
                const SizedBox(height: 6),
                Text(
                  subtitle,
                  style: Theme.of(context).textTheme.bodySmall,
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _AvatarInitials extends StatelessWidget {
  final String name;

  const _AvatarInitials({required this.name});

  String _initials(String s) {
    final parts = s.trim().split(RegExp(r"\s+"));
    if (parts.isEmpty) return "?";
    final first = parts.first.isNotEmpty ? parts.first[0] : "?";
    final second = parts.length > 1 && parts[1].isNotEmpty ? parts[1][0] : "";
    return (first + second).toUpperCase();
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return CircleAvatar(
      radius: 18,
      backgroundColor: scheme.primary.withOpacity(0.10),
      child: Text(
        _initials(name),
        style: TextStyle(fontWeight: FontWeight.w900, color: scheme.primary),
      ),
    );
  }
}

class _ModuleIcon extends StatelessWidget {
  final String title;
  final double size;

  const _ModuleIcon({required this.title, this.size = 40});

  IconData _pickIcon(String name) {
    final n = name.toLowerCase();
    if (n.contains("math")) return Icons.functions;
    if (n.contains("program")) return Icons.code;
    if (n.contains("database")) return Icons.storage;
    return Icons.menu_book_outlined;
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: scheme.primary.withOpacity(0.10),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Icon(_pickIcon(title), color: scheme.primary),
    );
  }
}

/* =========================
   MAX WIDTH HELPER
========================= */
class MaxWidth extends StatelessWidget {
  final Widget child;
  final double max;

  const MaxWidth({super.key, required this.child, this.max = 1000});

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.topCenter,
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: max),
        child: child,
      ),
    );
  }
}
