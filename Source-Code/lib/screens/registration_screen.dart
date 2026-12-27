import 'package:flutter/material.dart';

import '../theme/traceva_theme.dart';
import '../widgets/traceva_footprint_logo.dart';

/// User registration screen with Full Name, Email, and Password validation.
class RegistrationScreen extends StatefulWidget {
  const RegistrationScreen({
    super.key,
    this.onRegistered,
    this.onBack,
    this.onSignIn,
  });

  /// Called when the form passes validation and the user submits.
  final void Function({required String name, required String email})?
      onRegistered;
  final VoidCallback? onBack;
  final VoidCallback? onSignIn;

  @override
  State<RegistrationScreen> createState() => _RegistrationScreenState();
}

class _RegistrationScreenState extends State<RegistrationScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  bool _obscurePassword = true;
  bool _isSubmitting = false;

  @override
  void initState() {
    super.initState();
    _passwordController.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  int get _passwordStrength {
    final value = _passwordController.text;
    var score = 0;
    if (value.length >= 8) score++;
    if (RegExp(r'[A-Z]').hasMatch(value)) score++;
    if (RegExp(r'[0-9]').hasMatch(value)) score++;
    if (RegExp(r'[^A-Za-z0-9]').hasMatch(value)) score++;
    return score;
  }

  String? _validateName(String? value) {
    final trimmed = (value ?? '').trim();
    if (trimmed.isEmpty) return 'Please enter your name.';
    if (trimmed.length < 2) return 'Name must be at least 2 characters.';
    return null;
  }

  String? _validateEmail(String? value) {
    final trimmed = (value ?? '').trim();
    if (trimmed.isEmpty) return 'Please enter your email address.';
    final emailRegex = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');
    if (!emailRegex.hasMatch(trimmed)) return 'Enter a valid email address.';
    return null;
  }

  String? _validatePassword(String? value) {
    final text = value ?? '';
    if (text.isEmpty) return 'Please create a password.';
    if (text.length < 8) return 'Use at least 8 characters.';
    return null;
  }

  Future<void> _submit() async {
    FocusScope.of(context).unfocus();
    if (!(_formKey.currentState?.validate() ?? false)) return;

    setState(() => _isSubmitting = true);
    await Future<void>.delayed(const Duration(milliseconds: 550));
    if (!mounted) return;
    setState(() => _isSubmitting = false);

    final name = _nameController.text.trim();
    final email = _emailController.text.trim();
    widget.onRegistered?.call(name: name, email: email);
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final inkColor = isDark ? TracevaColors.darkInk : TracevaColors.lightInk;
    final mutedInk =
        isDark ? TracevaColors.darkMutedInk : TracevaColors.lightMutedInk;

    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: isDark
                ? const [
                    TracevaColors.darkBgTop,
                    TracevaColors.darkBgMid,
                    TracevaColors.darkBgBottom,
                  ]
                : const [
                    TracevaColors.lightBgTop,
                    TracevaColors.lightBgMid,
                    TracevaColors.lightBgBottom,
                  ],
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(24, 14, 24, 24),
            child: ConstrainedBox(
              constraints: BoxConstraints(
                minHeight: MediaQuery.of(context).size.height -
                    MediaQuery.of(context).padding.vertical -
                    38,
              ),
              child: IntrinsicHeight(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    // Header row
                    Row(
                      children: [
                        if (widget.onBack != null)
                          InkWell(
                            onTap: widget.onBack,
                            borderRadius: BorderRadius.circular(14),
                            child: Container(
                              width: 42,
                              height: 42,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(14),
                                color: isDark
                                    ? Colors.white.withOpacity(0.08)
                                    : Colors.white.withOpacity(0.84),
                                border: Border.all(
                                  color: isDark
                                      ? TracevaColors.softLavender
                                          .withOpacity(0.18)
                                      : TracevaColors.accentViolet
                                          .withOpacity(0.16),
                                ),
                              ),
                              child: Icon(
                                Icons.arrow_back_rounded,
                                size: 20,
                                color: inkColor,
                              ),
                            ),
                          ),
                        const Spacer(),
                        const TracevaLogoBadge(size: 40),
                        const SizedBox(width: 10),
                        Text(
                          'Traceva',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w800,
                            letterSpacing: -0.3,
                            color: inkColor,
                          ),
                        ),
                        const Spacer(),
                        if (widget.onBack != null) const SizedBox(width: 42),
                      ],
                    ),

                    const SizedBox(height: 28),

                    // Title + subtitle
                    Text(
                      'Create your account',
                      style: TextStyle(
                        fontSize: 30,
                        fontWeight: FontWeight.w800,
                        letterSpacing: -0.7,
                        color: inkColor,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Join Traceva to know, control, and protect your digital footprint.',
                      style: TextStyle(
                        fontSize: 15,
                        height: 1.45,
                        color: mutedInk,
                      ),
                    ),

                    const SizedBox(height: 24),

                    // Registration form card
                    Container(
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(26),
                        color: isDark
                            ? Colors.white.withOpacity(0.06)
                            : Colors.white.withOpacity(0.90),
                        border: Border.all(
                          color: isDark
                              ? TracevaColors.softLavender.withOpacity(0.18)
                              : TracevaColors.accentViolet.withOpacity(0.16),
                          width: 1.2,
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: TracevaColors.primaryPurple
                                .withOpacity(isDark ? 0.20 : 0.08),
                            blurRadius: 24,
                            offset: const Offset(0, 10),
                            spreadRadius: -6,
                          ),
                        ],
                      ),
                      child: Form(
                        key: _formKey,
                        autovalidateMode: AutovalidateMode.onUserInteraction,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            _FieldLabel(text: 'Full name', isDark: isDark),
                            const SizedBox(height: 7),
                            TextFormField(
                              controller: _nameController,
                              textCapitalization: TextCapitalization.words,
                              textInputAction: TextInputAction.next,
                              validator: _validateName,
                              style: TextStyle(color: inkColor, fontSize: 15),
                              decoration: _inputDecoration(
                                hint: 'e.g. Alex Rivera',
                                icon: Icons.person_outline_rounded,
                                isDark: isDark,
                              ),
                            ),

                            const SizedBox(height: 16),

                            _FieldLabel(text: 'Email address', isDark: isDark),
                            const SizedBox(height: 7),
                            TextFormField(
                              controller: _emailController,
                              keyboardType: TextInputType.emailAddress,
                              textInputAction: TextInputAction.next,
                              validator: _validateEmail,
                              style: TextStyle(color: inkColor, fontSize: 15),
                              decoration: _inputDecoration(
                                hint: 'you@example.com',
                                icon: Icons.mail_outline_rounded,
                                isDark: isDark,
                              ),
                            ),

                            const SizedBox(height: 16),

                            _FieldLabel(text: 'Password', isDark: isDark),
                            const SizedBox(height: 7),
                            TextFormField(
                              controller: _passwordController,
                              obscureText: _obscurePassword,
                              textInputAction: TextInputAction.done,
                              onFieldSubmitted: (_) => _submit(),
                              validator: _validatePassword,
                              style: TextStyle(color: inkColor, fontSize: 15),
                              decoration: _inputDecoration(
                                hint: 'At least 8 characters',
                                icon: Icons.lock_outline_rounded,
                                isDark: isDark,
                                suffixIcon: IconButton(
                                  onPressed: () {
                                    setState(() {
                                      _obscurePassword = !_obscurePassword;
                                    });
                                  },
                                  icon: Icon(
                                    _obscurePassword
                                        ? Icons.visibility_outlined
                                        : Icons.visibility_off_outlined,
                                    color: mutedInk,
                                    size: 20,
                                  ),
                                ),
                              ),
                            ),

                            if (_passwordController.text.isNotEmpty) ...[
                              const SizedBox(height: 10),
                              _PasswordStrengthBar(
                                score: _passwordStrength,
                                isDark: isDark,
                              ),
                            ],

                            const SizedBox(height: 18),

                            // Privacy note
                            Row(
                              children: [
                                Icon(
                                  Icons.shield_outlined,
                                  size: 16,
                                  color: isDark
                                      ? TracevaColors.softLavender
                                      : TracevaColors.primaryPurple,
                                ),
                                const SizedBox(width: 7),
                                Expanded(
                                  child: Text(
                                    'Your details stay private and are never sold.',
                                    style: TextStyle(
                                      fontSize: 12.5,
                                      color: mutedInk,
                                    ),
                                  ),
                                ),
                              ],
                            ),

                            const SizedBox(height: 20),

                            // Primary submit button
                            DecoratedBox(
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(18),
                                gradient: const LinearGradient(
                                  begin: Alignment.centerLeft,
                                  end: Alignment.centerRight,
                                  colors: [
                                    TracevaColors.vividPurple,
                                    TracevaColors.primaryPurple,
                                    TracevaColors.deepPurple,
                                  ],
                                ),
                                boxShadow: [
                                  BoxShadow(
                                    color: TracevaColors.primaryPurple
                                        .withOpacity(0.32),
                                    blurRadius: 18,
                                    offset: const Offset(0, 8),
                                    spreadRadius: -3,
                                  ),
                                ],
                              ),
                              child: ElevatedButton(
                                onPressed: _isSubmitting ? null : _submit,
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.transparent,
                                  shadowColor: Colors.transparent,
                                  disabledBackgroundColor: Colors.transparent,
                                  foregroundColor: Colors.white,
                                  padding:
                                      const EdgeInsets.symmetric(vertical: 16),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(18),
                                  ),
                                ),
                                child: _isSubmitting
                                    ? const SizedBox(
                                        width: 20,
                                        height: 20,
                                        child: CircularProgressIndicator(
                                          strokeWidth: 2.2,
                                          color: Colors.white,
                                        ),
                                      )
                                    : const Text(
                                        'Create Account',
                                        style: TextStyle(
                                          fontSize: 16,
                                          fontWeight: FontWeight.w700,
                                        ),
                                      ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),

                    const Spacer(),
                    const SizedBox(height: 18),

                    // Sign-in footer
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          'Already have an account?',
                          style: TextStyle(fontSize: 14, color: mutedInk),
                        ),
                        TextButton(
                          onPressed: widget.onSignIn,
                          child: Text(
                            'Sign in',
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w700,
                              color: isDark
                                  ? TracevaColors.softLavender
                                  : TracevaColors.primaryPurple,
                            ),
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
    );
  }

  InputDecoration _inputDecoration({
    required String hint,
    required IconData icon,
    required bool isDark,
    Widget? suffixIcon,
  }) {
    final borderColor = isDark
        ? TracevaColors.softLavender.withOpacity(0.18)
        : TracevaColors.accentViolet.withOpacity(0.20);
    final focusColor =
        isDark ? TracevaColors.softLavender : TracevaColors.primaryPurple;

    return InputDecoration(
      hintText: hint,
      hintStyle: TextStyle(
        color: (isDark ? TracevaColors.darkMutedInk : TracevaColors.lightMutedInk)
            .withOpacity(0.68),
        fontSize: 14.5,
      ),
      prefixIcon: Icon(icon, size: 20, color: focusColor),
      suffixIcon: suffixIcon,
      filled: true,
      fillColor: isDark
          ? TracevaColors.darkBgTop.withOpacity(0.55)
          : TracevaColors.lightBgTop.withOpacity(0.95),
      contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: BorderSide(color: borderColor),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: BorderSide(color: borderColor),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: BorderSide(color: focusColor, width: 1.6),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: Color(0xFFDC2626)),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: Color(0xFFDC2626), width: 1.5),
      ),
    );
  }
}

