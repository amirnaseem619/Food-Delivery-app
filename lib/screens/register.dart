import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:restaurant_app/screens/main_screen.dart';

class RegisterScreen extends StatefulWidget {
  final VoidCallback onLoginLinkTap;

  const RegisterScreen({required this.onLoginLinkTap, Key? key}) : super(key: key);

  @override
  _RegisterScreenState createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final TextEditingController _usernameControl = TextEditingController();
  final TextEditingController _emailControl = TextEditingController();
  final TextEditingController _passwordControl = TextEditingController();
  bool _obscureText = true;

  @override
  Widget build(BuildContext context) {
    bool isDark = Theme.of(context).brightness == Brightness.dark;
    Color accentColor = Theme.of(context).colorScheme.secondary;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          const SizedBox(height: 10.0),

          // Username Field
          _buildInputField(
            controller: _usernameControl,
            hintText: "Username",
            prefixIcon: Icons.perm_identity,
            isDark: isDark,
            accentColor: accentColor,
          ),

          const SizedBox(height: 16.0),

          // Email Field
          _buildInputField(
            controller: _emailControl,
            hintText: "Email Address",
            prefixIcon: Icons.mail_outline,
            isDark: isDark,
            accentColor: accentColor,
          ),

          const SizedBox(height: 16.0),

          // Password Field
          _buildInputField(
            controller: _passwordControl,
            hintText: "Password",
            prefixIcon: Icons.lock_outline,
            isPassword: true,
            isDark: isDark,
            accentColor: accentColor,
          ),

          const SizedBox(height: 35.0),

          // Register Button
          SizedBox(
            height: 54.0,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: accentColor,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(27.0),
                ),
                elevation: 4.0,
                shadowColor: accentColor.withOpacity(0.4),
              ),
              child: Text(
                "Register".toUpperCase(),
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 16.0,
                  fontWeight: FontWeight.w800,
                  letterSpacing: 1.0,
                ),
              ),
              onPressed: () {
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (BuildContext context) {
                      return MainScreen();
                    },
                  ),
                );
              },
            ),
          ),

          const SizedBox(height: 25.0),

          // "Or continue with" divider
          Row(
            children: [
              Expanded(
                child: Divider(
                  color: isDark ? Colors.grey[800] : Colors.grey[300],
                  thickness: 1.0,
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: Text(
                  "Or continue with",
                  style: TextStyle(
                    color: isDark ? Colors.grey[500] : Colors.grey[600],
                    fontSize: 13.0,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              Expanded(
                child: Divider(
                  color: isDark ? Colors.grey[800] : Colors.grey[300],
                  thickness: 1.0,
                ),
              ),
            ],
          ),

          const SizedBox(height: 20.0),

          // Social Login Buttons
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _buildSocialButton(
                icon: FontAwesomeIcons.google,
                color: const Color(0xffea4335), // Google Red
                bgColor: isDark ? const Color(0xff1e1e24) : Colors.white,
                onTap: () {},
              ),
              const SizedBox(width: 24.0),
              _buildSocialButton(
                icon: FontAwesomeIcons.facebookF,
                color: const Color(0xff1877f2), // Facebook Blue
                bgColor: isDark ? const Color(0xff1e1e24) : Colors.white,
                onTap: () {},
              ),
            ],
          ),

          const SizedBox(height: 30.0),

          // Footer Text
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                "Already have an account? ",
                style: TextStyle(
                  color: isDark ? Colors.grey[400] : Colors.grey[600],
                  fontSize: 14.0,
                ),
              ),
              GestureDetector(
                onTap: widget.onLoginLinkTap,
                child: Text(
                  "Login",
                  style: TextStyle(
                    color: accentColor,
                    fontSize: 14.0,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildInputField({
    required TextEditingController controller,
    required String hintText,
    required IconData prefixIcon,
    bool isPassword = false,
    required bool isDark,
    required Color accentColor,
  }) {
    Color fieldBg = isDark ? const Color(0xff1e1e24) : const Color(0xfff5f5fa);
    Color hintColor = isDark ? Colors.grey[500]! : Colors.grey[600]!;

    return Container(
      decoration: BoxDecoration(
        color: fieldBg,
        borderRadius: BorderRadius.circular(16.0),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.02),
            blurRadius: 6.0,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: TextField(
        controller: controller,
        obscureText: isPassword ? _obscureText : false,
        style: TextStyle(
          fontSize: 15.0,
          color: isDark ? Colors.white : Colors.black87,
          fontWeight: FontWeight.w500,
        ),
        decoration: InputDecoration(
          contentPadding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 16.0),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16.0),
            borderSide: BorderSide.none,
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16.0),
            borderSide: BorderSide(color: accentColor, width: 1.5),
          ),
          hintText: hintText,
          hintStyle: TextStyle(
            fontSize: 15.0,
            color: hintColor,
            fontWeight: FontWeight.w400,
          ),
          prefixIcon: Icon(
            prefixIcon,
            color: accentColor.withOpacity(0.8),
            size: 22,
          ),
          suffixIcon: isPassword
              ? IconButton(
                  icon: Icon(
                    _obscureText ? Icons.visibility_off : Icons.visibility,
                    color: Colors.grey,
                    size: 20,
                  ),
                  onPressed: () {
                    setState(() {
                      _obscureText = !_obscureText;
                    });
                  },
                )
              : null,
        ),
      ),
    );
  }

  Widget _buildSocialButton({
    required IconData icon,
    required Color color,
    required Color bgColor,
    required VoidCallback onTap,
  }) {
    bool isDark = Theme.of(context).brightness == Brightness.dark;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(25.0),
      child: Container(
        width: 50,
        height: 50,
        decoration: BoxDecoration(
          color: bgColor,
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.08),
              blurRadius: 8.0,
              offset: const Offset(0, 3),
            ),
          ],
          border: Border.all(
            color: isDark ? Colors.grey[800]! : Colors.grey[200]!,
            width: 1.0,
          ),
        ),
        child: Center(
          child: Icon(
            icon,
            color: color,
            size: 20,
          ),
        ),
      ),
    );
  }
}
