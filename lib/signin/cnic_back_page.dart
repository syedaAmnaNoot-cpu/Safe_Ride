// ===========================================================================
// lib/cnic_back_page.dart   (STEP 3b)
// ===========================================================================

import 'package:material_ui/material_ui.dart';

import 'cnic_review_page.dart';
import 'signup_widgets.dart';

class CnicBackPage extends StatelessWidget {
  const CnicBackPage({super.key});

  @override
  Widget build(BuildContext context) {
    return SignupScaffold(
      step: 3,
      stepName: 'CNIC',
      title: 'Capture the\nback',
      subtitle: const SubtitleText(
          'Align the barcode side of your CNIC inside the frame.'),
      buttonText: 'Capture back',
      buttonIcon: Icons.photo_camera_outlined,
      onButton: () {
        // TODO: open camera (e.g. image_picker) and keep the back photo
        Navigator.push(context, appRoute(const CnicReviewPage()));
      },
      child: const Column(
        children: [
          CnicFrame(front: false, pill: 'Back · 2 of 2'),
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