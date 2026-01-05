import 'package:flutter/material.dart';
import 'dart:async'; // Required for the Splash Screen timer

void main() {
  runApp(const LocalRentzApp());
}

// ==========================================
// 1. THEME & COLORS
// ==========================================

class AppColors {
  static const Color primaryGreen = Color(0xFFD9F4BD);
  static const Color textBlack = Color(0xFF1A1A1A);
  static const Color textGrey = Color(0xFF757575);
  static const Color borderGrey = Color(0xFFE0E0E0);
  static const Color orangeAccent = Color(0xFFF27121);
  static const Color successGreen = Color(0xFF4CAF50);
  static const Color darkButton = Color(0xFF2C3E50);
  static const Color lightOrangeBg = Color(0xFFFFF8E1);
  static const Color tabBg = Color(0xFFF2F2F2);
  static const Color lightGreenBanner = Color(0xFFF1F8E9);
  static const Color lightPurpleBg = Color(0xFFF3E5F5);
  static const Color splashBackground = Color(
    0xFF2B3A33,
  ); // Dark Green for Splash
}

class LocalRentzApp extends StatelessWidget {
  const LocalRentzApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Local Rentz',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        scaffoldBackgroundColor: Colors.white,
        primaryColor: AppColors.primaryGreen,
        fontFamily: 'Roboto',
        colorScheme: ColorScheme.fromSeed(seedColor: AppColors.primaryGreen),
        useMaterial3: true,
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: Colors.white,
          contentPadding: const EdgeInsets.symmetric(
            vertical: 16,
            horizontal: 16,
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: AppColors.borderGrey),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: AppColors.borderGrey),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(
              color: AppColors.textBlack,
              width: 1.5,
            ),
          ),
        ),
      ),
      // CHANGE: App starts at SplashScreen
      home: const SplashScreen(),
    );
  }
}

// ==========================================
// 2. GLOBAL NAVIGATION HELPER
// ==========================================

void handleBottomNavTap(BuildContext context, int index, int currentIndex) {
  if (index == currentIndex) return;

  Widget nextScreen;
  switch (index) {
    case 0:
      nextScreen = const HomeScreen();
      break;
    case 1:
      nextScreen = const RentalsScreen();
      break;
    case 2:
      nextScreen = const FavoritesScreen();
      break;
    case 3:
      nextScreen = const InboxScreen();
      break;
    case 4:
      nextScreen = const MoreScreen();
      break;
    default:
      return;
  }

  Navigator.pushAndRemoveUntil(
    context,
    MaterialPageRoute(builder: (context) => nextScreen),
    (route) => false,
  );
}

// ==========================================
// 3. REUSABLE WIDGETS
// ==========================================

class PrimaryButton extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;

  const PrimaryButton({super.key, required this.text, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.primaryGreen,
        foregroundColor: AppColors.textBlack,
        elevation: 0,
        minimumSize: const Size(double.infinity, 56),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        textStyle: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
      ),
      onPressed: onPressed,
      child: Text(text),
    );
  }
}

class SocialButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final Color? iconColor;

  const SocialButton({
    super.key,
    required this.icon,
    required this.label,
    required this.onTap,
    this.iconColor,
  });

  @override
  Widget build(BuildContext context) {
    return OutlinedButton(
      style: OutlinedButton.styleFrom(
        minimumSize: const Size(double.infinity, 56),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        side: const BorderSide(color: AppColors.borderGrey),
        foregroundColor: AppColors.textBlack,
        alignment: Alignment.centerLeft,
      ),
      onPressed: onTap,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: iconColor ?? AppColors.textBlack),
          const SizedBox(width: 12),
          Text(label, style: const TextStyle(fontWeight: FontWeight.w600)),
        ],
      ),
    );
  }
}

// ==========================================
// 4. SPLASH & AUTH SCREENS
// ==========================================

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    // Navigate to Onboarding after 3 seconds
    Timer(const Duration(seconds: 3), () {
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(builder: (context) => const OnboardingScreen()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.splashBackground,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Displays your logo.png
            Image.asset(
              'assets/logo.png',
              width: 150,
              height: 150,
              errorBuilder: (context, error, stackTrace) {
                // Fallback icon if asset isn't found
                return const Icon(
                  Icons.eco,
                  size: 80,
                  color: AppColors.primaryGreen,
                );
              },
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  void _showAuthSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => const AuthBottomSheet(),
    );
  }

  // Reusable widget for each page of the walkthrough
  Widget _buildPageContent() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          width: 150,
          height: 200,
          decoration: BoxDecoration(
            color: Colors.grey[100],
            borderRadius: BorderRadius.circular(20),
          ),
          child: const Icon(Icons.image_outlined, size: 60, color: Colors.grey),
        ),
        const SizedBox(height: 48),
        const Text(
          "Lorem ipsum dolor",
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 40, vertical: 16),
          child: Text(
            "Excepteur sint occaecat cupidatat non proident, sunt in culpa qui officia deserunt mollit anim id est laborum.",
            textAlign: TextAlign.center,
            style: TextStyle(color: AppColors.textGrey, height: 1.5),
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: PageView(
                children: [
                  _buildPageContent(), // Page 1
                  _buildPageContent(), // Page 2
                  _buildPageContent(), // Page 3
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                children: [
                  // Indicators (Walkthrough style from image)
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(
                        width: 30,
                        height: 4,
                        decoration: BoxDecoration(
                          color: AppColors.orangeAccent,
                          borderRadius: BorderRadius.circular(2),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Container(
                        width: 20,
                        height: 4,
                        decoration: BoxDecoration(
                          color: Colors.grey[300],
                          borderRadius: BorderRadius.circular(2),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Container(
                        width: 20,
                        height: 4,
                        decoration: BoxDecoration(
                          color: Colors.grey[300],
                          borderRadius: BorderRadius.circular(2),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 32),
                  PrimaryButton(
                    text: "Log in or Sign up",
                    onPressed: () => _showAuthSheet(context),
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

class AuthBottomSheet extends StatelessWidget {
  const AuthBottomSheet({super.key});

  @override
  Widget build(BuildContext context) {
    return DraggableScrollableSheet(
      initialChildSize: 0.9,
      minChildSize: 0.5,
      maxChildSize: 0.95,
      expand: false,
      builder: (_, controller) {
        return Container(
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: ListView(
            controller: controller,
            children: [
              const SizedBox(height: 12),
              Center(
                child: Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: Colors.grey[300],
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const SizedBox(width: 40),
                  const Text(
                    "Log in or Sign up",
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                  ),
                  IconButton(
                    icon: const Icon(Icons.close, color: Colors.grey),
                    onPressed: () => Navigator.pop(context),
                  ),
                ],
              ),
              const SizedBox(height: 24),
              const Text(
                "Email address",
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              TextField(
                decoration: InputDecoration(
                  hintText: "myemail@address.com",
                  prefixIcon: const Icon(Icons.email_outlined),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
              const SizedBox(height: 24),
              PrimaryButton(
                text: "Continue",
                onPressed: () {
                  Navigator.pop(context);
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const SignUpFormScreen(),
                    ),
                  );
                },
              ),
              const SizedBox(height: 16),
              Center(
                child: GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const ForgotPasswordScreen(),
                      ),
                    );
                  },
                  child: const Text(
                    "Forgot password?",
                    style: TextStyle(
                      color: AppColors.textGrey,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 24),
              const Row(
                children: [
                  Expanded(child: Divider()),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16),
                    child: Text("OR", style: TextStyle(color: Colors.grey)),
                  ),
                  Expanded(child: Divider()),
                ],
              ),
              const SizedBox(height: 24),
              SocialButton(
                icon: Icons.phone_android,
                label: "Continue with Phone",
                onTap: () {},
              ),
              const SizedBox(height: 12),
              SocialButton(
                icon: Icons.apple,
                label: "Continue with Apple",
                onTap: () {},
              ),
              const SizedBox(height: 12),
              SocialButton(
                icon: Icons.g_mobiledata,
                label: "Continue with Google",
                onTap: () {},
                iconColor: Colors.blue,
              ),
              const SizedBox(height: 40),
            ],
          ),
        );
      },
    );
  }
}

class SignUpFormScreen extends StatefulWidget {
  const SignUpFormScreen({super.key});

  @override
  State<SignUpFormScreen> createState() => _SignUpFormScreenState();
}

class _SignUpFormScreenState extends State<SignUpFormScreen> {
  final _passwordController = TextEditingController();
  bool _obscurePassword = true;
  bool _hasMinLength = false;
  bool _hasSpecialChar = false;

  @override
  void initState() {
    super.initState();
    _passwordController.addListener(_validatePassword);
  }

  void _validatePassword() {
    final pass = _passwordController.text;
    setState(() {
      _hasMinLength = pass.length >= 8;
      _hasSpecialChar = pass.contains(RegExp(r'[!@#$%^&*(),.?":{}|<>]'));
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.black, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          "Finish signing up",
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildLabel("First name"),
            _buildTextField(hint: "John"),
            const SizedBox(height: 16),
            _buildLabel("Last name"),
            _buildTextField(hint: "Doe"),
            const SizedBox(height: 16),
            _buildLabel("Birthday"),
            _buildTextField(hint: "01 / 09 / 1991", icon: Icons.cake_outlined),
            const SizedBox(height: 16),
            _buildLabel("Email address"),
            _buildTextField(
              hint: "myemail@address.com",
              icon: Icons.email_outlined,
            ),
            const SizedBox(height: 16),

            _buildLabel("Password"),
            TextField(
              controller: _passwordController,
              obscureText: _obscurePassword,
              decoration: InputDecoration(
                hintText: "*********",
                prefixIcon: const Icon(Icons.vpn_key_outlined),
                suffixIcon: IconButton(
                  icon: Icon(
                    _obscurePassword
                        ? Icons.visibility_outlined
                        : Icons.visibility_off_outlined,
                  ),
                  onPressed: () =>
                      setState(() => _obscurePassword = !_obscurePassword),
                ),
              ),
            ),
            const SizedBox(height: 16),
            _buildValidationRow("Must be at least 8 characters", _hasMinLength),
            const SizedBox(height: 8),
            _buildValidationRow(
              "Must contain one special character",
              _hasSpecialChar,
            ),
            const SizedBox(height: 24),
            const Text(
              "By selecting Agree and continue, I agree to...",
              style: TextStyle(color: AppColors.textBlack, height: 1.4),
            ),
            const SizedBox(height: 24),
            PrimaryButton(
              text: "Agree and continue",
              onPressed: () {
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(builder: (context) => const HomeScreen()),
                  (route) => false,
                );
              },
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  Widget _buildLabel(String label) => Padding(
    padding: const EdgeInsets.only(bottom: 8.0),
    child: Text(
      label,
      style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
    ),
  );
  Widget _buildTextField({required String hint, IconData? icon}) => TextField(
    decoration: InputDecoration(
      hintText: hint,
      prefixIcon: icon != null ? Icon(icon) : null,
    ),
  );
  Widget _buildValidationRow(String text, bool isValid) => Row(
    children: [
      Icon(
        Icons.check_circle,
        size: 20,
        color: isValid ? Colors.green[800] : Colors.grey[400],
      ),
      const SizedBox(width: 8),
      Text(
        text,
        style: TextStyle(
          color: isValid ? Colors.green[800] : Colors.grey[600],
          fontSize: 13,
        ),
      ),
    ],
  );
}

class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  int _currentStep = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.black, size: 20),
          onPressed: () => _currentStep == 0
              ? Navigator.pop(context)
              : setState(() => _currentStep--),
        ),
        title: const Text(
          "Forgot Password",
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: _buildCurrentStep(),
        ),
      ),
    );
  }

  Widget _buildCurrentStep() {
    switch (_currentStep) {
      case 0:
        return _buildStepView(
          Icons.email,
          Colors.orangeAccent,
          "Check your email",
          "We sent a password reset link to\nemail@example.com",
          "Open email app",
          () => setState(() => _currentStep = 1),
        );
      case 1:
        return _SetNewPasswordForm(
          onSuccess: () => setState(() => _currentStep = 2),
        );
      case 2:
        return _buildStepView(
          Icons.check,
          AppColors.successGreen,
          "Password reset",
          "Your password has been successfully reset.",
          "Continue",
          () => Navigator.popUntil(context, (route) => route.isFirst),
        );
      default:
        return Container();
    }
  }

  Widget _buildStepView(
    IconData icon,
    Color color,
    String title,
    String desc,
    String btnText,
    VoidCallback onTap,
  ) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          width: 80,
          height: 80,
          decoration: BoxDecoration(
            color: color.withOpacity(0.1),
            shape: BoxShape.circle,
          ),
          child: Icon(icon, size: 40, color: color),
        ),
        const SizedBox(height: 24),
        Text(
          title,
          style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 12),
        Text(
          desc,
          textAlign: TextAlign.center,
          style: const TextStyle(color: AppColors.textGrey, height: 1.5),
        ),
        const SizedBox(height: 32),
        PrimaryButton(text: btnText, onPressed: onTap),
      ],
    );
  }
}

class _SetNewPasswordForm extends StatelessWidget {
  final VoidCallback onSuccess;
  const _SetNewPasswordForm({required this.onSuccess});
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const Text(
          "Set new password",
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 24),
        const TextField(
          decoration: InputDecoration(
            hintText: "New Password",
            prefixIcon: Icon(Icons.lock_outline),
          ),
        ),
        const SizedBox(height: 24),
        PrimaryButton(text: "Reset password", onPressed: onSuccess),
      ],
    );
  }
}