class _FieldLabel extends StatelessWidget {
  const _FieldLabel({required this.text, required this.isDark});

  final String text;
  final bool isDark;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: TextStyle(
        fontSize: 13.5,
        fontWeight: FontWeight.w700,
        color: isDark ? TracevaColors.darkInk : TracevaColors.lightInk,
      ),
    );
  }
}

class _PasswordStrengthBar extends StatelessWidget {
  const _PasswordStrengthBar({required this.score, required this.isDark});

  final int score;
  final bool isDark;

  String get _label {
    switch (score) {
      case 0:
      case 1:
        return 'Weak';
      case 2:
        return 'Fair';
      case 3:
        return 'Good';
      default:
        return 'Strong';
    }
  }

  Color get _color {
    switch (score) {
      case 0:
      case 1:
        return const Color(0xFFEF4444);
      case 2:
        return const Color(0xFFF59E0B);
      case 3:
        return TracevaColors.accentViolet;
      default:
        return const Color(0xFF10B981);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Row(
            children: List.generate(4, (index) {
              final filled = index < score;
              return Expanded(
                child: Container(
                  height: 4.5,
                  margin: EdgeInsets.only(right: index < 3 ? 6 : 0),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(99),
                    color: filled
                        ? _color
                        : (isDark
                            ? Colors.white.withOpacity(0.14)
                            : TracevaColors.softLavender.withOpacity(0.35)),
                  ),
                ),
              );
            }),
          ),
        ),
        const SizedBox(width: 10),
        Text(
          _label,
          style: TextStyle(
            fontSize: 11.5,
            fontWeight: FontWeight.w700,
            color: _color,
          ),
        ),
      ],
    );
  }
}
