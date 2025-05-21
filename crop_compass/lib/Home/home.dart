import 'package:crop_compass/Home/Weather.dart';
import 'package:crop_compass/Home/district.dart';


import 'package:flutter/material.dart';

class Home extends StatefulWidget {
  @override
  _HomeState createState() => _HomeState();
}

class _HomeState extends State<Home> {
  int _selectedIndex = 0;

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }
  
final List<Map<String, String>> crops = [
  {'name': 'ARIYALUR', 'image': 'assets/Districts/Ariyalur.jpg'},
  {'name': 'CHENNAI', 'image': 'assets/Districts/Chennai.jpg'},
  {'name': 'CHENGALPATTU', 'image': 'assets/Districts/Chengalpattu.jpg'},
  {'name': 'CUDDALORE', 'image': 'assets/Districts/Cuddalore.jpg'},
  {'name': 'DHARMAPURI', 'image': 'assets/Districts/Dharmapuri.jpg'},
  {'name': 'DINDIGUL', 'image': 'assets/Districts/Dindigul.jpg'},
  {'name': 'ERODE', 'image': 'assets/Districts/ERODE.jpg'},
  {'name': 'KALLAKURICHI', 'image': 'assets/Districts/Kallakurichi.jpg'},
  {'name': 'KANCHEEPURAM', 'image': 'assets/Districts/Kancheepuram.jpg'},
  {'name': 'KANYAKUMARI', 'image': 'assets/Districts/KANYAKUMARI.jpg'},
  {'name': 'KRISHNAGIRI', 'image': 'assets/Districts/Krishnagiri.jpg'},
  {'name': 'KARUR', 'image': 'assets/Districts/Karur.jpg'},
  {'name': 'MADURAI', 'image': 'assets/Districts/MADURAI.jpg'},
  {'name': 'MAYILADUTHURAI', 'image': 'assets/Districts/Mayiladuthurai.jpg'},
  {'name': 'NAMAKKAL', 'image': 'assets/Districts/Namakkal.jpg'},
  {'name': 'NAGAPATTINAM', 'image': 'assets/Districts/Nagapattinam.jpg'},
  {'name': 'NILGIRI', 'image': 'assets/Districts/Nilgiri.jpg'},
  {'name': 'PERAMBALUR', 'image': 'assets/Districts/Perambalur.jpg'},
  {'name': 'PUDUKOTTAI', 'image': 'assets/Districts/Pudukottai.jpg'},
  {'name': 'RAMNAD', 'image': 'assets/Districts/Ramanathapuram.jpg'},
  {'name': 'RANIPET', 'image': 'assets/Districts/Ranipet.jpg'},
  {'name': 'SALEM', 'image': 'assets/Districts/SALEM.jpg'},
  {'name': 'SIVAGANGAI', 'image': 'assets/Districts/Sivagangai.jpg'},
  {'name': 'TENKASI', 'image': 'assets/Districts/Tenkasi.jpg'},
  {'name': 'TIRRUPUR', 'image': 'assets/Districts/Tirrupur.jpg'},
  {'name': 'TANJAVUR', 'image': 'assets/Districts/TANJAVUR.jpg'},
  {'name': 'TIRUPATHUR', 'image': 'assets/Districts/Tirupathur.jpg'},
  {'name': 'TIRUNELVELI', 'image': 'assets/Districts/TIRUNELVELI.jpg'},
  {'name': 'TIRUVALLUR', 'image': 'assets/Districts/Thiruvallur.jpg'},
  {'name': 'TIRUVANNAMALAI', 'image': 'assets/Districts/Tiruvannamalai.jpg'},
  {'name': 'THENI', 'image': 'assets/Districts/Theni.jpg'},
  {'name': 'THOOTHUKUDI', 'image': 'assets/Districts/Thoothukudi.jpg'},
  {'name': 'TRICHY', 'image': 'assets/Districts/Trichirappalli.jpg'},
  {'name': 'VELLORE', 'image': 'assets/Districts/Vellore.jpg'},
  {'name': 'VIRUDHUNAGAR', 'image': 'assets/Districts/VIRUDHUNAGAR.jpg'},
  {'name': 'VILUPPURAM', 'image': 'assets/Districts/Viluppuram.jpg'},
];


  // Screens for bottom navigation
  List<Widget> _screens() => [
        _DistrictsGrid(crops: crops),
        WeatherScreen(), // Placeholder for the Weather screen
      ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: Colors.green[800],
        title: Text(
          'CROP CAMPUS',
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
        ),
      ),
      body: AnimatedSwitcher(
        duration: Duration(milliseconds: 300),
        child: _screens()[_selectedIndex],
      ),
      bottomNavigationBar: BottomNavigationBar(
        items: [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.cloud),
            label: 'Weather',
          ),
        ],
        currentIndex: _selectedIndex,
        selectedItemColor: Colors.green[800],
        unselectedItemColor: Colors.grey,
        onTap: _onItemTapped,
        backgroundColor: Colors.white,
        type: BottomNavigationBarType.fixed,
        selectedFontSize: 14,
        unselectedFontSize: 12,
      ),
    );
  }
}

// Separate widget for the districts grid with search functionality
class _DistrictsGrid extends StatefulWidget {
  final List<Map<String, String>> crops;

  const _DistrictsGrid({required this.crops});

  @override
  __DistrictsGridState createState() => __DistrictsGridState();
}

class __DistrictsGridState extends State<_DistrictsGrid> {
  List<Map<String, String>> filteredCrops = [];
  TextEditingController searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    filteredCrops = widget.crops;
    searchController.addListener(_onSearchChanged);
  }

  void _onSearchChanged() {
    setState(() {
      filteredCrops = widget.crops
          .where((crop) => crop['name']!
              .toLowerCase()
              .contains(searchController.text.toLowerCase()))
          .toList();
    });
  }

  @override
  void dispose() {
    searchController.removeListener(_onSearchChanged);
    searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: TextField(
            controller: searchController,
            decoration: InputDecoration(
              labelText: 'Search District',
              prefixIcon: Icon(Icons.search),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8.0),
              ),
            ),
          ),
        ),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: GridView.builder(
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: 0.9,
                crossAxisSpacing: 8.0,
                mainAxisSpacing: 8.0,
              ),
              itemCount: filteredCrops.length,
              itemBuilder: (context, index) {
                return GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => DistrictCropsPage(
                          selectedDistrict: filteredCrops[index]['name']!,
                        ),
                      ),
                    );
                  },
                  child: Card(
                    elevation: 3,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Expanded(
                          child: ClipRRect(
                            borderRadius: BorderRadius.vertical(
                              top: Radius.circular(10),
                            ),
                            child: Image.asset(
                              filteredCrops[index]['image']!,
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Center(
                            child: Text(
                              filteredCrops[index]['name']!,
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: Colors.green[800],
                                fontSize: 16,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ),
      ],
    );
  }
}