// ==========================================
// 5. MAIN TABS (Home, Rentals, Inbox, More)
// ==========================================

// --- 5.1 HOME SCREEN ---
class HomeScreen extends StatefulWidget {
  final bool showSuccessAlert;
  const HomeScreen({super.key, this.showSuccessAlert = false});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  bool _showSuccessAlert = false;
  bool _showVerificationBanner =
      true; // Default to true for first login simulation

  @override
  void initState() {
    super.initState();
    if (widget.showSuccessAlert) {
      _showSuccessAlert = true;
      _showVerificationBanner = false;
    }
  }

  void _onBottomNavTapped(int index) {
    if (index == 1) {
      // Tapping "Rentals" goes to RentalsScreen
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => const RentalsScreen()),
      );
    } else if (index == 2) {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => const FavoritesScreen()),
      );
    } else if (index == 3) {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => const InboxScreen()),
      );
    } else if (index == 4) {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => const MoreScreen()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      // Removed Scaffold's FloatingActionButton to use Stack positioning instead
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 0,
        onTap: _onBottomNavTapped,
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Colors.black,
        unselectedItemColor: Colors.grey,
        showSelectedLabels: true,
        showUnselectedLabels: true,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.search), label: "Explore"),
          BottomNavigationBarItem(
            icon: Icon(Icons.location_on_outlined),
            label: "Rentals",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.favorite_border),
            label: "Favorites",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.chat_bubble_outline),
            label: "Inbox",
          ),
          BottomNavigationBarItem(icon: Icon(Icons.grid_view), label: "More"),
        ],
      ),
      body: Stack(
        children: [
          SafeArea(
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 12,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Row(
                        children: [
                          Icon(
                            Icons.location_on_outlined,
                            color: Colors.grey,
                            size: 20,
                          ),
                          SizedBox(width: 8),
                          Text(
                            "Now • 200 W 47th St",
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),
                          Icon(Icons.keyboard_arrow_down),
                        ],
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.primaryGreen,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: const Row(
                          children: [
                            Icon(Icons.add, size: 16),
                            SizedBox(width: 4),
                            Text(
                              "New",
                              style: TextStyle(fontWeight: FontWeight.bold),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 8,
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: Container(
                          height: 50,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            border: Border.all(color: AppColors.borderGrey),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: const Row(
                            children: [
                              SizedBox(width: 12),
                              Icon(Icons.search, color: Colors.grey),
                              SizedBox(width: 12),
                              Text(
                                "Search for anything",
                                style: TextStyle(color: Colors.grey),
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      GestureDetector(
                        onTap: () {
                          showModalBottomSheet(
                            context: context,
                            isScrollControlled: true,
                            backgroundColor: Colors.white,
                            shape: const RoundedRectangleBorder(
                              borderRadius: BorderRadius.vertical(
                                top: Radius.circular(20),
                              ),
                            ),
                            builder: (context) => const FiltersBottomSheet(),
                          );
                        },
                        child: Container(
                          height: 50,
                          width: 50,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: Colors.grey[100],
                          ),
                          child: const Icon(Icons.filter_list),
                        ),
                      ),
                    ],
                  ),
                ),
                const SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  padding: EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                  child: Row(
                    children: [
                      _CategoryItem(text: "Water sports"),
                      _CategoryItem(text: "Bicycles"),
                      _CategoryItem(text: "Vehicles"),
                      _CategoryItem(text: "Water Vehicles"),
                      _CategoryItem(text: "Party"),
                    ],
                  ),
                ),
                Expanded(
                  child: ListView(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    children: const [
                      ProductCard(
                        title: "Bicycle - Fixie",
                        price: "12",
                        rating: "4.9",
                        address: "200 W 47th St, NY",
                        distance: "1.4 miles",
                        imageUrl: "https://via.placeholder.com/400x200",
                      ),
                      ProductCard(
                        title: "Mountain Bike",
                        price: "22",
                        rating: "4.6",
                        address: "200 W 47th St, NY",
                        distance: "1.4 miles",
                        imageUrl: "https://via.placeholder.com/400x200",
                      ),
                      ProductCard(
                        title: "Fishing Rod",
                        price: "12",
                        rating: "4.9",
                        address: "200 W 47th St, NY",
                        distance: "1.6 miles",
                        imageUrl: "https://via.placeholder.com/400x200",
                      ),
                      ProductCard(
                        title: "Canon Camera DSLR",
                        price: "34",
                        rating: "4.8",
                        address: "200 W 47th St, NY",
                        distance: "2.4 miles",
                        imageUrl: "https://via.placeholder.com/400x200",
                      ),
                      SizedBox(
                        height: 140,
                      ), // Increased padding to clear banner
                    ],
                  ),
                ),
              ],
            ),
          ),

          // VERIFICATION BANNER
          if (_showVerificationBanner)
            Positioned(
              bottom: 16,
              left: 16,
              right: 16,
              child: GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const AccountVerificationScreen(),
                    ),
                  );
                },
                child: Container(
                  decoration: BoxDecoration(
                    color: AppColors.lightGreenBanner,
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.05),
                        blurRadius: 10,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 16,
                  ),
                  child: Row(
                    children: [
                      const Icon(
                        Icons.verified_user_outlined,
                        color: AppColors.successGreen,
                      ),
                      const SizedBox(width: 12),
                      const Expanded(
                        child: Text(
                          "Tap here to finish verifying your account and get extra benefits.",
                          style: TextStyle(
                            color: Colors.black87,
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                      GestureDetector(
                        onTap: () =>
                            setState(() => _showVerificationBanner = false),
                        child: const Icon(
                          Icons.close,
                          size: 20,
                          color: Colors.grey,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),

          // MAP VIEW BUTTON (Manually positioned to slide up if banner is visible)
          Positioned(
            bottom: _showVerificationBanner ? 90 : 24, // Moves up if banner is visible
            left: 0,
            right: 0,
            child: Center(
              child: SizedBox(
                height: 44, // <--- 1. Set a smaller specific height here
                child: FloatingActionButton.extended(
                  onPressed: () => Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const LocationScreen()),
                  ),
                  backgroundColor: AppColors.darkButton,
                  // 2. Reduce elevation for a more compact look
                  elevation: 3, 
                  // 3. Make icon smaller to fit
                  icon: const Icon(Icons.map_outlined, color: Colors.white, size: 16), 
                  // 4. Make text smaller to fit
                  label: const Text(
                    "Map view",
                    style: TextStyle(
                      color: Colors.white, 
                      fontSize: 15, 
                      fontWeight: FontWeight.w600
                    ),
                  ),
                ),
              ),
            ),
          ),
          // SUCCESS ALERT OVERLAY
          if (_showSuccessAlert)
            Positioned(
              bottom: 80,
              left: 24,
              right: 24,
              child: Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: const Color(0xFF2C3E50),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  children: [
                    const Icon(
                      Icons.check_circle,
                      color: AppColors.primaryGreen,
                    ),
                    const SizedBox(width: 12),
                    const Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Successfully booked!",
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(
                            "Hooray, You've successfully booked the item.",
                            style: TextStyle(
                              color: Colors.white70,
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                    ),
                    IconButton(
                      icon: const Icon(Icons.close, color: Colors.white),
                      onPressed: () {
                        setState(() {
                          _showSuccessAlert = false;
                        });
                      },
                    ),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _CategoryItem extends StatelessWidget {
  final String text;
  const _CategoryItem({required this.text});
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 24.0),
      child: Text(
        text,
        style: const TextStyle(
          color: AppColors.textGrey,
          fontSize: 16,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }
}

// --- 5. Product Card ---

class ProductCard extends StatelessWidget {
  final String title;
  final String price;
  final String rating;
  final String address;
  final String distance;
  final String imageUrl;

  const ProductCard({
    super.key,
    required this.title,
    required this.price,
    required this.rating,
    required this.address,
    required this.distance,
    required this.imageUrl,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => const ProductDetailsScreen()),
        );
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                Container(
                  height: 180,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: Colors.grey[300],
                    borderRadius: BorderRadius.circular(16),
                    image: const DecorationImage(
                      image: NetworkImage(
                        "https://via.placeholder.com/400x200",
                      ),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                Positioned(
                  top: 12,
                  right: 12,
                  child: Container(
                    padding: const EdgeInsets.all(8),
                    decoration: const BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(Icons.star_border, size: 20),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                  ),
                ),
                Row(
                  children: [
                    const Icon(Icons.star, size: 16, color: Colors.black),
                    const SizedBox(width: 4),
                    Text(
                      rating,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 4),
            RichText(
              text: TextSpan(
                text: "\$$price USD ",
                style: const TextStyle(
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                ),
                children: const [
                  TextSpan(
                    text: "per day",
                    style: TextStyle(
                      color: AppColors.textGrey,
                      fontWeight: FontWeight.normal,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                const Icon(
                  Icons.location_on_outlined,
                  size: 16,
                  color: AppColors.textGrey,
                ),
                const SizedBox(width: 4),
                Text(
                  address,
                  style: const TextStyle(
                    color: AppColors.textGrey,
                    fontSize: 12,
                  ),
                ),
                const SizedBox(width: 16),
                const Icon(
                  Icons.directions_walk,
                  size: 16,
                  color: AppColors.textGrey,
                ),
                const SizedBox(width: 4),
                Text(
                  distance,
                  style: const TextStyle(
                    color: AppColors.textGrey,
                    fontSize: 12,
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

// --- 6. Rentals Screen (Core Management Hub) ---

class RentalsScreen extends StatefulWidget {
  const RentalsScreen({super.key});

  @override
  State<RentalsScreen> createState() => _RentalsScreenState();
}

class _RentalsScreenState extends State<RentalsScreen> {
  bool _showReviewSuccess = false;

  void _onBottomNavTapped(BuildContext context, int index) {
    if (index == 0) {
      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(builder: (context) => const HomeScreen()),
        (route) => false,
      );
    } else if (index == 2) {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => const FavoritesScreen()),
      );
    } else if (index == 3) {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => const InboxScreen()),
      );
    } else if (index == 4) {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => const MoreScreen()),
      );
    }
  }

  void _handleReviewSubmitted() {
    setState(() => _showReviewSuccess = true);
    Future.delayed(const Duration(seconds: 3), () {
      if (mounted) setState(() => _showReviewSuccess = false);
    });
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        body: Stack(
          children: [
            SafeArea(
              child: Column(
                children: [
                  // --- FIX STARTS HERE ---
                  Container(
                    margin: const EdgeInsets.all(24),
                    height: 56, // Fixed height for the tab container
                    decoration: BoxDecoration(
                      color: AppColors.tabBg, // Grey background
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(
                        4.0,
                      ), // Gap between indicator and edge
                      child: TabBar(
                        indicator: BoxDecoration(
                          color: AppColors.primaryGreen, // Green highlighter
                          borderRadius: BorderRadius.circular(12),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.05),
                              blurRadius: 4,
                              offset: const Offset(0, 2),
                            ),
                          ],
                        ),
                        indicatorSize: TabBarIndicatorSize
                            .tab, // Makes it fill the full width
                        labelColor: Colors.black,
                        labelStyle: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 14,
                        ),
                        unselectedLabelColor: AppColors.textGrey,
                        dividerColor: Colors.transparent,
                        tabs: const [
                          Tab(text: "Rentals"),
                          Tab(text: "Rented items"),
                        ],
                      ),
                    ),
                  ),

                  // --- FIX ENDS HERE ---
                  Expanded(
                    child: TabBarView(
                      children: [
                        _buildRentalsTab(context),
                        const Center(child: Text("Items you are renting out")),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            Positioned(
              left: 0,
              right: 0,
              bottom: 0,
              child: BottomNavigationBar(
                currentIndex: 1,
                onTap: (index) => _onBottomNavTapped(context, index),
                type: BottomNavigationBarType.fixed,
                selectedItemColor: Colors.black,
                items: const [
                  BottomNavigationBarItem(
                    icon: Icon(Icons.search),
                    label: "Explore",
                  ),
                  BottomNavigationBarItem(
                    icon: Icon(Icons.location_on_outlined),
                    label: "Rentals",
                  ),
                  BottomNavigationBarItem(
                    icon: Icon(Icons.favorite_border),
                    label: "Favorites",
                  ),
                  BottomNavigationBarItem(
                    icon: Icon(Icons.chat_bubble_outline),
                    label: "Inbox",
                  ),
                  BottomNavigationBarItem(
                    icon: Icon(Icons.grid_view),
                    label: "More",
                  ),
                ],
              ),
            ),

            if (_showReviewSuccess)
              Positioned(
                bottom: 80,
                left: 24,
                right: 24,
                child: Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: AppColors.darkButton,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    children: [
                      const Icon(
                        Icons.check_circle,
                        color: AppColors.primaryGreen,
                      ),
                      const SizedBox(width: 12),
                      const Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Thank you for the review",
                              style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Text(
                              "Your review has been submitted.",
                              style: TextStyle(
                                color: Colors.white70,
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                      ),
                      IconButton(
                        icon: const Icon(Icons.close, color: Colors.white),
                        onPressed: () =>
                            setState(() => _showReviewSuccess = false),
                      ),
                    ],
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildRentalsTab(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      children: [
        const Text(
          "Upcoming rentals",
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 16),
        _RentalCard(
          title: "Mountain Bike",
          date: "Wed, 15 March - Tue, 21 March",
          location: "200 W 47th St, NY",
          imageUrl: "https://via.placeholder.com/150",
          onTap: () => Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => const RentalBookingDetailsScreen(isActive: true),
            ),
          ),
        ),
        _RentalCard(
          title: "Camera Tripod",
          date: "Wed, 15 March - Tue, 21 March",
          location: "200 W 47th St, NY",
          imageUrl: "https://via.placeholder.com/150",
          onTap: () => Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => const RentalBookingDetailsScreen(isActive: true),
            ),
          ),
        ),
        const SizedBox(height: 32),
        const Text(
          "History",
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 16),
        _RentalCard(
          title: "Canon Camera DSLR",
          date: "Wed, 15 March - Tue, 21 March",
          location: "200 W 47th St, NY",
          imageUrl: "https://via.placeholder.com/150",
          showRateButton: true,
          onRatePressed: () {
            showModalBottomSheet(
              context: context,
              isScrollControlled: true,
              backgroundColor: Colors.white,
              shape: const RoundedRectangleBorder(
                borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
              ),
              builder: (ctx) =>
                  RateRentalSheet(onSubmitted: _handleReviewSubmitted),
            );
          },
          onTap: () => Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => const RentalBookingDetailsScreen(isActive: false),
            ),
          ),
        ),
        _RentalCard(
          title: "Bicycle - Fixie",
          date: "Wed, 15 March - Tue, 21 March",
          location: "200 W 47th St, NY",
          imageUrl: "https://via.placeholder.com/150",
          showRateButton: true,
          onRatePressed: () {
            showModalBottomSheet(
              context: context,
              isScrollControlled: true,
              backgroundColor: Colors.white,
              shape: const RoundedRectangleBorder(
                borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
              ),
              builder: (ctx) =>
                  RateRentalSheet(onSubmitted: _handleReviewSubmitted),
            );
          },
          onTap: () => Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => const RentalBookingDetailsScreen(isActive: false),
            ),
          ),
        ),
        const SizedBox(height: 100),
      ],
    );
  }
}

class _RentalCard extends StatelessWidget {
  final String title;
  final String date;
  final String location;
  final String imageUrl;
  final bool showRateButton;
  final VoidCallback onTap;
  final VoidCallback? onRatePressed;

  const _RentalCard({
    required this.title,
    required this.date,
    required this.location,
    required this.imageUrl,
    this.showRateButton = false,
    required this.onTap,
    this.onRatePressed,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 24),
        child: Column(
          children: [
            Row(
              children: [
                Container(
                  width: 80,
                  height: 80,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    color: Colors.grey[300],
                    image: DecorationImage(
                      image: NetworkImage(imageUrl),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Row(
                        children: [
                          const Icon(
                            Icons.location_on_outlined,
                            size: 14,
                            color: Colors.grey,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            location,
                            style: const TextStyle(
                              color: AppColors.textGrey,
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Row(
                        children: [
                          const Icon(
                            Icons.calendar_today_outlined,
                            size: 14,
                            color: Colors.grey,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            date,
                            style: const TextStyle(
                              color: AppColors.textGrey,
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
            if (showRateButton) ...[
              const SizedBox(height: 12),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primaryGreen,
                    foregroundColor: Colors.black,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  onPressed: onRatePressed,
                  child: const Text(
                    "Rate rental",
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

// --- 7. Rental Booking Details Screen ---

class RentalBookingDetailsScreen extends StatelessWidget {
  final bool isActive;
  const RentalBookingDetailsScreen({super.key, required this.isActive});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Rental details",
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        actions: [
          TextButton(
            onPressed: () {},
            child: const Text(
              "Help",
              style: TextStyle(
                color: Colors.black,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Your rental",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Container(
                  width: 80,
                  height: 80,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    image: const DecorationImage(
                      image: NetworkImage("https://via.placeholder.com/150"),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        "Mountain Bike",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                      Row(
                        children: const [
                          Icon(Icons.location_on_outlined, size: 14),
                          Text(
                            " 200 W 47th St, NY",
                            style: TextStyle(fontSize: 12),
                          ),
                          SizedBox(width: 8),
                          Icon(Icons.directions_walk, size: 14),
                          Text(" 1.4 miles", style: TextStyle(fontSize: 12)),
                        ],
                      ),
                      Row(
                        children: const [
                          Icon(Icons.star, size: 14),
                          Text(
                            " 4.9 (482 reviews)",
                            style: TextStyle(fontSize: 12),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),
            _buildInfoRow(
              Icons.calendar_today_outlined,
              "Rental dates",
              "Wed, 15 March - Tue, 21 March",
            ),
            const SizedBox(height: 16),
            _buildInfoRow(
              Icons.location_on_outlined,
              "Pickup location",
              "200 W 47th St • London",
            ),
            const Padding(
              padding: EdgeInsets.only(left: 36),
              child: Text(
                "Open map",
                style: TextStyle(
                  decoration: TextDecoration.underline,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            const Divider(height: 48),

            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.blueAccent.withOpacity(0.3)),
                borderRadius: BorderRadius.circular(12),
                color: Colors.blue.withOpacity(0.02),
              ),
              child: Column(
                children: [
                  _buildPriceRow("Discount", "-\$29"),
                  _buildPriceRow("Subtotal", "\$148"),
                  _buildPriceRow("Service fee", "\$5"),
                  const Divider(),
                  _buildPriceRow("Total", "\$124", isBold: true),
                  const SizedBox(height: 12),
                  Row(
                    children: const [
                      Icon(Icons.credit_card, size: 16),
                      SizedBox(width: 8),
                      Text("Online payment"),
                      Spacer(),
                      Text("\$124"),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 32),

            if (isActive) ...[
              PrimaryButton(text: "Message owner", onPressed: () {}),
              const SizedBox(height: 16),
              OutlinedButton(
                onPressed: () {},
                style: OutlinedButton.styleFrom(
                  minimumSize: const Size(double.infinity, 56),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: const Text(
                  "Extend rental period",
                  style: TextStyle(
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ] else ...[
              PrimaryButton(
                text: "Rent again",
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const ProductDetailsScreen(),
                    ),
                  );
                },
              ),
            ],
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoRow(IconData icon, String label, String value) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, size: 20),
        const SizedBox(width: 16),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              label,
              style: const TextStyle(fontSize: 12, color: Colors.grey),
            ),
            Text(value, style: const TextStyle(fontWeight: FontWeight.bold)),
          ],
        ),
      ],
    );
  }

  Widget _buildPriceRow(String label, String value, {bool isBold = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: TextStyle(
              fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
            ),
          ),
          Text(
            value,
            style: TextStyle(
              fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
            ),
          ),
        ],
      ),
    );
  }
}

// --- 8. Rate Rental Flow ---

class RateRentalSheet extends StatefulWidget {
  final VoidCallback onSubmitted;
  const RateRentalSheet({super.key, required this.onSubmitted});

  @override
  State<RateRentalSheet> createState() => _RateRentalSheetState();
}

class _RateRentalSheetState extends State<RateRentalSheet> {
  int _step = 0;
  int _itemRating = 0; // Tracks stars for the item
  int _ownerRating = 0; // Tracks stars for the owner

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      height: MediaQuery.of(context).size.height * 0.6,
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      child: Column(
        children: [
          // Header
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const SizedBox(width: 40),
              const Text(
                "Rate rental",
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
              ),
              IconButton(
                icon: const Icon(Icons.close, color: Colors.grey),
                onPressed: () => Navigator.pop(context),
              ),
            ],
          ),
          const SizedBox(height: 24),

          Expanded(child: _buildStepContent()),

          PrimaryButton(
            text: _step == 2 ? "Submit review" : "Continue",
            onPressed: () {
              if (_step < 2) {
                setState(() => _step++);
              } else {
                Navigator.pop(context);
                widget.onSubmitted();
              }
            },
          )
        ],
      ),
    );
  }

  // Helper widget to build the interactive star row
  Widget _buildStarRow(int currentRating, Function(int) onRate) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(5, (index) {
        final starIndex = index + 1;
        return IconButton(
          onPressed: () => onRate(starIndex),
          iconSize: 40,
          padding: const EdgeInsets.all(4),
          constraints: const BoxConstraints(), // Removes default padding constraints
          icon: Icon(
            starIndex <= currentRating ? Icons.star : Icons.star_border,
            color: starIndex <= currentRating ? Colors.orange : Colors.grey[400],
          ),
        );
      }),
    );
  }

  Widget _buildStepContent() {
    switch (_step) {
      case 0:
        return Column(
          children: [
            const Text(
              "How was your rental?",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            const Text(
              "Excepteur sint occaecat cupidatat non proident, sunt in culpa qui officia deserunt.",
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.grey),
            ),
            const SizedBox(height: 32),
            // Functional Star Row for Item
            _buildStarRow(_itemRating, (rating) {
              setState(() => _itemRating = rating);
            }),
            const SizedBox(height: 16),
            const Text(
              "Your feedback is public",
              style: TextStyle(color: Colors.grey, fontSize: 12),
            ),
          ],
        );
      case 1:
        return Column(
          children: [
            const Text(
              "How was your rental?",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            // Read-only display of the rating selected in step 0
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(
                5,
                (index) => Icon(
                  index < _itemRating ? Icons.star : Icons.star_border,
                  size: 40,
                  color: index < _itemRating ? Colors.orange : Colors.grey[300],
                ),
              ),
            ),
            const SizedBox(height: 8),
            // Dynamic text based on rating
            Text(
              _itemRating >= 4 ? "Good" : (_itemRating > 2 ? "Average" : "Poor"),
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 24),
            const TextField(
              maxLines: 4,
              decoration: InputDecoration(
                hintText: "Type something",
                border: OutlineInputBorder(),
              ),
            )
          ],
        );
      case 2:
        return Column(
          children: [
            const Text(
              "Rate your interaction with the owner",
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 24),
            const CircleAvatar(
              radius: 30,
              backgroundImage: NetworkImage("https://via.placeholder.com/150"),
            ),
            const SizedBox(height: 8),
            const Text(
              "John Doe",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
            ),
            const SizedBox(height: 24),
            // Functional Star Row for Owner
            _buildStarRow(_ownerRating, (rating) {
              setState(() => _ownerRating = rating);
            }),
            const SizedBox(height: 8),
             Text(
              _ownerRating >= 4 ? "Excellent" : (_ownerRating > 2 ? "Good" : "Needs Improvement"),
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
          ],
        );
      default:
        return Container();
    }
  }
}
// --- 9. Filter & Brand & Checkout Sheets ---

class FiltersBottomSheet extends StatefulWidget {
  const FiltersBottomSheet({super.key});

  @override
  State<FiltersBottomSheet> createState() => _FiltersBottomSheetState();
}

class _FiltersBottomSheetState extends State<FiltersBottomSheet> {
  double _distance = 2.0;
  bool _availableToday = true;
  bool _deliveryAvailable = false;
  int _selectedSortIndex = 0;

  List<String> _selectedBrands = ["Dell", "Apple"];

  void _openBrandSelection() async {
    final result = await showModalBottomSheet<List<String>>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) =>
          BrandSelectionSheet(initialSelectedBrands: _selectedBrands),
    );

    if (result != null) {
      setState(() {
        _selectedBrands = result;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: MediaQuery.of(context).size.height * 0.85,
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                "Filters",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              IconButton(
                icon: const Icon(Icons.close, color: Colors.grey),
                onPressed: () => Navigator.pop(context),
              ),
            ],
          ),
          const SizedBox(height: 24),
          Expanded(
            child: ListView(
              children: [
                const Text(
                  "Sort by",
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                ),
                const SizedBox(height: 12),
                _buildRadioOption("Price low to high", 0),
                _buildRadioOption("Price high to low", 1),
                _buildRadioOption("Best reviewed", 2),
                const SizedBox(height: 24),

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      "Distance away",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                    Text(
                      "${_distance.toInt()} miles",
                      style: const TextStyle(color: AppColors.textGrey),
                    ),
                  ],
                ),
                Slider(
                  value: _distance,
                  min: 1,
                  max: 50,
                  activeColor: AppColors.primaryGreen,
                  inactiveColor: Colors.grey[200],
                  thumbColor: Colors.black,
                  onChanged: (val) => setState(() => _distance = val),
                ),
                const SizedBox(height: 24),

                const Text(
                  "Brands",
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                ),
                const SizedBox(height: 12),
                TextField(
                  readOnly: true,
                  onTap: _openBrandSelection,
                  decoration: InputDecoration(
                    hintText: "Select brands",
                    suffixIcon: const Icon(Icons.chevron_right),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: _selectedBrands
                      .map((brand) => _buildChip(brand))
                      .toList(),
                ),
                const SizedBox(height: 24),

                const Text(
                  "Other options",
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                ),
                const SizedBox(height: 12),
                _buildSwitchRow(
                  "Available today",
                  _availableToday,
                  (val) => setState(() => _availableToday = val),
                ),
                _buildSwitchRow(
                  "Delivery available",
                  _deliveryAvailable,
                  (val) => setState(() => _deliveryAvailable = val),
                ),
              ],
            ),
          ),
          const Divider(),
          const SizedBox(height: 16),
          Row(
            children: [
              TextButton(
                onPressed: () {
                  setState(() => _selectedBrands.clear());
                },
                child: const Text(
                  "Clear all",
                  style: TextStyle(color: Colors.black),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: PrimaryButton(
                  text: "Show 127 items",
                  onPressed: () => Navigator.pop(context),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildRadioOption(String title, int index) {
    final isSelected = _selectedSortIndex == index;
    return GestureDetector(
      onTap: () => setState(() => _selectedSortIndex = index),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12),
        color: Colors.transparent,
        child: Row(
          children: [
            Expanded(child: Text(title, style: const TextStyle(fontSize: 15))),
            Container(
              width: 20,
              height: 20,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: isSelected
                      ? AppColors.successGreen
                      : Colors.grey[400]!,
                  width: isSelected ? 6 : 1,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildChip(String label) {
    return Chip(
      label: Text(label),
      backgroundColor: const Color(0xFFF3E5F5),
      deleteIcon: const Icon(Icons.close, size: 14),
      onDeleted: () {
        setState(() {
          _selectedBrands.remove(label);
        });
      },
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
        side: BorderSide.none,
      ),
    );
  }

  Widget _buildSwitchRow(String title, bool value, Function(bool) onChanged) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: 4),
              const Text(
                "Excepteur sint occaecat cupidatat non proident",
                style: TextStyle(fontSize: 12, color: Colors.grey),
              ),
            ],
          ),
        ),
        Switch(
          value: value,
          onChanged: onChanged,
          activeColor: Colors.black,
          activeTrackColor: AppColors.primaryGreen,
        ),
      ],
    );
  }
}

class BrandSelectionSheet extends StatefulWidget {
  final List<String> initialSelectedBrands;

  const BrandSelectionSheet({super.key, required this.initialSelectedBrands});

  @override
  State<BrandSelectionSheet> createState() => _BrandSelectionSheetState();
}

class _BrandSelectionSheetState extends State<BrandSelectionSheet> {
  final List<String> _allBrands = [
    "Dell",
    "Apple",
    "Samsung",
    "Sony",
    "Canon",
    "Nikon",
    "GoPro",
    "Fujifilm",
    "Panasonic",
    "Olympus",
    "Leica",
    "Pentax",
    "Kodak",
    "Polaroid",
  ];

  late List<String> _tempSelectedBrands;
  String _searchQuery = "";

  @override
  void initState() {
    super.initState();
    _tempSelectedBrands = List.from(widget.initialSelectedBrands);
  }

  @override
  Widget build(BuildContext context) {
    final filteredBrands = _allBrands
        .where(
          (brand) => brand.toLowerCase().contains(_searchQuery.toLowerCase()),
        )
        .toList();

    return Container(
      height: MediaQuery.of(context).size.height * 0.85,
      padding: const EdgeInsets.all(24),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const SizedBox(width: 40),
              const Text(
                "Select or search for brands",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              IconButton(
                icon: const Icon(Icons.close, color: Colors.grey),
                onPressed: () => Navigator.pop(context),
              ),
            ],
          ),
          const SizedBox(height: 24),
          TextField(
            onChanged: (value) => setState(() => _searchQuery = value),
            decoration: InputDecoration(
              hintText: "Search for brands",
              prefixIcon: const Icon(Icons.search),
              contentPadding: const EdgeInsets.symmetric(
                vertical: 12,
                horizontal: 16,
              ),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: const BorderSide(color: AppColors.borderGrey),
              ),
            ),
          ),
          const SizedBox(height: 16),
          Expanded(
            child: ListView.builder(
              itemCount: filteredBrands.length,
              itemBuilder: (context, index) {
                final brand = filteredBrands[index];
                final isSelected = _tempSelectedBrands.contains(brand);

                return InkWell(
                  onTap: () {
                    setState(() {
                      if (isSelected) {
                        _tempSelectedBrands.remove(brand);
                      } else {
                        _tempSelectedBrands.add(brand);
                      }
                    });
                  },
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    child: Row(
                      children: [
                        Expanded(
                          child: Text(
                            brand,
                            style: const TextStyle(fontSize: 16),
                          ),
                        ),
                        Container(
                          width: 24,
                          height: 24,
                          decoration: BoxDecoration(
                            color: isSelected
                                ? AppColors.primaryGreen
                                : Colors.white,
                            borderRadius: BorderRadius.circular(6),
                            border: Border.all(
                              color: isSelected
                                  ? AppColors.primaryGreen
                                  : Colors.grey[300]!,
                            ),
                          ),
                          child: isSelected
                              ? const Icon(
                                  Icons.check,
                                  size: 16,
                                  color: Colors.black,
                                )
                              : null,
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 16),
          PrimaryButton(
            text: "Confirm selection",
            onPressed: () {
              Navigator.pop(context, _tempSelectedBrands);
            },
          ),
          const SizedBox(height: 16),
        ],
      ),
    );
  }
}

// --- 10. Product Details & Sub-screens ---

class ProductDetailsScreen extends StatefulWidget {
  const ProductDetailsScreen({super.key});

  @override
  State<ProductDetailsScreen> createState() => _ProductDetailsScreenState();
}

class _ProductDetailsScreenState extends State<ProductDetailsScreen> {
  bool _isFavorited = false;
  final Map<int, bool> _accordionState = {0: true, 1: false, 2: false};

  void _toggleAccordion(int index) {
    setState(() {
      _accordionState[index] = !(_accordionState[index] ?? false);
    });
  }

  void _showReportSheet() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => const ReportListingSheet(),
    );
  }

  void _showRentalPeriodSheet() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => const SelectRentalPeriodSheet(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      bottomNavigationBar: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.white,
          border: Border(top: BorderSide(color: Colors.grey[200]!)),
        ),
        child: SafeArea(
          child: Row(
            children: [
              Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  RichText(
                    text: const TextSpan(
                      text: "from \$22",
                      style: TextStyle(
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                        fontSize: 18,
                      ),
                      children: [
                        TextSpan(
                          text: " /day",
                          style: TextStyle(
                            fontWeight: FontWeight.normal,
                            fontSize: 14,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 4),
                  const Row(
                    children: [
                      Icon(
                        Icons.calendar_today_outlined,
                        size: 14,
                        color: Colors.grey,
                      ),
                      SizedBox(width: 4),
                      Text(
                        "Select period",
                        style: TextStyle(
                          color: Colors.grey,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              const Spacer(),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primaryGreen,
                  foregroundColor: Colors.black,
                  minimumSize: const Size(140, 50),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                onPressed: _showRentalPeriodSheet,
                child: const Text(
                  "Reserve",
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                ),
              ),
            ],
          ),
        ),
      ),
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 300,
            backgroundColor: Colors.white,
            leading: IconButton(
              icon: const CircleAvatar(
                backgroundColor: Colors.white,
                child: Icon(Icons.arrow_back, color: Colors.black),
              ),
              onPressed: () => Navigator.pop(context),
            ),
            actions: [
              IconButton(
                icon: const CircleAvatar(
                  backgroundColor: Colors.white,
                  child: Icon(Icons.share_outlined, color: Colors.black),
                ),
                onPressed: () {},
              ),
              IconButton(
                icon: CircleAvatar(
                  backgroundColor: Colors.white,
                  child: Icon(
                    _isFavorited ? Icons.favorite : Icons.favorite_border,
                    color: _isFavorited ? Colors.red : Colors.black,
                  ),
                ),
                onPressed: () => setState(() => _isFavorited = !_isFavorited),
              ),
              IconButton(
                icon: const CircleAvatar(
                  backgroundColor: Colors.white,
                  child: Icon(Icons.flag_outlined, color: Colors.black),
                ),
                onPressed: _showReportSheet,
              ),
              const SizedBox(width: 16),
            ],
            flexibleSpace: FlexibleSpaceBar(
              background: Image.network(
                "https://via.placeholder.com/600x400",
                fit: BoxFit.cover,
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "Mountain Bike",
                    style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    "Excepteur sint occaecat cupidatat non proident, sunt in culpa qui officia deserunt mollit anim id est laborum.",
                    style: TextStyle(color: AppColors.textGrey, height: 1.5),
                  ),
                  const SizedBox(height: 24),
                  Row(
                    children: [
                      _buildInfoTile(Icons.inventory_2_outlined, "Make", "BMX"),
                      const SizedBox(width: 40),
                      _buildInfoTile(Icons.grid_view, "Model", "All Trek 24"),
                    ],
                  ),
                  const Divider(height: 48),
                  const Text(
                    "Related services",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    "Excepteur sint occaecat cupidatat non proident.",
                    style: TextStyle(color: AppColors.textGrey),
                  ),
                  const SizedBox(height: 16),
                  _buildServiceRow(Icons.directions_bike, "Learn Trail Biking"),
                  _buildServiceRow(
                    Icons.cleaning_services_outlined,
                    "How to clean a Bike",
                  ),
                  const Divider(height: 48),
                  const Text(
                    "Other rental information",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 16),
                  _buildInfoRow(
                    Icons.local_shipping_outlined,
                    "This item can be shipped if the destination is within 5 miles",
                  ),
                  const SizedBox(height: 12),
                  _buildInfoRow(
                    Icons.verified_user_outlined,
                    "User must be verified",
                  ),
                  const Divider(height: 48),
                  const Text(
                    "Owner information",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      const CircleAvatar(
                        radius: 28,
                        backgroundImage: NetworkImage(
                          "https://via.placeholder.com/150",
                        ),
                      ),
                      const SizedBox(width: 16),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            "John Doe",
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 18,
                            ),
                          ),
                          Row(
                            children: const [
                              Icon(Icons.star, size: 16, color: Colors.orange),
                              SizedBox(width: 4),
                              Text(
                                "4.6 (seller rating)",
                                style: TextStyle(color: AppColors.textGrey),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    "Excepteur sint occaecat cupidatat non proident, sunt in culpa qui officia deserunt mollit anim id est laborum.",
                    style: TextStyle(color: AppColors.textGrey),
                  ),
                  const SizedBox(height: 24),
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton(
                          onPressed: () => Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const MessageOwnerScreen(),
                            ),
                          ),
                          style: OutlinedButton.styleFrom(
                            minimumSize: const Size(0, 50),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                            side: const BorderSide(color: AppColors.borderGrey),
                          ),
                          child: const Text(
                            "Send message",
                            style: TextStyle(
                              color: Colors.black,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: OutlinedButton(
                          onPressed: () => Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const OwnerProfileScreen(),
                            ),
                          ),
                          style: OutlinedButton.styleFrom(
                            minimumSize: const Size(0, 50),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                            side: const BorderSide(color: AppColors.borderGrey),
                          ),
                          child: const Text(
                            "View profile",
                            style: TextStyle(
                              color: Colors.black,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const Divider(height: 48),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        "Location",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      IconButton(
                        onPressed: () {},
                        icon: const Icon(Icons.chevron_right),
                      ),
                    ],
                  ),
                  const Row(
                    children: [
                      Icon(
                        Icons.location_on_outlined,
                        color: AppColors.textGrey,
                        size: 20,
                      ),
                      SizedBox(width: 8),
                      Text(
                        "200 W 47th St • London",
                        style: TextStyle(fontWeight: FontWeight.w500),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  GestureDetector(
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const LocationScreen(),
                      ),
                    ),
                    child: Container(
                      height: 150,
                      width: double.infinity,
                      decoration: BoxDecoration(
                        color: Colors.grey[200],
                        borderRadius: BorderRadius.circular(16),
                        image: const DecorationImage(
                          image: NetworkImage(
                            "https://via.placeholder.com/600x200",
                          ),
                          fit: BoxFit.cover,
                        ),
                      ),
                      child: Center(
                        child: Container(
                          padding: const EdgeInsets.all(12),
                          decoration: const BoxDecoration(
                            color: Colors.white,
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(
                            Icons.location_on,
                            color: AppColors.primaryGreen,
                          ),
                        ),
                      ),
                    ),
                  ),
                  const Divider(height: 48),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        "Reviews",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Row(
                        children: const [
                          Icon(Icons.star, size: 20, color: Colors.orange),
                          SizedBox(width: 4),
                          Text(
                            "4.9",
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),
                          Text(
                            " (482 reviews)",
                            style: TextStyle(color: AppColors.textGrey),
                          ),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  _buildReviewCard(
                    "Jess",
                    "1 week ago",
                    "Excepteur sint occaecat cupidatat non proident, sunt in culpa qui officia.",
                  ),
                  const SizedBox(height: 16),
                  OutlinedButton(
                    onPressed: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const AllReviewsScreen(),
                      ),
                    ),
                    style: OutlinedButton.styleFrom(
                      minimumSize: const Size(double.infinity, 50),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      side: const BorderSide(color: AppColors.borderGrey),
                    ),
                    child: const Text(
                      "View all reviews",
                      style: TextStyle(
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  const Divider(height: 48),
                  const Text(
                    "Other items from John",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 16),
                  SizedBox(
                    height: 350,
                    child: ListView(
                      scrollDirection: Axis.horizontal,
                      children: const [
                        SizedBox(
                          width: 250,
                          child: ProductCard(
                            title: "Fishing Rod",
                            price: "12",
                            rating: "4.9",
                            address: "NY",
                            distance: "1.6m",
                            imageUrl: "",
                          ),
                        ),
                        SizedBox(width: 16),
                        SizedBox(
                          width: 250,
                          child: ProductCard(
                            title: "Canon Camera",
                            price: "34",
                            rating: "4.8",
                            address: "NY",
                            distance: "2.4m",
                            imageUrl: "",
                          ),
                        ),
                      ],
                    ),
                  ),
                  const Divider(height: 48),
                  const Text(
                    "Frequently asked questions",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 16),
                  _buildAccordion(
                    0,
                    "Lorem ipsum dolor",
                    "Excepteur sint occaecat cupidatat non proident, sunt in culpa qui officia deserunt mollit anim id est laborum.",
                  ),
                  _buildAccordion(1, "Lorem ipsum dolor", "Short answer here."),
                  _buildAccordion(
                    2,
                    "Lorem ipsum dolor",
                    "Another detail about the rental policy.",
                  ),
                  const SizedBox(height: 40),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoTile(IconData icon, String label, String value) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: Colors.grey[100],
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(icon, color: Colors.black),
        ),
        const SizedBox(width: 12),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              label,
              style: const TextStyle(color: AppColors.textGrey, fontSize: 12),
            ),
            Text(
              value,
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildServiceRow(IconData icon, String text) => Padding(
    padding: const EdgeInsets.only(bottom: 12.0),
    child: Row(
      children: [
        Icon(icon, color: Colors.purple[300]),
        const SizedBox(width: 12),
        Text(text, style: const TextStyle(fontWeight: FontWeight.bold)),
      ],
    ),
  );
  Widget _buildInfoRow(IconData icon, String text) => Row(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Icon(icon, color: Colors.orangeAccent, size: 20),
      const SizedBox(width: 12),
      Expanded(
        child: Text(text, style: const TextStyle(color: Colors.black87)),
      ),
    ],
  );
  Widget _buildReviewCard(
    String name,
    String time,
    String content,
  ) => Container(
    padding: const EdgeInsets.all(16),
    decoration: BoxDecoration(
      border: Border.all(color: AppColors.borderGrey),
      borderRadius: BorderRadius.circular(12),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            const CircleAvatar(
              backgroundImage: NetworkImage("https://via.placeholder.com/50"),
            ),
            const SizedBox(width: 12),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(name, style: const TextStyle(fontWeight: FontWeight.bold)),
                Row(
                  children: List.generate(
                    5,
                    (index) =>
                        const Icon(Icons.star, size: 14, color: Colors.orange),
                  ),
                ),
              ],
            ),
            const Spacer(),
            Text(
              time,
              style: const TextStyle(color: AppColors.textGrey, fontSize: 12),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Text(content, style: const TextStyle(color: AppColors.textGrey)),
      ],
    ),
  );

  Widget _buildAccordion(int index, String title, String content) {
    final isOpen = _accordionState[index] ?? false;
    return GestureDetector(
      onTap: () => _toggleAccordion(index),
      child: Container(
        margin: const EdgeInsets.only(bottom: 16),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: isOpen ? AppColors.lightOrangeBg : Colors.transparent,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
                Icon(
                  isOpen
                      ? Icons.remove_circle_outline
                      : Icons.add_circle_outline,
                  color: Colors.orangeAccent,
                ),
              ],
            ),
            if (isOpen) ...[
              const SizedBox(height: 12),
              Text(
                content,
                style: const TextStyle(color: AppColors.textBlack, height: 1.4),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

// --- 11. Checkout Logic ---

class SelectRentalPeriodSheet extends StatefulWidget {
  const SelectRentalPeriodSheet({super.key});

  @override
  State<SelectRentalPeriodSheet> createState() =>
      _SelectRentalPeriodSheetState();
}

class _SelectRentalPeriodSheetState extends State<SelectRentalPeriodSheet> {
  int? _startDay;
  int? _endDay;

  int get _dayCount {
    if (_startDay == null) return 0;
    if (_endDay == null) return 1;
    return (_endDay! - _startDay!) + 1;
  }

  String get _dateRangeString {
    if (_startDay == null) return "Select dates";
    if (_endDay == null) return "Wed, $_startDay March";
    return "Wed, $_startDay March - Tue, $_endDay March";
  }

  void _onDaySelected(int day) {
    setState(() {
      if (_startDay == null || (_startDay != null && _endDay != null)) {
        _startDay = day;
        _endDay = null;
      } else if (day > _startDay!) {
        _endDay = day;
      } else {
        _startDay = day;
        _endDay = null;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: MediaQuery.of(context).size.height * 0.9,
      padding: const EdgeInsets.all(24),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const SizedBox(width: 24),
              const Text(
                "Select rental period",
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
              ),
              IconButton(
                icon: const Icon(Icons.close),
                onPressed: () => Navigator.pop(context),
              ),
            ],
          ),
          const SizedBox(height: 24),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "$_dayCount days",
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    _dateRangeString,
                    style: const TextStyle(color: AppColors.textGrey),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 24),

          Expanded(
            child: GridView.builder(
              itemCount: 31,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 7,
                mainAxisSpacing: 8,
                crossAxisSpacing: 8,
              ),
              itemBuilder: (context, index) {
                final day = index + 1;

                bool isStart = day == _startDay;
                bool isEnd = day == _endDay;
                bool isInRange =
                    _startDay != null &&
                    _endDay != null &&
                    day > _startDay! &&
                    day < _endDay!;

                Color? bgColor;
                if (isStart || isEnd)
                  bgColor = AppColors.primaryGreen;
                else if (isInRange)
                  bgColor = AppColors.primaryGreen.withOpacity(0.3);
                else
                  bgColor = Colors.transparent;

                return GestureDetector(
                  onTap: () => _onDaySelected(day),
                  child: Container(
                    decoration: BoxDecoration(
                      color: bgColor,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Center(
                      child: Text(
                        "$day",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: (isStart || isEnd)
                              ? Colors.black
                              : Colors.black87,
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
          const Divider(),
          const SizedBox(height: 12),
          Row(
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "\$22",
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                  ),
                  Text(
                    "\$${_dayCount * 22} total",
                    style: const TextStyle(
                      color: AppColors.textGrey,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
              const SizedBox(width: 16),
              Expanded(
                child: PrimaryButton(
                  text: "Continue",
                  onPressed: () {
                    if (_startDay != null) {
                      Navigator.pop(context);
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) =>
                              const BookingConfirmationScreen(),
                        ),
                      );
                    }
                  },
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class BookingConfirmationScreen extends StatefulWidget {
  const BookingConfirmationScreen({super.key});

  @override
  State<BookingConfirmationScreen> createState() =>
      _BookingConfirmationScreenState();
}

class _BookingConfirmationScreenState extends State<BookingConfirmationScreen> {
  int _shippingOption = 0;
  String? _deliveryAddress;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Booking confirmation",
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      bottomNavigationBar: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.white,
          border: Border(top: BorderSide(color: Colors.grey[200]!)),
        ),
        child: SafeArea(
          child: PrimaryButton(
            text: "Confirm and pay",
            onPressed: () {
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(
                  builder: (context) =>
                      const HomeScreen(showSuccessAlert: true),
                ),
                (route) => false,
              );
            },
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Your rental",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Container(
                  width: 80,
                  height: 80,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    image: const DecorationImage(
                      image: NetworkImage("https://via.placeholder.com/150"),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        "Mountain Bike",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                      const SizedBox(height: 4),
                      const Text(
                        "Wed, 15 March - Tue, 21 March",
                        style: TextStyle(
                          color: AppColors.textGrey,
                          fontSize: 13,
                        ),
                      ),
                    ],
                  ),
                ),
                OutlinedButton(
                  onPressed: () {},
                  child: const Text(
                    "Edit",
                    style: TextStyle(color: Colors.black),
                  ),
                ),
              ],
            ),
            const Divider(height: 48),

            const Text(
              "Shipping options",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            RadioListTile(
              title: const Text("I will pick up the item"),
              value: 0,
              groupValue: _shippingOption,
              activeColor: Colors.black,
              contentPadding: EdgeInsets.zero,
              onChanged: (val) => setState(() => _shippingOption = val!),
            ),
            if (_shippingOption == 0)
              Container(
                height: 120,
                decoration: BoxDecoration(
                  color: Colors.grey[200],
                  borderRadius: BorderRadius.circular(12),
                  image: const DecorationImage(
                    image: NetworkImage("https://via.placeholder.com/600x200"),
                    fit: BoxFit.cover,
                  ),
                ),
                child: const Center(
                  child: Icon(
                    Icons.location_on,
                    color: AppColors.primaryGreen,
                    size: 40,
                  ),
                ),
              ),

            RadioListTile(
              title: const Text("I want the item shipped"),
              value: 1,
              groupValue: _shippingOption,
              activeColor: Colors.black,
              contentPadding: EdgeInsets.zero,
              onChanged: (val) => setState(() => _shippingOption = val!),
            ),
            if (_shippingOption == 1)
              _deliveryAddress == null
                  ? PrimaryButton(
                      text: "Add delivery address",
                      onPressed: () => _showAddressSheet(),
                    )
                  : Container(
                      padding: const EdgeInsets.all(16),
                      width: double.infinity,
                      decoration: BoxDecoration(
                        border: Border.all(color: AppColors.borderGrey),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        _deliveryAddress!,
                        style: const TextStyle(fontWeight: FontWeight.w500),
                      ),
                    ),

            const Divider(height: 48),

            const Text(
              "Your total",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            _buildPriceRow("Discount", "-\$29"),
            _buildPriceRow("Subtotal", "\$148"),
            _buildPriceRow("Service fee", "\$5"),
            const Divider(),
            _buildPriceRow("Total", "\$124", isTotal: true),
            const Divider(height: 48),

            const Text(
              "Pay with",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: const Icon(Icons.credit_card, color: Colors.black),
              title: const Text("**** 4812"),
              trailing: const Icon(Icons.chevron_right),
              onTap: () => _showPaymentSheet(),
            ),
            const Divider(height: 48),

            const Text(
              "Required before booking",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            _buildRequirementTile(Icons.phone_android, "Add a phone number"),
            _buildRequirementTile(Icons.perm_identity, "Validate your ID"),

            const SizedBox(height: 24),
            const Text(
              "Rules",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            const Text(
              "Excepteur sint occaecat cupidatat non proident, sunt in culpa qui officia deserunt mollit anim id est laborum.",
              style: TextStyle(color: AppColors.textGrey, height: 1.5),
            ),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  void _showAddressSheet() async {
    final result = await showModalBottomSheet<String>(
      context: context,
      isScrollControlled: true,
      builder: (context) => const AddDeliveryAddressSheet(),
    );
    if (result != null) setState(() => _deliveryAddress = result);
  }

  void _showPaymentSheet() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (context) => const PaymentMethodSheet(),
    );
  }

  Widget _buildPriceRow(String label, String value, {bool isTotal = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: isTotal ? 18 : 14,
              fontWeight: isTotal ? FontWeight.bold : FontWeight.normal,
              color: isTotal ? Colors.black : AppColors.textGrey,
            ),
          ),
          Text(
            value,
            style: TextStyle(
              fontSize: isTotal ? 18 : 14,
              fontWeight: isTotal ? FontWeight.bold : FontWeight.normal,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRequirementTile(IconData icon, String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: Colors.orange[50],
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(icon, color: Colors.orange),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                const Text(
                  "Required for insurance",
                  style: TextStyle(fontSize: 12, color: AppColors.textGrey),
                ),
              ],
            ),
          ),
          OutlinedButton(
            onPressed: () {},
            style: OutlinedButton.styleFrom(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            child: const Text("Add", style: TextStyle(color: Colors.black)),
          ),
        ],
      ),
    );
  }
}

class AddDeliveryAddressSheet extends StatelessWidget {
  const AddDeliveryAddressSheet({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      height: MediaQuery.of(context).size.height * 0.85,
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                "Add delivery address",
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
              ),
              IconButton(
                icon: const Icon(Icons.close),
                onPressed: () => Navigator.pop(context),
              ),
            ],
          ),
          const SizedBox(height: 24),
          const Text(
            "State / Province",
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          const TextField(decoration: InputDecoration(hintText: "Enter state")),
          const SizedBox(height: 16),
          const Text(
            "Address details",
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          const TextField(
            decoration: InputDecoration(hintText: "Enter address"),
          ),
          const Spacer(),
          PrimaryButton(
            text: "Confirm delivery address",
            onPressed: () => Navigator.pop(context, "123 Main St, NY"),
          ),
        ],
      ),
    );
  }
}

class PaymentMethodSheet extends StatelessWidget {
  const PaymentMethodSheet({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      height: MediaQuery.of(context).size.height * 0.5,
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                "Change payment method",
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
              ),
              IconButton(
                icon: const Icon(Icons.close),
                onPressed: () => Navigator.pop(context),
              ),
            ],
          ),
          const SizedBox(height: 24),
          ListTile(
            leading: const Icon(Icons.apple),
            title: const Text("Apple Pay"),
            trailing: const Icon(Icons.radio_button_unchecked),
          ),
          ListTile(
            leading: const Icon(Icons.credit_card),
            title: const Text("**** 4812"),
            trailing: const Icon(
              Icons.radio_button_checked,
              color: AppColors.successGreen,
            ),
          ),
          const SizedBox(height: 16),
          OutlinedButton.icon(
            onPressed: () {},
            icon: const Icon(Icons.add, color: Colors.black),
            label: const Text(
              "Add debit/credit card",
              style: TextStyle(
                color: Colors.black,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ==========================================
// SUB-SCREEN: MESSAGE OWNER
// ==========================================

class MessageOwnerScreen extends StatefulWidget {
  const MessageOwnerScreen({super.key});

  @override
  State<MessageOwnerScreen> createState() => _MessageOwnerScreenState();
}

class _MessageOwnerScreenState extends State<MessageOwnerScreen> {
  bool _messageSent = false;
  final TextEditingController _controller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          _messageSent ? "Message John" : "Message John",
          style: const TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: _messageSent ? _buildSuccessView() : _buildFormView(),
      ),
    );
  }

  Widget _buildFormView() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              "from \$22 day",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
            ),
            Row(
              children: const [
                Icon(Icons.calendar_today, size: 16),
                SizedBox(width: 8),
                Text(
                  "Select period",
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
              ],
            ),
          ],
        ),
        const SizedBox(height: 16),
        Row(
          children: [
            Container(
              width: 60,
              height: 60,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8),
                color: Colors.grey[300],
                image: const DecorationImage(
                  image: NetworkImage("https://via.placeholder.com/60"),
                  fit: BoxFit.cover,
                ),
              ),
            ),
            const SizedBox(width: 12),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  "Mountain Bike",
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                const Text(
                  "200 W 47th St, NY",
                  style: TextStyle(color: Colors.grey, fontSize: 12),
                ),
                Row(
                  children: const [
                    Icon(Icons.star, size: 12),
                    Text(" 4.9 (482 reviews)", style: TextStyle(fontSize: 12)),
                  ],
                ),
              ],
            ),
          ],
        ),
        const Divider(height: 32),
        const Text(
          "Message the owner",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 12),
        TextField(
          controller: _controller,
          maxLines: 6,
          decoration: InputDecoration(
            hintText: "Type something",
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: AppColors.borderGrey),
            ),
          ),
        ),
        const Spacer(),
        PrimaryButton(
          text: "Send message",
          onPressed: () => setState(() => _messageSent = true),
        ),
      ],
    );
  }

  Widget _buildSuccessView() {
    return Column(
      children: [
        const Spacer(),
        const Text(
          "Message sent!",
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 16),
        const CircleAvatar(
          radius: 30,
          backgroundImage: NetworkImage("https://via.placeholder.com/150"),
        ),
        const SizedBox(height: 16),
        const Text(
          "Excepteur sint occaecat cupidatat non proident, sunt in culpa qui officia.",
          textAlign: TextAlign.center,
          style: TextStyle(color: Colors.grey),
        ),
        const Spacer(),
        PrimaryButton(
          text: "Reserve",
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const BookingConfirmationScreen(),
              ),
            );
          },
        ),
        const SizedBox(height: 16),
        OutlinedButton(
          onPressed: () => Navigator.pop(context),
          style: OutlinedButton.styleFrom(
            minimumSize: const Size(double.infinity, 56),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
          child: const Text(
            "Back to product details",
            style: TextStyle(color: Colors.black),
          ),
        ),
        const SizedBox(height: 32),
      ],
    );
  }
}

// ==========================================
// SUB-SCREEN: OWNER PROFILE
// ==========================================

class OwnerProfileScreen extends StatelessWidget {
  const OwnerProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.white,
          elevation: 0,
          leading: IconButton(
            icon: const Icon(Icons.arrow_back_ios, color: Colors.black),
            onPressed: () => Navigator.pop(context),
          ),
          title: const Text(
            "View profile",
            style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
          ),
          centerTitle: true,
          actions: [
            IconButton(
              icon: const Icon(Icons.share_outlined, color: Colors.black),
              onPressed: () {},
            ),
            IconButton(
              icon: const Icon(Icons.star_border, color: Colors.black),
              onPressed: () {},
            ),
            IconButton(
              icon: const Icon(Icons.flag_outlined, color: Colors.black),
              onPressed: () {},
            ),
          ],
        ),
        body: Column(
          children: [
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
              padding: const EdgeInsets.all(4),
              decoration: BoxDecoration(
                color: Colors.grey[100],
                borderRadius: BorderRadius.circular(12),
              ),
              child: TabBar(
                indicator: BoxDecoration(
                  color: AppColors.primaryGreen,
                  borderRadius: BorderRadius.circular(8),
                ),
                labelColor: Colors.black,
                unselectedLabelColor: Colors.grey,
                tabs: const [
                  Tab(text: "Profile"),
                  Tab(text: "Items"),
                  Tab(text: "Reviews"),
                ],
              ),
            ),
            Expanded(
              child: TabBarView(
                children: [
                  _buildProfileTab(),
                  _buildItemsTab(),
                  _buildReviewsTab(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProfileTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const CircleAvatar(
                radius: 40,
                backgroundImage: NetworkImage(
                  "https://via.placeholder.com/150",
                ),
              ),
              const SizedBox(width: 16),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.purple[50],
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: Row(
                      children: const [
                        Icon(Icons.verified, size: 14, color: Colors.purple),
                        SizedBox(width: 4),
                        Text(
                          "Verified user",
                          style: TextStyle(fontSize: 10, color: Colors.purple),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    "John Doe",
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  const Text(
                    "4.9 (482 reviews)",
                    style: TextStyle(
                      color: Colors.orange,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 24),
          const Text("Bio", style: TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          const Text(
            "Excepteur sint occaecat cupidatat non proident, sunt in culpa qui officia deserunt mollit anim id est laborum.",
            style: TextStyle(color: Colors.grey),
          ),
          const SizedBox(height: 24),
          _buildDetailRow(Icons.location_on_outlined, "New York"),
          _buildDetailRow(Icons.map_outlined, "200 W 47th St"),
          _buildDetailRow(Icons.schedule, "Available from Mon to Fri"),
        ],
      ),
    );
  }

  Widget _buildDetailRow(IconData icon, String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          Icon(icon, color: Colors.grey),
          const SizedBox(width: 12),
          Text(text),
        ],
      ),
    );
  }

  Widget _buildItemsTab() {
    return ListView(
      padding: const EdgeInsets.all(24),
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: const [
            Text(
              "All items (24)",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
            ),
            Icon(Icons.keyboard_arrow_down),
          ],
        ),
        const SizedBox(height: 16),
        const ProductCard(
          title: "Bicycle - Fixie",
          price: "12",
          rating: "4.9",
          address: "NY",
          distance: "1.4m",
          imageUrl: "",
        ),
        const ProductCard(
          title: "Mountain Bike",
          price: "22",
          rating: "4.6",
          address: "NY",
          distance: "1.4m",
          imageUrl: "",
        ),
      ],
    );
  }

  Widget _buildReviewsTab() {
    return ListView(
      padding: const EdgeInsets.all(24),
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: const [
            Text(
              "All reviews",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
            ),
            Icon(Icons.keyboard_arrow_down),
          ],
        ),
        const SizedBox(height: 8),
        const Text(
          "4.9 (482 reviews)",
          style: TextStyle(color: Colors.orange, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 16),
        _buildReviewItem("Jess", "2 hours ago"),
        _buildReviewItem("John", "1 day ago"),
        _buildReviewItem("Patricia", "3 days ago"),
      ],
    );
  }

  Widget _buildReviewItem(String name, String time) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const CircleAvatar(
                backgroundImage: NetworkImage("https://via.placeholder.com/50"),
              ),
              const SizedBox(width: 12),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    name,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  Row(
                    children: List.generate(
                      5,
                      (index) => const Icon(
                        Icons.star,
                        size: 12,
                        color: Colors.orange,
                      ),
                    ),
                  ),
                ],
              ),
              const Spacer(),
              Text(
                time,
                style: const TextStyle(color: Colors.grey, fontSize: 12),
              ),
            ],
          ),
          const SizedBox(height: 8),
          const Text(
            "Excepteur sint occaecat cupidatat non proident, sunt in culpa qui officia deserunt.",
            style: TextStyle(color: Colors.grey),
          ),
        ],
      ),
    );
  }
}

// ==========================================
// MODAL: REPORT LISTING
// ==========================================

class ReportListingSheet extends StatefulWidget {
  const ReportListingSheet({super.key});

  @override
  State<ReportListingSheet> createState() => _ReportListingSheetState();
}

class _ReportListingSheetState extends State<ReportListingSheet> {
  int _selectedIndex = -1;
  final List<String> _options = [
    "This person is asking for payment outside the app",
    "This person is asking me for personal information",
    "This listing is inappropriate",
    "This listing is a scam",
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      height: MediaQuery.of(context).size.height * 0.6,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const SizedBox(width: 24),
              const Text(
                "Report listing",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              IconButton(
                icon: const Icon(Icons.close),
                onPressed: () => Navigator.pop(context),
              ),
            ],
          ),
          const SizedBox(height: 24),
          Expanded(
            child: ListView.separated(
              itemCount: _options.length,
              separatorBuilder: (_, __) => const SizedBox(height: 16),
              itemBuilder: (context, index) {
                final isSelected = _selectedIndex == index;
                return GestureDetector(
                  onTap: () => setState(() => _selectedIndex = index),
                  child: Row(
                    children: [
                      Expanded(child: Text(_options[index])),
                      Container(
                        width: 24,
                        height: 24,
                        decoration: BoxDecoration(
                          color: isSelected
                              ? AppColors.primaryGreen
                              : Colors.white,
                          borderRadius: BorderRadius.circular(6),
                          border: Border.all(color: Colors.grey[300]!),
                        ),
                        child: isSelected
                            ? const Icon(
                                Icons.check,
                                size: 16,
                                color: Colors.black,
                              )
                            : null,
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
          PrimaryButton(
            text: "Report listing",
            onPressed: () => Navigator.pop(context),
          ),
        ],
      ),
    );
  }
}

// ==========================================
// SCREEN: ALL REVIEWS
// ==========================================
class AllReviewsScreen extends StatelessWidget {
  const AllReviewsScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Reviews"),
        foregroundColor: Colors.black,
        backgroundColor: Colors.white,
        elevation: 0,
      ),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: const [
          Text(
            "All reviews",
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 20),
          Text("Reviews list placeholder..."),
        ],
      ),
    );
  }
}

// ==========================================
// SCREEN: MAP VIEW
// ==========================================
class LocationScreen extends StatelessWidget {
  const LocationScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Location"),
        foregroundColor: Colors.black,
        backgroundColor: Colors.white,
        elevation: 0,
      ),
      body: Container(
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: NetworkImage("https://via.placeholder.com/600x800"),
            fit: BoxFit.cover,
          ),
        ),
        child: const Center(
          child: Icon(
            Icons.location_on,
            size: 50,
            color: AppColors.primaryGreen,
          ),
        ),
      ),
    );
  }
}

// ==========================================
// NEW SCREEN: ACCOUNT VERIFICATION
// ==========================================

class AccountVerificationScreen extends StatelessWidget {
  const AccountVerificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Account verification",
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          children: [
            const SizedBox(height: 16),
            const Icon(
              Icons.checklist_rtl,
              size: 80,
              color: AppColors.darkButton,
            ),
            const SizedBox(height: 16),
            const Text(
              "Required before booking",
              style: TextStyle(
                color: AppColors.orangeAccent,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              "Finish account setup",
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 32),

            _VerificationStepRow(
              icon: Icons.person_outline,
              title: "Create your profile",
              subtitle: "Excepteur sint occaecat cupidatat non proident.",
              buttonText: "Create",
              onPressed: () {},
            ),
            const Divider(height: 32),
            _VerificationStepRow(
              icon: Icons.phone_android,
              title: "Add a phone number",
              subtitle: "Excepteur sint occaecat cupidatat non proident.",
              buttonText: "Add",
              onPressed: () {},
            ),
            const Divider(height: 32),
            _VerificationStepRow(
              icon: Icons.badge_outlined,
              title: "Validate your ID",
              subtitle: "Excepteur sint occaecat cupidatat non proident.",
              buttonText: "Add",
              onPressed: () {},
            ),
          ],
        ),
      ),
    );
  }
}

class _VerificationStepRow extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final String buttonText;
  final VoidCallback onPressed;

  const _VerificationStepRow({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.buttonText,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: AppColors.primaryGreen.withOpacity(0.3),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(icon, color: Colors.green[800]),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                subtitle,
                style: const TextStyle(color: AppColors.textGrey, fontSize: 12),
              ),
            ],
          ),
        ),
        const SizedBox(width: 8),
        SizedBox(
          height: 36,
          child: ElevatedButton(
            onPressed: onPressed,
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primaryGreen,
              foregroundColor: Colors.black,
              elevation: 0,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
            ),
            child: Text(
              buttonText,
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12),
            ),
          ),
        ),
      ],
    );
  }
}

// ==========================================
// 12. NEW: MORE SCREEN & SUB-SCREENS
// ==========================================

class MoreScreen extends StatelessWidget {
  const MoreScreen({super.key});

  void _onBottomNavTapped(BuildContext context, int index) {
    if (index == 0) {
      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(builder: (context) => const HomeScreen()),
        (route) => false,
      );
    } else if (index == 1) {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => const RentalsScreen()),
      );
    } else if (index == 2) {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => const FavoritesScreen()),
      );
    } else if (index == 3) {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => const InboxScreen()),
      );
    }   
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 4,
        onTap: (index) => _onBottomNavTapped(context, index),
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Colors.black,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.search), label: "Explore"),
          BottomNavigationBarItem(
            icon: Icon(Icons.location_on_outlined),
            label: "Rentals",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.favorite_border),
            label: "Favorites",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.chat_bubble_outline),
            label: "Inbox",
          ),
          BottomNavigationBarItem(icon: Icon(Icons.grid_view), label: "More"),
        ],
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(24),
          children: [
            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: const CircleAvatar(
                radius: 28,
                backgroundImage: NetworkImage(
                  "https://via.placeholder.com/150",
                ),
              ),
              title: const Text(
                "John Doe",
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
              ),
              subtitle: const Text(
                "Show profile",
                style: TextStyle(color: AppColors.textGrey),
              ),
              trailing: const Icon(Icons.chevron_right),
              onTap: () {},
            ),
            const SizedBox(height: 24),

            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppColors.lightPurpleBg,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: Colors.deepPurple.withOpacity(0.1)),
              ),
              child: Row(
                children: [
                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Rent your stuff out",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),
                        SizedBox(height: 4),
                        Text(
                          "Excepteur sint occaecat cupidatat non proident.",
                          style: TextStyle(color: Colors.black87, fontSize: 13),
                        ),
                      ],
                    ),
                  ),
                  const Icon(
                    Icons.inventory_2,
                    size: 40,
                    color: Colors.orangeAccent,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 32),

            const Text(
              "Account",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            _SettingsItem(
              icon: Icons.person_outline,
              title: "Personal information",
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const PersonalInfoScreen()),
              ),
            ),
            _SettingsItem(
              icon: Icons.verified_user_outlined,
              title: "Account verification",
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const AccountVerificationScreen(),
                ),
              ),
            ),
            _SettingsItem(
              icon: Icons.credit_card,
              title: "Payment method",
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const PaymentMethodsScreen()),
              ),
            ),
            _SettingsItem(
              icon: Icons.vpn_key_outlined,
              title: "Password",
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const PasswordScreen()),
              ),
            ),
            _SettingsItem(
              icon: Icons.notifications_none,
              title: "Notifications",
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const NotificationsScreen()),
              ),
            ),
            const Divider(height: 32),

            const Text(
              "Renting",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            _SettingsItem(
              icon: Icons.inventory_2_outlined,
              title: "Rent your items",
              onTap: () {},
            ),
            _SettingsItem(
              icon: Icons.settings_outlined,
              title: "Settings",
              onTap: () {},
            ),
            _SettingsItem(
              icon: Icons.star_border,
              title: "Received reviews",
              onTap: () {},
            ),
            _SettingsItem(
              icon: Icons.account_balance_wallet_outlined,
              title: "Payout method",
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const PayoutMethodScreen()),
              ),
            ),
            const Divider(height: 32),

            _SettingsItem(
              icon: Icons.help_outline,
              title: "How it works",
              onTap: () {},
            ),
            _SettingsItem(
              icon: Icons.support_agent,
              title: "Help and support",
              onTap: () {},
            ),
            _SettingsItem(
              icon: Icons.question_answer_outlined,
              title: "FAQ",
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const FAQScreen()),
              ),
            ),
            _SettingsItem(
              icon: Icons.description_outlined,
              title: "Terms of Service",
              onTap: () {},
            ),
            _SettingsItem(
              icon: Icons.privacy_tip_outlined,
              title: "Privacy policy",
              onTap: () {},
            ),

            const SizedBox(height: 32),
            Center(
              child: OutlinedButton.icon(
                onPressed: () {
                  Navigator.pushAndRemoveUntil(
                    context,
                    MaterialPageRoute(builder: (_) => const OnboardingScreen()),
                    (route) => false,
                  );
                },
                icon: const Icon(Icons.logout, color: Colors.black),
                label: const Text(
                  "Logout",
                  style: TextStyle(
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                style: OutlinedButton.styleFrom(
                  minimumSize: const Size(140, 48),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }
}

class _SettingsItem extends StatelessWidget {
  final IconData icon;
  final String title;
  final VoidCallback onTap;
  const _SettingsItem({
    required this.icon,
    required this.title,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(icon, color: Colors.grey),
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.w500)),
      trailing: const Icon(Icons.chevron_right, color: Colors.grey),
      contentPadding: EdgeInsets.zero,
      onTap: onTap,
    );
  }
}

class PersonalInfoScreen extends StatelessWidget {
  const PersonalInfoScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Personal information",
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.white,
        elevation: 0,
        leading: const BackButton(color: Colors.black),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            const TextField(
              decoration: InputDecoration(
                labelText: "First name",
                hintText: "John",
              ),
            ),
            const SizedBox(height: 16),
            const TextField(
              decoration: InputDecoration(
                labelText: "Last name",
                hintText: "Doe",
              ),
            ),
            const SizedBox(height: 16),
            const TextField(
              decoration: InputDecoration(
                labelText: "Birthday",
                hintText: "01 / 09 / 1991",
                prefixIcon: Icon(Icons.cake_outlined),
              ),
            ),
            const SizedBox(height: 16),
            const TextField(
              decoration: InputDecoration(
                labelText: "Email address",
                hintText: "myemail@address.com",
                prefixIcon: Icon(Icons.email_outlined),
              ),
            ),
            const SizedBox(height: 16),
            const TextField(
              decoration: InputDecoration(
                labelText: "Phone number",
                hintText: "Enter your phone number",
                prefixIcon: Icon(Icons.phone_android),
              ),
            ),
            const SizedBox(height: 32),
            PrimaryButton(
              text: "Save changes",
              onPressed: () => Navigator.pop(context),
            ),
          ],
        ),
      ),
    );
  }
}

