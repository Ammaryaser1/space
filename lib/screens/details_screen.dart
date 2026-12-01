import 'package:flutter/material.dart';
import 'package:model_viewer_plus/model_viewer_plus.dart';
import '../planet_model.dart';
import '../thabet/app_colors.dart';
import '../widgets/custom_header.dart';
class DetailsScreen extends StatelessWidget {
  final PlanetModel planet;
  const DetailsScreen({
    super.key,
    required this.planet,
  });
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.black,
      body: Column(
        children: [
          CustomHeader(
            title: planet.name,
            subtitle: planet.title,
            showBackButton: true,
          ),


          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 8,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(
                    height: 300,
                    width: double.infinity,
                    child: ModelViewer(
                      src: planet.model3d,
                      alt: '3D model of ${planet.name}',
                      ar: false,
                      autoRotate: true,
                      cameraControls: true,
                      backgroundColor: Colors.transparent,
                    ),
                  ),

                  const SizedBox(height: 16),
                  const Text(
                    'About',
                    style: TextStyle(
                      color: AppColors.white,
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 8),

                  Text(
                    planet.about,
                    style: const TextStyle(
                      color: AppColors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.w300,
                      height: 1.5,
                    ),
                  ),

                  const SizedBox(height: 20),

                  // بيانات الكوكب من الجدول
                  _buildInfoText('Distance from Sun (km) : ${planet.distanceFromSun}'),
                  _buildInfoText('Length of Day (hours) : ${planet.lengthOfDay}'),
                  _buildInfoText('Orbital Period (Earth years) : ${planet.orbitalPeriod}'),
                  _buildInfoText('Radius (km) : ${planet.radius}'),
                  _buildInfoText('Mass (kg) : ${planet.mass}'),
                  _buildInfoText('Gravity (m/s²) : ${planet.gravity}'),
                  _buildInfoText('Surface Area (km²) : ${planet.surfaceArea}'),

                  const SizedBox(height: 24),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
  Widget _buildInfoText(String text) {
    return Padding(
      padding: const EdgeInsets.only(
        bottom: 12,
      ),
      child: Text(
        text,
        style: const TextStyle(
          color: AppColors.white,
          fontSize: 16,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}