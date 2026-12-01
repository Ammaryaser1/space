import 'package:flutter/material.dart';
import '../planet_model.dart';
import '../thabet/app_colors.dart';
import '../widgets/custom_button.dart';
import '../widgets/custom_header.dart';
import 'details_screen.dart';
import 'solar_system_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}
class _HomeScreenState extends State<HomeScreen> {
  final PageController _pageController = PageController();
  int _currentIndex = 0;
  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    final PlanetModel currentPlanet = PlanetModel.planets[_currentIndex];
    return Scaffold(
      backgroundColor: AppColors.black,
      body: Column(
        children: [
          CustomHeader(
            title: 'Explore',
            subtitle: 'Which planet\nwould you like to explore?',
            showBackButton: false,
            onRightButtonPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const SolarSystemScreen(),
                ),
              );
            },
          ),


          Expanded(
            child: PageView.builder(
              controller: _pageController,
              itemCount: PlanetModel.planets.length,
              onPageChanged: (index) {

                setState(() {
                  _currentIndex = index;
                });
              },
              itemBuilder: (context, index) {
                return Padding(
                  padding: const EdgeInsets.all(24),
                  child: Image.asset(
                    PlanetModel.planets[index].image,
                    fit: BoxFit.contain,
                  ),
                );
              },
            ),
          ),


          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 16,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [

                ElevatedButton(
                  onPressed: () {
                    int prevIndex = (_currentIndex - 1 + PlanetModel.planets.length) %
                        PlanetModel.planets.length;
                    _pageController.animateToPage(
                      prevIndex,
                      duration: const Duration(milliseconds: 300),
                      curve: Curves.easeInOut,
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.red,
                    shape: const CircleBorder(),
                    minimumSize: const Size(43, 43),
                    padding: EdgeInsets.zero,
                  ),
                  child: const Icon(
                    Icons.arrow_back,
                    color: AppColors.white,
                    size: 22,
                  ),
                ),

                Text(
                  currentPlanet.name,
                  style: const TextStyle(
                    color: AppColors.white,
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                ElevatedButton(
                  onPressed: () {
                    int nextIndex = (_currentIndex + 1) % PlanetModel.planets.length;
                    _pageController.animateToPage(
                      nextIndex,
                      duration: const Duration(milliseconds: 300),
                      curve: Curves.easeInOut,
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.red,
                    shape: const CircleBorder(),
                    minimumSize: const Size(43, 43),
                    padding: EdgeInsets.zero,
                  ),
                  child: const Icon(
                    Icons.arrow_forward,
                    color: AppColors.white,
                    size: 22,
                  ),
                ),
              ],
            ),
          ),

          Padding(
            padding: const EdgeInsets.only(
              left: 16,
              right: 16,
              bottom: 24,
              top: 8,
            ),
            child: CustomButton(
              text: 'Explore ${currentPlanet.name}',
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => DetailsScreen(
                      planet: currentPlanet,
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}