class PaymentMethodsScreen extends StatelessWidget {
  const PaymentMethodsScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Payment method",
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.white,
        elevation: 0,
        leading: const BackButton(color: Colors.black),
      ),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            const Text(
              "Manage your payment methods.",
              style: TextStyle(color: Colors.grey),
            ),
            const SizedBox(height: 24),
            ListTile(
              leading: const Icon(Icons.apple),
              title: const Text("Apple Pay"),
              trailing: const Icon(Icons.radio_button_unchecked),
            ),
            ListTile(
              leading: const Icon(Icons.credit_card),
              title: const Text("**** 4812"),
              trailing: const Icon(
                Icons.radio_button_checked,
                color: AppColors.successGreen,
              ),
            ),
            const SizedBox(height: 24),
            OutlinedButton.icon(
              onPressed: () {},
              icon: const Icon(Icons.add, color: Colors.black),
              label: const Text(
                "Add debit/credit card",
                style: TextStyle(
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class PasswordScreen extends StatelessWidget {
  const PasswordScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Password",
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.white,
        elevation: 0,
        leading: const BackButton(color: Colors.black),
      ),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            const TextField(
              obscureText: true,
              decoration: InputDecoration(
                labelText: "Current password",
                suffixIcon: Icon(Icons.visibility_outlined),
              ),
            ),
            const SizedBox(height: 16),
            const TextField(
              obscureText: true,
              decoration: InputDecoration(
                labelText: "New password",
                suffixIcon: Icon(Icons.visibility_outlined),
              ),
            ),
            const SizedBox(height: 16),
            const TextField(
              obscureText: true,
              decoration: InputDecoration(
                labelText: "Password",
                suffixIcon: Icon(Icons.visibility_outlined),
              ),
            ),
            const SizedBox(height: 32),
            PrimaryButton(
              text: "Save changes",
              onPressed: () => Navigator.pop(context),
            ),
          ],
        ),
      ),
    );
  }
}

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Notifications",
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.white,
        elevation: 0,
        leading: const BackButton(color: Colors.black),
      ),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          const Text(
            "Communication preferences",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          const Text(
            "Manage how we contact you.",
            style: TextStyle(color: Colors.grey),
          ),
          const SizedBox(height: 24),
          SwitchListTile(
            title: const Text("Rental alerts"),
            value: true,
            onChanged: (val) {},
            activeColor: AppColors.primaryGreen,
          ),
          SwitchListTile(
            title: const Text("Newsletters"),
            value: true,
            onChanged: (val) {},
            activeColor: AppColors.primaryGreen,
          ),
        ],
      ),
    );
  }
}

