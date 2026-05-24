import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:restaurant_app/screens/register.dart';
import 'package:restaurant_app/util/const.dart';
import 'login.dart';

class JoinApp extends StatefulWidget {
  @override
  _JoinAppState createState() => _JoinAppState();
}

class _JoinAppState extends State<JoinApp> {
  bool _isLogin = true;

  @override
  void initState() {
    super.initState();
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
  }

  @override
  Widget build(BuildContext context) {
    bool isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: Stack(
        children: [
          // Scrollable Body
          GestureDetector(
            onTap: () => FocusScope.of(context).unfocus(),
            child: ListView(
              padding: EdgeInsets.zero,
              children: <Widget>[
                // Curved Brand Header
                _buildCurvedHeader(isDark),

                SizedBox(height: 10.0),

                // Animated Pill Segment Selector
                _buildPillSegmentSelector(isDark),

                // Content View (Login or Register) with a gorgeous animated cross-fade
                AnimatedCrossFade(
                  firstChild: LoginScreen(
                    onRegisterLinkTap: () {
                      setState(() {
                        _isLogin = false;
                      });
                    },
                  ),
                  secondChild: RegisterScreen(
                    onLoginLinkTap: () {
                      setState(() {
                        _isLogin = true;
                      });
                    },
                  ),
                  crossFadeState: _isLogin
                      ? CrossFadeState.showFirst
                      : CrossFadeState.showSecond,
                  duration: const Duration(milliseconds: 300),
                  firstCurve: Curves.easeInOut,
                  secondCurve: Curves.easeInOut,
                  sizeCurve: Curves.easeInOut,
                ),

                const SizedBox(height: 30.0),
              ],
            ),
          ),

          // Immersive Floating Back Button
          Positioned(
            top: MediaQuery.of(context).padding.top + 10,
            left: 16.0,
            child: ClipOval(
              child: Material(
                color: Colors.black.withOpacity(0.3), // semi-transparent circle
                child: InkWell(
                  child: const SizedBox(
                    width: 42,
                    height: 42,
                    child: Icon(
                      Icons.keyboard_backspace,
                      color: Colors.white,
                      size: 24,
                    ),
                  ),
                  onTap: () => Navigator.pop(context),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCurvedHeader(bool isDark) {
    Color accentColor = Theme.of(context).colorScheme.secondary;

    return Container(
      width: double.infinity,
      height: 250,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            accentColor,
            accentColor.withOpacity(0.85),
          ],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
        borderRadius: const BorderRadius.only(
          bottomLeft: Radius.circular(40),
          bottomRight: Radius.circular(40),
        ),
        boxShadow: [
          BoxShadow(
            color: accentColor.withOpacity(0.3),
            blurRadius: 15.0,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const SizedBox(height: 30.0),
          // Logo in glossy soft shadow card
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.15),
                  blurRadius: 10.0,
                  offset: const Offset(0, 5),
                ),
              ],
            ),
            child: ClipOval(
              child: Image.asset(
                "assets/logo.png",
                height: 55.0,
                width: 55.0,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Icon(
                    Icons.fastfood,
                    size: 45.0,
                    color: accentColor,
                  );
                },
              ),
            ),
          ),
          const SizedBox(height: 12.0),
          // App Title
          Text(
            Constants.appName,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 22.0,
              fontWeight: FontWeight.w900,
              letterSpacing: 0.8,
            ),
          ),
          const SizedBox(height: 6.0),
          // Tagline
          Text(
            "Delicious flavors delivered to your door",
            style: TextStyle(
              color: Colors.white.withOpacity(0.9),
              fontSize: 13.0,
              fontWeight: FontWeight.w500,
              letterSpacing: 0.2,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPillSegmentSelector(bool isDark) {
    Color activeBgColor = Theme.of(context).colorScheme.secondary;
    Color containerBgColor = isDark ? const Color(0xff1e1e24) : const Color(0xfff0f0f5);

    return Container(
      height: 52,
      margin: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
      decoration: BoxDecoration(
        color: containerBgColor,
        borderRadius: BorderRadius.circular(26.0),
      ),
      child: Row(
        children: [
          // Login Pill
          Expanded(
            child: GestureDetector(
              onTap: () {
                setState(() {
                  _isLogin = true;
                });
              },
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 250),
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: _isLogin ? activeBgColor : Colors.transparent,
                  borderRadius: BorderRadius.circular(26.0),
                  boxShadow: _isLogin
                      ? [
                          BoxShadow(
                            color: activeBgColor.withOpacity(0.35),
                            blurRadius: 8.0,
                            offset: const Offset(0, 3),
                          ),
                        ]
                      : null,
                ),
                child: Text(
                  "Login",
                  style: TextStyle(
                    color: _isLogin
                        ? Colors.white
                        : (isDark ? Colors.grey[400] : Colors.grey[600]),
                    fontSize: 16.0,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ),
          ),
          // Register Pill
          Expanded(
            child: GestureDetector(
              onTap: () {
                setState(() {
                  _isLogin = false;
                });
              },
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 250),
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: !_isLogin ? activeBgColor : Colors.transparent,
                  borderRadius: BorderRadius.circular(26.0),
                  boxShadow: !_isLogin
                      ? [
                          BoxShadow(
                            color: activeBgColor.withOpacity(0.35),
                            blurRadius: 8.0,
                            offset: const Offset(0, 3),
                          ),
                        ]
                      : null,
                ),
                child: Text(
                  "Register",
                  style: TextStyle(
                    color: !_isLogin
                        ? Colors.white
                        : (isDark ? Colors.grey[400] : Colors.grey[600]),
                    fontSize: 16.0,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
