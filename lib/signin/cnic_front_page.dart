// ===========================================================================
// lib/cnic_front_page.dart   (STEP 3a)
// ===========================================================================

import 'package:material_ui/material_ui.dart';

import 'cnic_back_page.dart';
import 'signup_widgets.dart';

class CnicFrontPage extends StatelessWidget {
  const CnicFrontPage({super.key});

  @override
  Widget build(BuildContext context) {
    return SignupScaffold(
      step: 3,
      stepName: 'CNIC',
      title: 'Capture the\nfront',
      subtitle: const SubtitleText(
          'Align the photo side of your CNIC inside the frame.'),
      buttonText: 'Capture front',
      buttonIcon: Icons.photo_camera_outlined,
      onButton: () {
        // TODO: open camera (e.g. image_picker) and keep the front photo
        Navigator.push(context, appRoute(const CnicBackPage()));
      },
      child: const Column(
        children: [
          CnicFrame(front: true, pill: 'Front · 1 of 2'),
          SizedBox(height: 22),
          InfoCard(
            icon: Icons.wb_sunny_outlined,
            title: 'Good light makes a difference',
            text: 'Hold the card flat and avoid glare.',
          ),
        ],
      ),
    );
  }
}