class PayoutMethodScreen extends StatelessWidget {
  const PayoutMethodScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Payout method",
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.white,
        elevation: 0,
        leading: const BackButton(color: Colors.black),
        actions: [
          TextButton(
            onPressed: () {},
            child: const Text(
              "Cash out",
              style: TextStyle(
                color: Colors.black,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(20),
              width: double.infinity,
              decoration: BoxDecoration(
                color: AppColors.primaryGreen,
                borderRadius: BorderRadius.circular(16),
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "My balance",
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 8),
                  Text(
                    "\$0",
                    style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 32),
            const Text(
              "Payout method",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
            ),
            const ListTile(
              title: Text("PayPal"),
              trailing: Icon(Icons.chevron_right),
            ),
            const Divider(),
            const Text(
              "Transactions",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
            ),
            const ListTile(
              title: Text("View payment history"),
              trailing: Icon(Icons.chevron_right),
            ),
          ],
        ),
      ),
    );
  }
}

class FAQScreen extends StatelessWidget {
  const FAQScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text(
          "FAQ",
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.white,
        elevation: 0,
        leading: const BackButton(color: Colors.black),
      ),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: const [
          _FAQItem(
            question: "Lorem ipsum dolor",
            answer:
                "Excepteur sint occaecat cupidatat non proident, sunt in culpa qui officia deserunt mollit anim id est laborum.",
            isInitiallyExpanded: true, // First one open like the design
          ),
          SizedBox(height: 16),
          _FAQItem(
            question: "Lorem ipsum dolor",
            answer: "Short answer here for demonstration.",
          ),
          SizedBox(height: 16),
          _FAQItem(
            question: "Lorem ipsum dolor",
            answer: "Another detailed answer about the rental policy goes here.",
          ),
          SizedBox(height: 16),
          _FAQItem(
            question: "Lorem ipsum dolor",
            answer: "Payment methods are secure and easy to use.",
          ),
          SizedBox(height: 16),
          _FAQItem(
            question: "Lorem ipsum dolor",
            answer: "You can contact support 24/7.",
          ),
          SizedBox(height: 16),
          _FAQItem(
            question: "Lorem ipsum dolor",
            answer: "Cancellation policy details.",
          ),
        ],
      ),
    );
  }
}

