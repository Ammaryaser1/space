import 'package:flutter/material.dart';
import 'package:model_viewer_plus/model_viewer_plus.dart';
import '../thabet/app_assets.dart';
import '../thabet/app_colors.dart';
import '../widgets/custom_header.dart';

class SolarSystemScreen extends StatelessWidget {
  const SolarSystemScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.black,
      body: Column(
        children: [
          const CustomHeader(
            title: 'Solar System',
            subtitle: 'Explore the whole\nsolar system in 3D',
            showBackButton: true,
          ),
          Expanded(
            child: ModelViewer(
              src: AppAssets.solarSystem3D,
              alt: '3D model of the Solar System',
              ar: false,
              autoRotate: true,
              cameraControls: true,
              backgroundColor: Colors.transparent,
            ),
          ),
          const Padding(
            padding: EdgeInsets.only(
              bottom: 24,
              top: 8,
            ),
            child: Text(
              'Drag to rotate • Pinch to zoom',
              style: TextStyle(
                color: Colors.grey,
                fontSize: 14,
              ),
            ),
          ),
        ],
      ),
    );
  }
}