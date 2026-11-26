import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:freeme/core/routes/app_router.dart';
import 'package:freeme/core/theme/app_colors.dart';
import 'package:freeme/core/theme/app_typography.dart';
import 'package:freeme/features/auth/presentation/providers/auth_provider.dart';
import 'package:provider/provider.dart';

class SignUpPage extends StatefulWidget {
  const SignUpPage({super.key});

  @override
  State<SignUpPage> createState() => _SignUpPageState();
}

class _SignUpPageState extends State<SignUpPage> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmController = TextEditingController();
  bool _obscurePassword = true;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    _confirmController.dispose();
    super.dispose();
  }

  Future<void> _handleSignUp() async {
    final email = _emailController.text.trim();
    final password = _passwordController.text;
    final confirm = _confirmController.text;

    if (email.isEmpty || !email.contains('@')) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Masukkan alamat email yang valid.')),
      );
      return;
    }
    if (password.length < 6) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Kata sandi minimal 6 karakter.')),
      );
      return;
    }
    if (password != confirm) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Konfirmasi kata sandi tidak cocok.')),
      );
      return;
    }

    final result = await context.read<AuthProvider>().signUp(
          email: email,
          password: password,
        );
    if (!mounted) return;

    if (!result.success) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(result.message ?? 'Gagal mendaftar.'),
          backgroundColor: AppColors.negativeFieryRose,
        ),
      );
      return;
    }

    if (result.offlineMode && result.message != null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(result.message!)),
      );
    }

    Navigator.pushNamedAndRemoveUntil(
      context,
      AppRouter.diagnoseName,
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    final isLoading = context.watch<AuthProvider>().isLoading;

    return Scaffold(
      resizeToAvoidBottomInset: true,
      backgroundColor: AppColors.primaryDarkPurple,
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: const Icon(
            Icons.arrow_back_ios_new_rounded,
            color: AppColors.neutralWhite,
          ),
        ),
        backgroundColor: AppColors.primaryDarkPurple,
        title: Text(
          "Sign Up Account",
          style: AppTypography.heading2.copyWith(
            color: AppColors.neutralWhite,
          ),
        ),
      ),
      body: Stack(
        children: [
          Positioned.fill(
            child: SvgPicture.asset(
              "assets/images/bg_app_login.svg",
              fit: BoxFit.cover,
            ),
          ),
          Positioned.fill(
            child: Container(
              color: AppColors.tertiaryErieBlack.withOpacity(0.5),
            ),
          ),
          SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 24),
            child: Column(
              children: [
                Center(
                  child: SizedBox(
                    width: 200,
                    child: SvgPicture.asset("assets/images/logo_app_white.svg"),
                  ),
                ),
                const SizedBox(height: 40),
                Form(
                  child: Column(
                    children: [
                      TextField(
                        controller: _emailController,
                        keyboardType: TextInputType.emailAddress,
                        style: AppTypography.bodyText1
                            .copyWith(color: AppColors.neutralWhite),
                        cursorColor: AppColors.primaryPastelOrange,
                        decoration: InputDecoration(
                          focusedBorder: const UnderlineInputBorder(
                            borderSide: BorderSide(
                              color: AppColors.primaryPastelOrange,
                            ),
                          ),
                          focusColor: AppColors.neutralMetallicSilver,
                          hintText: "Alamat Email",
                          hintStyle: AppTypography.bodyText1.copyWith(
                              color: AppColors.neutralMetallicSilver),
                          contentPadding: const EdgeInsets.only(top: 10.0),
                          suffixIcon: const Icon(
                            Icons.email_rounded,
                            color: AppColors.neutralMetallicSilver,
                          ),
                        ),
                      ),
                      const SizedBox(height: 15),
                      TextField(
                        controller: _passwordController,
                        obscureText: _obscurePassword,
                        style: AppTypography.bodyText1
                            .copyWith(color: AppColors.neutralWhite),
                        cursorColor: AppColors.primaryPastelOrange,
                        decoration: InputDecoration(
                          focusedBorder: const UnderlineInputBorder(
                            borderSide: BorderSide(
                              color: AppColors.primaryPastelOrange,
                            ),
                          ),
                          focusColor: AppColors.neutralMetallicSilver,
                          hintText: "Kata Sandi",
                          hintStyle: AppTypography.bodyText1.copyWith(
                              color: AppColors.neutralMetallicSilver),
                          contentPadding: const EdgeInsets.only(top: 10.0),
                          suffixIcon: IconButton(
                            onPressed: () {
                              setState(() {
                                _obscurePassword = !_obscurePassword;
                              });
                            },
                            icon: Icon(
                              _obscurePassword
                                  ? Icons.visibility_off_rounded
                                  : Icons.visibility_rounded,
                              color: AppColors.neutralMetallicSilver,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 15),
                      TextField(
                        controller: _confirmController,
                        obscureText: _obscurePassword,
                        style: AppTypography.bodyText1
                            .copyWith(color: AppColors.neutralWhite),
                        cursorColor: AppColors.primaryPastelOrange,
                        decoration: InputDecoration(
                          focusedBorder: const UnderlineInputBorder(
                            borderSide: BorderSide(
                              color: AppColors.primaryPastelOrange,
                            ),
                          ),
                          focusColor: AppColors.neutralMetallicSilver,
                          hintText: "Konfirmasi Kata Sandi",
                          hintStyle: AppTypography.bodyText1.copyWith(
                              color: AppColors.neutralMetallicSilver),
                          contentPadding: const EdgeInsets.only(top: 10.0),
                          suffixIcon: const Icon(
                            Icons.lock_rounded,
                            color: AppColors.neutralMetallicSilver,
                          ),
                        ),
                      ),
                      const SizedBox(height: 40),
                      Container(
                        height: 50,
                        width: double.infinity,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10.0),
                          gradient: AppColors.gradientIcterineBeer,
                        ),
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.transparent,
                            shadowColor: Colors.transparent,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10.0),
                            ),
                          ),
                          onPressed: isLoading ? null : _handleSignUp,
                          child: isLoading
                              ? const SizedBox(
                                  height: 22,
                                  width: 22,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2.5,
                                    color: AppColors.neutralWhite,
                                  ),
                                )
                              : Text(
                                  "Sign Up",
                                  style: AppTypography.subtitle2.copyWith(
                                    color: AppColors.neutralWhite,
                                  ),
                                ),
                        ),
                      ),
                      const SizedBox(height: 20),
                      Row(
                        children: [
                          const Expanded(child: Divider()),
                          const SizedBox(width: 10),
                          Text(
                            "Atau",
                            style: AppTypography.subtitle3.copyWith(
                                color: AppColors.neutralMetallicSilver),
                          ),
                          const SizedBox(width: 10),
                          const Expanded(child: Divider()),
                        ],
                      ),
                      const SizedBox(height: 20),
                      InkWell(
                        onTap: () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text(
                                'Google Sign-In memerlukan konfigurasi OAuth Client ID terlebih dahulu.',
                              ),
                            ),
                          );
                        },
                        borderRadius: BorderRadius.circular(10.0),
                        child: Container(
                          height: 50,
                          width: double.infinity,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10.0),
                            color: Colors.transparent,
                            border: Border.all(
                              color: AppColors.primaryElectricIndigo,
                            ),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              const Icon(
                                Icons.g_mobiledata_rounded,
                                color: AppColors.neutralWhite,
                                size: 28,
                              ),
                              const SizedBox(width: 10),
                              Text(
                                "Daftar dengan Google",
                                style: AppTypography.subtitle3.copyWith(
                                  color: AppColors.neutralWhite,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