class _FAQItem extends StatefulWidget {
  final String question;
  final String answer;
  final bool isInitiallyExpanded;

  const _FAQItem({
    required this.question,
    required this.answer,
    this.isInitiallyExpanded = false,
  });

  @override
  State<_FAQItem> createState() => _FAQItemState();
}

class _FAQItemState extends State<_FAQItem> {
  late bool _isExpanded;

  @override
  void initState() {
    super.initState();
    _isExpanded = widget.isInitiallyExpanded;
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        setState(() {
          _isExpanded = !_isExpanded;
        });
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: _isExpanded ? AppColors.lightOrangeBg : Colors.transparent,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    widget.question,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                ),
                Icon(
                  _isExpanded
                      ? Icons.remove_circle_outline
                      : Icons.add_circle_outline,
                  color: AppColors.orangeAccent,
                  size: 24,
                ),
              ],
            ),
            if (_isExpanded) ...[
              const SizedBox(height: 12),
              Text(
                widget.answer,
                style: const TextStyle(
                  fontSize: 14,
                  color: AppColors.textBlack,
                  height: 1.5,
                ),
              ),
            ]
          ],
        ),
      ),
    );
  }
}

// ==========================================
// FAVORITES SCREEN (Placeholder)
// ==========================================

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text(
          "Favorites",
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.white,
        elevation: 0,
        automaticallyImplyLeading: false, // Prevents back button on main tab
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 2, // Index for Favorites
        onTap: (index) =>
            handleBottomNavTap(context, index, 2), // Uses global nav handler
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Colors.black,
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.search), label: "Explore"),
          BottomNavigationBarItem(
            icon: Icon(Icons.location_on_outlined),
            label: "Rentals",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.favorite_border),
            label: "Favorites",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.chat_bubble_outline),
            label: "Inbox",
          ),
          BottomNavigationBarItem(icon: Icon(Icons.grid_view), label: "More"),
        ],
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: const [
            Icon(Icons.favorite_border, size: 64, color: Colors.grey),
            SizedBox(height: 16),
            Text(
              "No favorites yet",
              style: TextStyle(
                fontSize: 18,
                color: Colors.grey,
                fontWeight: FontWeight.w500,
              ),
            ),
            SizedBox(height: 8),
            Text(
              "Items you save will appear here",
              style: TextStyle(fontSize: 14, color: Colors.grey),
            ),
          ],
        ),
      ),
    );
  }
}

