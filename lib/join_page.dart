// ===========================================================================
// join_page.dart  (replace the whole file)
// ===========================================================================

import 'package:material_ui/material_ui.dart';

import 'signin/create_account_page.dart';
import 'signin/login_page.dart';

enum UserRole { passenger, rider }

class JoinPage extends StatefulWidget {
  const JoinPage({super.key});

  @override
  State<JoinPage> createState() => _JoinPageState();
}

class _JoinPageState extends State<JoinPage> {
  static const _dark = Color(0xFF2E1065);
  static const _violet = Color(0xFF6C3CF0);
  static const _grey = Color(0xFF6B5B8A);

  // Minimum height the layout needs. Smaller screens scroll instead of overflowing.
  static const double _minContentHeight = 700;

  UserRole _role = UserRole.passenger;

  @override
  Widget build(BuildContext context) {
    // Stops big system font sizes from breaking the layout.
return MediaQuery.withClampedTextScaling(
          minScaleFactor: 0.85,
      maxScaleFactor: 1.0,
      child: Scaffold(
        body: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [Color(0xFFE3D0FB), Color(0xFFF0E0FD), Color(0xFFF7EEFF)],
            ),
          ),
          child: SafeArea(
            child: LayoutBuilder(
              builder: (context, constraints) {
                final contentHeight = constraints.maxHeight < _minContentHeight
                    ? _minContentHeight
                    : constraints.maxHeight;

                return SingleChildScrollView(
                  physics: const ClampingScrollPhysics(),
                  child: SizedBox(
                    height: contentHeight,
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const SizedBox(height: 10),
                        
                          // Back button + shield icon
                          SizedBox(
                            height: 44,
                            child: Stack(
                              alignment: Alignment.center,
                              children: [
                                Align(
                                  alignment: Alignment.centerLeft,
                                  child: GestureDetector(
                                    onTap: () => Navigator.maybePop(context),
                                    child: Container(
                                      width: 44,
                                      height: 44,
                                      decoration: const BoxDecoration(
                                        color: Colors.white,
                                        shape: BoxShape.circle,
                                        boxShadow: [
                                          BoxShadow(
                                            color: Color(0x226C3CF0),
                                            blurRadius: 10,
                                            offset: Offset(0, 3),
                                          ),
                                        ],
                                      ),
                                      child: const Icon(Icons.arrow_back,
                                          color: _dark, size: 22),
                                    ),
                                  ),
                                ),
                                const Icon(Icons.verified_user,
                                    color: _violet, size: 32),
                              ],
                            ),
                          ),

                          const SizedBox(height: 16),

                              const SizedBox(height: 4),
                          const FittedBox(
                            fit: BoxFit.scaleDown,
                            alignment: Alignment.centerLeft,
                            child: Text.rich(
                              TextSpan(
                                children: [
                                  TextSpan(
                                      text: 'Join Safe',
                                      style: TextStyle(color: _dark)),
                                  TextSpan(
  text: 'Ride',
  style: TextStyle(color: Color(0xFFE879C6)),
),
                                ],
                              ),
                              style: TextStyle(
                                  fontSize: 32, fontWeight: FontWeight.w800),
                            ),
                          ),
                          const SizedBox(height: 4),
                          const Text(
                            'Choose how you want to use SafeRide.',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(color: _grey, fontSize: 14),
                          ),

                          const SizedBox(height: 16),

                          // Cards share whatever height is left
                          Expanded(
                            child: _RoleCard(
                              title: 'Passenger',
                              description:
                                  'Book rides and share your journey with people you trust.',
                              image: 'assets/images/passenger.webp',
                              selected: _role == UserRole.passenger,
                              onTap: () =>
                                  setState(() => _role = UserRole.passenger),
                            ),
                          ),
                          const SizedBox(height: 14),
                          Expanded(
                            child: _RoleCard(
                              title: 'Rider',
                              description:
                                  'Sign up to offer rides on SafeRide.',
                              image: 'assets/images/rider.webp',
                              selected: _role == UserRole.rider,
                              onTap: () =>
                                  setState(() => _role = UserRole.rider),
                            ),
                          ),

                          const SizedBox(height: 14),

                          // Info pill
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 14, vertical: 10),
                            decoration: BoxDecoration(
                              color: Colors.white.withValues(alpha: 0.85),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Row(
                              children: [
                                Container(
                                  width: 32,
                                  height: 32,
                                  decoration: const BoxDecoration(
                                    color: Color(0xFFEADBFB),
                                    shape: BoxShape.circle,
                                  ),
                                  child: const Icon(
                                      Icons.verified_user_outlined,
                                      color: _violet,
                                      size: 17),
                                ),
                                const SizedBox(width: 12),
                                const Expanded(
                                  child: Text(
                                    'A women-only ride service for Islamabad and Rawalpindi.',
                                    style: TextStyle(
                                      color: _dark,
                                      fontSize: 12.5,
                                      height: 1.3,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),

                          const SizedBox(height: 12),

                          // Continue button
                          GestureDetector(
                             onTap: () {
  Navigator.push(
    context,
    MaterialPageRoute(
      builder: (context) => const CreateAccountPage(),
    ),
  );
},
                            child: Container(
                              height: 54,
                              width: double.infinity,
                              alignment: Alignment.center,
                              decoration: BoxDecoration(
  color: const Color(0xFF6C3CF0),
  borderRadius: BorderRadius.circular(27),
  boxShadow: const [
    BoxShadow(
      color: Color(0x556C3CF0),
      blurRadius: 14,
      offset: Offset(0, 6),
    ),
  ],
),
                              child: FittedBox(
                                fit: BoxFit.scaleDown,
                                child: Text(
                                  _role == UserRole.passenger
                                      ? 'Continue as Passenger  →'
                                      : 'Continue as Rider  →',
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 16,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ),
                            ),
                          ),

                          const SizedBox(height: 10),

                          Center(
                            child: GestureDetector(
                                
                                onTap: () {
  Navigator.push(
    context,
    MaterialPageRoute(
      builder: (context) => const LoginPage(),
    ),
  );
},
                              child: const Text.rich(
                                TextSpan(
                                  children: [
                                    TextSpan(
                                      text: 'Already have an account? ',
                                      style: TextStyle(color: _grey),
                                    ),
                                    TextSpan(
                                      text: 'Log in',
                                      style: TextStyle(
                                        color: _violet,
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                  ],
                                ),
                                style: TextStyle(fontSize: 13.5),
                              ),
                            ),
                          ),

                          const SizedBox(height: 14),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}

class _RoleCard extends StatelessWidget {
  const _RoleCard({
    required this.title,
    required this.description,
    required this.image,
    required this.selected,
    required this.onTap,
  });

  final String title;
  final String description;
  final String image;
  final bool selected;
  final VoidCallback onTap;

  static const _dark = Color(0xFF2E1065);
  
  static const _grey = Color(0xFF6B5B8A);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOut,
        padding: const EdgeInsets.fromLTRB(18, 14, 10, 14),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(26),
         color: selected
    ? const Color(0xFFD9C4F5)
    : Colors.white.withValues(alpha: 0.95),
          boxShadow: [
            BoxShadow(
              color: selected
                  ? const Color(0x556C3CF0)
                  : const Color(0x1A6C3CF0),
              blurRadius: selected ? 18 : 12,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: LayoutBuilder(
          builder: (context, c) {
            // Image circle scales with the card, never bigger than 120.
            final circle = (c.maxHeight - 4).clamp(60.0, 120.0);

            return Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          color:_dark,
                          fontSize: 22,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Flexible(
                        child: Text(
                          description,
                          maxLines: 3,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            color:_grey,
                            fontSize: 13,
                            height: 1.3,
                          ),
                        ),
                      ),
                      const Spacer(),
                      Row(
                        children: [
                          AnimatedContainer(
                            duration: const Duration(milliseconds: 250),
                            width: 26,
                            height: 26,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: selected
                                  ? Colors.white
                                  : Colors.transparent,
                              border: Border.all(
                                color: selected
                                    ? Colors.white
                                    : const Color(0xFFA98BF0),
                                width: 2,
                              ),
                            ),
                            child: selected
                                ?  const Icon(
    Icons.check,
    size: 16,
    color: Color(0xFF6C3CF0),
  )
                                : null,
                          ),
                          const SizedBox(width: 10),
                          Text(
                            selected ? 'Selected' : 'Select',
                            style: TextStyle(
                              color: _dark,
                              fontSize: 14,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 6),
                SizedBox(
                  width: circle,
                  height: circle,
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      AnimatedContainer(
                        duration: const Duration(milliseconds: 300),
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: const Color(0xFFEADBFB),
                        ),
                      ),
                      ClipOval(
                        child: SizedBox.expand(
                          child: Transform.scale(
                            scale: 1.45,
                            child: Image.asset(
                              image,
                              fit: BoxFit.contain,
                              errorBuilder: (_, _, _) => const Icon(
                                Icons.image_outlined,
                                size: 40,
                                color: Color(0xFFCDB6F2),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}