// ==========================================
// 13. NEW: INBOX & CHAT SCREEN
// ==========================================

class InboxScreen extends StatelessWidget {
  const InboxScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text(
          "Inbox",
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
            fontSize: 28,
          ),
        ),
        backgroundColor: Colors.white,
        elevation: 0,
        automaticallyImplyLeading: false,
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 3, // Inbox tab index
        onTap: (index) => handleBottomNavTap(context, index, 3),
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Colors.black,
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.search), label: "Explore"),
          BottomNavigationBarItem(
            icon: Icon(Icons.location_on_outlined),
            label: "Rentals",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.favorite_border),
            label: "Favorites",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.chat_bubble_outline),
            label: "Inbox",
          ),
          BottomNavigationBarItem(icon: Icon(Icons.grid_view), label: "More"),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
        children: [
          _InboxItem(
            name: "John Doe",
            message: "Excepteur sint occaecat cupidatat non proident...",
            time: "2 hours ago",
            dateRange: "Wed, 15 March - Tue, 21 March",
            avatarUrl:
                "https://i.pravatar.cc/150?img=11", // Specific face image
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const ChatScreen()),
            ),
          ),
          _InboxItem(
            name: "Jess",
            message: "Awesome! Thanks for the quick response.",
            time: "1 day ago",
            dateRange: "Wed, 15 March - Tue, 21 March",
            avatarUrl: "https://i.pravatar.cc/150?img=5", // Specific face image
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const ChatScreen()),
            ),
          ),
          _InboxItem(
            name: "Alex",
            message: "Is the bike still available for Tuesday pickup?",
            time: "3 days ago",
            dateRange: "Fri, 18 March - Sun, 20 March",
            avatarUrl: "https://i.pravatar.cc/150?img=3", // Specific face image
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const ChatScreen()),
            ),
          ),
          _InboxItem(
            name: "Sarah",
            message: "Can I extend the rental by one day?",
            time: "4 days ago",
            dateRange: "Mon, 10 March - Wed, 12 March",
            avatarUrl: "https://i.pravatar.cc/150?img=9",
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const ChatScreen()),
            ),
          ),
        ],
      ),
    );
  }
}

class _InboxItem extends StatelessWidget {
  final String name;
  final String message;
  final String time;
  final String dateRange;
  final String avatarUrl;
  final VoidCallback onTap;

  const _InboxItem({
    required this.name,
    required this.message,
    required this.time,
    required this.dateRange,
    required this.avatarUrl,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(12),
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 12),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CircleAvatar(
                  radius: 28,
                  backgroundImage: NetworkImage(avatarUrl),
                  backgroundColor: Colors.grey[200],
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Row 1: Name and Time
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            name,
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),
                          Text(
                            time,
                            style: const TextStyle(
                              color: AppColors.textGrey,
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 6),
                      // Row 2: Message Preview
                      Text(
                        message,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: Colors.black87,
                          height: 1.3,
                          fontSize: 14,
                        ),
                      ),
                      const SizedBox(height: 6),
                      // Row 3: Rental Context (Dates)
                      Text(
                        dateRange,
                        style: const TextStyle(
                          color: AppColors.textGrey,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
        // Thin separator line
        const Divider(height: 1, color: Color(0xFFEEEEEE)),
      ],
    );
  }
}

class ChatScreen extends StatelessWidget {
  const ChatScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          "John Doe",
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.flag_outlined, color: Colors.black),
            onPressed: () {},
          ),
        ],
      ),
      body: Column(
        children: [
          // Rental Context Header
          Container(
            margin: const EdgeInsets.all(24),
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              border: Border.all(color: AppColors.borderGrey),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              children: [
                Container(
                  width: 60,
                  height: 60,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    image: const DecorationImage(
                      image: NetworkImage("https://via.placeholder.com/150"),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        "Mountain Bike",
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      Row(
                        children: const [
                          Icon(Icons.star, size: 14),
                          Text(
                            " 4.9 (482 reviews)",
                            style: TextStyle(fontSize: 12),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                OutlinedButton(
                  onPressed: () {
                    // Go to booking details. Assuming active for demo.
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) =>
                            const RentalBookingDetailsScreen(isActive: true),
                      ),
                    );
                  },
                  style: OutlinedButton.styleFrom(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),
                  child: const Text(
                    "See booking",
                    style: TextStyle(
                      color: Colors.black,
                      fontWeight: FontWeight.bold,
                      fontSize: 12,
                    ),
                  ),
                ),
              ],
            ),
          ),

          // Chat Area
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              children: const [
                _ChatBubble(
                  message: "Excepteur sint occaecat cupidatat non proident.",
                  isMe: false,
                  avatarUrl: "https://via.placeholder.com/150",
                ),
                Center(
                  child: Padding(
                    padding: EdgeInsets.symmetric(vertical: 16),
                    child: Text(
                      "Thursday 10:16am",
                      style: TextStyle(color: Colors.grey, fontSize: 12),
                    ),
                  ),
                ),
                _ChatBubble(message: "Awesome! Thanks.", isMe: true),
                _ChatBubble(
                  message: "Excepteur sint occaecat cupidatat non proident.",
                  isMe: false,
                  avatarUrl: "https://via.placeholder.com/150",
                ),
                Center(
                  child: Padding(
                    padding: EdgeInsets.symmetric(vertical: 16),
                    child: Text(
                      "Friday 2:20pm",
                      style: TextStyle(color: Colors.grey, fontSize: 12),
                    ),
                  ),
                ),
                _ChatBubble(
                  message: "Excepteur sint occaecat cupidatat non proident.",
                  isMe: false,
                  avatarUrl: "https://via.placeholder.com/150",
                ),
                _ChatBubble(
                  message: "Sure thing, I'll have a look today.",
                  isMe: true,
                ),
              ],
            ),
          ),

          // Input Area
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              border: Border(top: BorderSide(color: Colors.grey[200]!)),
            ),
            child: SafeArea(
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      decoration: InputDecoration(
                        hintText: "Message",
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(24),
                          borderSide: const BorderSide(
                            color: AppColors.borderGrey,
                          ),
                        ),
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 20,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  const Icon(Icons.send_outlined),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ChatBubble extends StatelessWidget {
  final String message;
  final bool isMe;
  final String? avatarUrl;

  const _ChatBubble({
    required this.message,
    required this.isMe,
    this.avatarUrl,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Row(
        mainAxisAlignment: isMe
            ? MainAxisAlignment.end
            : MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          if (!isMe && avatarUrl != null) ...[
            CircleAvatar(radius: 16, backgroundImage: NetworkImage(avatarUrl!)),
            const SizedBox(width: 8),
          ],
          Flexible(
            child: Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: isMe ? AppColors.darkButton : Colors.white,
                borderRadius: BorderRadius.only(
                  topLeft: const Radius.circular(16),
                  topRight: const Radius.circular(16),
                  bottomLeft: isMe
                      ? const Radius.circular(16)
                      : const Radius.circular(4),
                  bottomRight: isMe
                      ? const Radius.circular(4)
                      : const Radius.circular(16),
                ),
                border: isMe ? null : Border.all(color: AppColors.borderGrey),
              ),
              child: Text(
                message,
                style: TextStyle(color: isMe ? Colors.white : Colors.black),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
