import 'package:crop_compass/Home/Weather.dart';
import 'package:flutter/material.dart';

class DistrictCropsPage extends StatefulWidget {
  final String selectedDistrict;

  DistrictCropsPage({required this.selectedDistrict});

  @override
  _DistrictCropsPageState createState() => _DistrictCropsPageState();
}

class _DistrictCropsPageState extends State<DistrictCropsPage> {
  
  final List<Map<String, dynamic>> districts = [
    {
      "name": "Chennai",
      "seasons": [
        {
          "name": "Kharif",
          "crops": [
            {
              "name": "Rice",
              "soilType": "Alluvial",
              "growTime": "120 days",
              "costEstimation": "₹15,000 per acre",
              "description": "A staple food crop, rich in carbohydrates.",
              "image": "assets/crops/rice.jpg"
            },
            {
              "name": "Groundnut",
              "soilType": "Alluvial",
              "growTime": "90 days",
              "costEstimation": "₹12,000 per acre",
              "description": "A legume crop rich in oil and protein."
            }
          ]
        },
        {
          "name": "Rabi",
          "crops": [
            {
              "name": "Wheat",
              "soilType": "Alluvial",
              "growTime": "120 days",
              "costEstimation": "₹14,000 per acre",
              "description": "A staple cereal crop rich in carbohydrates."
            },
            {
              "name": "Chickpea",
              "soilType": "Alluvial",
              "growTime": "110 days",
              "costEstimation": "₹10,000 per acre",
              "description": "A protein-rich legume crop."
            }
          ]
        },
        {
          "name": "Zaid",
          "crops": [
            {
              "name": "Watermelon",
              "soilType": "Sandy loam",
              "growTime": "70 days",
              "costEstimation": "₹8,000 per acre",
              "description": "A summer fruit crop high in water content."
            },
            {
              "name": "Cucumber",
              "soilType": "Sandy loam",
              "growTime": "60 days",
              "costEstimation": "₹7,000 per acre",
              "description": "A refreshing summer vegetable crop."
            }
          ]
        }
      ]
    },
    {
      "name": "COIMBATORE",
      "image": "assets/Districts/Coimbatore.jpg",
      "seasons": [
        {
          "name": "Kharif",
          "crops": [
            {
              "name": "Maize",
              "soilType": "Loamy, Red",
              "growTime": "90 days",
              "costEstimation": "₹18,000 per acre",
              "description": "A versatile cereal grain."
            }
          ]
        },
        {
          "name": "Rabi",
          "crops": [
            {
              "name": "Sunflower",
              "soilType": "Loamy, Red",
              "growTime": "90 days",
              "costEstimation": "₹15,000 per acre",
              "description": "An oilseed crop with high yield potential."
            },
            {
              "name": "Sorghum",
              "soilType": "Loamy, Red",
              "growTime": "85 days",
              "costEstimation": "₹11,000 per acre",
              "description": "A drought-resistant cereal crop."
            }
          ]
        },
        {
          "name": "Zaid",
          "crops": [
            {
              "name": "Muskmelon",
              "soilType": "Sandy loam",
              "growTime": "60 days",
              "costEstimation": "₹9,000 per acre",
              "description": "A summer fruit crop."
            }
          ]
        }
      ]
    },
    {
      "name": "ERODE",
      "image": "assets/Districts/ERODE.jpg",
      "seasons": [
        {
          "name": "Kharif",
          "crops": [
            {
              "name": "Sugarcane",
              "soilType": "Red, Alluvial",
              "growTime": "12 months",
              "costEstimation": "₹25,000 per acre",
              "description": "A major cash crop for sugar production."
            }
          ]
        },
        {
          "name": "Rabi",
          "crops": [
            {
              "name": "Garlic",
              "soilType": "Red, Alluvial",
              "growTime": "150 days",
              "costEstimation": "₹22,000 per acre",
              "description": "A spice crop used in various cuisines."
            }
          ]
        },
        {
          "name": "Zaid",
          "crops": [
            {
              "name": "Bottle Gourd",
              "soilType": "Sandy loam",
              "growTime": "55 days",
              "costEstimation": "₹7,000 per acre",
              "description": "A summer vegetable crop."
            }
          ]
        }
      ]
    },
    {
      "name": "TIRUPUR",
      "image": "assets/Districts/Tirrupur.jpg",
      "seasons": [
        {
          "name": "Kharif",
          "crops": [
            {
              "name": "Cotton",
              "soilType": "Alluvial",
              "growTime": "150 days",
              "costEstimation": "₹20,000 per acre",
              "description": "A fiber crop used in textiles."
            }
          ]
        },
        {
          "name": "Rabi",
          "crops": [
            {
              "name": "Green Gram",
              "soilType": "Alluvial",
              "growTime": "65 days",
              "costEstimation": "₹10,000 per acre",
              "description": "A protein-rich legume used in various dishes."
            }
          ]
        },
        {
          "name": "Zaid",
          "crops": [
            {
              "name": "Pumpkin",
              "soilType": "Sandy loam",
              "growTime": "90 days",
              "costEstimation": "₹8,000 per acre",
              "description": "A summer vegetable with high nutritional value."
            }
          ]
        }
      ]
    },
    {
      "name": "MADURAI",
      "image": "assets/Districts/MADURAI.jpg",
      "seasons": [
        {
          "name": "Kharif",
          "crops": [
            {
              "name": "Chilli",
              "soilType": "Red, Sandy",
              "growTime": "120 days",
              "costEstimation": "₹20,000 per acre",
              "description": "A popular spice crop."
            }
          ]
        },
        {
          "name": "Rabi",
          "crops": [
            {
              "name": "Tomato",
              "soilType": "Red, Sandy",
              "growTime": "90 days",
              "costEstimation": "₹18,000 per acre",
              "description": "A vegetable widely used in cooking."
            },
            {
              "name": "Mustard",
              "soilType": "Red, Sandy",
              "growTime": "120 days",
              "costEstimation": "₹16,000 per acre",
              "description": "An oilseed crop used in culinary applications."
            }
          ]
        },
        {
          "name": "Zaid",
          "crops": [
            {
              "name": "Bitter Gourd",
              "soilType": "Sandy loam",
              "growTime": "60 days",
              "costEstimation": "₹9,000 per acre",
              "description":
                  "A summer vegetable known for its medicinal properties."
            }
          ]
        }
      ]
    },
    {
      "name": "TIRUNELVELI",
      "image": "assets/Districts/TIRUNELVELI.jpg",
      "seasons": [
        {
          "name": "Kharif",
          "crops": [
            {
              "name": "Cotton",
              "soilType": "Alluvial, Red",
              "growTime": "150 days",
              "costEstimation": "₹20,000 per acre",
              "description": "A fiber crop used in textiles."
            }
          ]
        },
        {
          "name": "Rabi",
          "crops": [
            {
              "name": "Green Gram",
              "soilType": "Alluvial, Red",
              "growTime": "65 days",
              "costEstimation": "₹10,000 per acre",
              "description": "A protein-rich legume used in various dishes."
            }
          ]
        },
        {
          "name": "Zaid",
          "crops": [
            {
              "name": "Pumpkin",
              "soilType": "Sandy loam",
              "growTime": "90 days",
              "costEstimation": "₹8,000 per acre",
              "description": "A summer vegetable with high nutritional value."
            }
          ]
        }
      ]
    },
    {
      "name": "TANJAVUR",
      "image": "assets/Districts/TANJAVUR.jpg",
      "seasons": [
        {
          "name": "Kharif",
          "crops": [
            {
              "name": "Rice",
              "soilType": "Alluvial",
              "growTime": "120 days",
              "costEstimation": "₹15,000 per acre",
              "description": "A staple food crop, rich in carbohydrates.",
              "image": "assets/crops/rice.jpg"
            }
          ]
        },
        {
          "name": "Rabi",
          "crops": [
            {
              "name": "Mustard",
              "soilType": "Alluvial",
              "growTime": "120 days",
              "costEstimation": "₹16,000 per acre",
              "description": "An oilseed crop used in culinary applications."
            }
          ]
        },
        {
          "name": "Zaid",
          "crops": [
            {
              "name": "Watermelon",
              "soilType": "Sandy loam",
              "growTime": "70 days",
              "costEstimation": "₹8,000 per acre",
              "description": "A summer fruit crop high in water content."
            }
          ]
        }
      ]
    },
    {
      "name": "SALEM",
      "image": "assets/Districts/SALEM.jpg",
      "seasons": [
        {
          "name": "Kharif",
          "crops": [
            {
              "name": "Sorghum",
              "soilType": "Red, Sandy",
              "growTime": "90 days",
              "costEstimation": "₹12,000 per acre",
              "description": "A drought-resistant cereal crop."
            }
          ]
        },
        {
          "name": "Rabi",
          "crops": [
            {
              "name": "Barley",
              "soilType": "Red, Sandy",
              "growTime": "120 days",
              "costEstimation": "₹14,000 per acre",
              "description": "A cereal grain used for food and fodder."
            }
          ]
        },
        {
          "name": "Zaid",
          "crops": [
            {
              "name": "Okra",
              "soilType": "Sandy loam",
              "growTime": "50 days",
              "costEstimation": "₹7,000 per acre",
              "description": "A summer vegetable rich in vitamins."
            }
          ]
        }
      ]
    },
    {
      "name": "VIRUDHUNAGAR",
      "image": "assets/Districts/VIRUDHUNAGAR.jpg",
      "seasons": [
        {
          "name": "Kharif",
          "crops": [
            {
              "name": "Pulses",
              "soilType": "Red, Sandy",
              "growTime": "80 days",
              "costEstimation": "₹9,000 per acre",
              "description": "Leguminous crops that enrich the soil."
            }
          ]
        },
        {
          "name": "Rabi",
          "crops": [
            {
              "name": "Wheat",
              "soilType": "Red, Sandy",
              "growTime": "120 days",
              "costEstimation": "₹14,000 per acre",
              "description": "A staple cereal crop."
            }
          ]
        },
        {
          "name": "Zaid",
          "crops": [
            {
              "name": "Bottle Gourd",
              "soilType": "Sandy loam",
              "growTime": "55 days",
              "costEstimation": "₹7,000 per acre",
              "description": "A summer vegetable with high nutritional value."
            }
          ]
        }
      ]
    },
    {
      "name": "KANYAKUMARI",
      "image": "assets/Districts/NAGERCOIL.jpg",
      "seasons": [
        {
          "name": "Kharif",
          "crops": [
            {
              "name": "Rubber",
              "soilType": "Clay, Sandy",
              "growTime": "5 years",
              "costEstimation": "₹50,000 per acre",
              "description": "A cash crop for rubber production."
            }
          ]
        },
        {
          "name": "Rabi",
          "crops": [
            {
              "name": "Cardamom",
              "soilType": "Sandy loam",
              "growTime": "2 years",
              "costEstimation": "₹70,000 per acre",
              "description": "A spice crop valued in international markets."
            }
          ]
        },
        {
          "name": "Zaid",
          "crops": [
            {
              "name": "Chillies",
              "soilType": "Sandy loam",
              "growTime": "120 days",
              "costEstimation": "₹20,000 per acre",
              "description": "A spice crop used extensively in cooking."
            }
          ]
        }
      ]
    },
    {
  "name": "RAMNAD",
  "seasons": [
    {
      "name": "Kharif",
      "crops": [
        {
          "name": "Millet",
          "soilType": "Sandy",
          "growTime": "100 days",
          "costEstimation": "₹6,000 per acre",
          "description": "A drought-resistant cereal crop well-suited for arid regions."
        },
        {
          "name": "Black Gram",
          "soilType": "Sandy loam",
          "growTime": "90 days",
          "costEstimation": "₹7,500 per acre",
          "description": "A pulse crop that enriches soil nitrogen levels."
        }
      ]
    },
    {
      "name": "Rabi",
      "crops": [
        {
          "name": "Coriander",
          "soilType": "Sandy loam",
          "growTime": "70 days",
          "costEstimation": "₹5,000 per acre",
          "description": "A herb grown for its aromatic leaves and seeds."
        },
        {
          "name": "Mustard",
          "soilType": "Loamy",
          "growTime": "90 days",
          "costEstimation": "₹8,000 per acre",
          "description": "An oilseed crop well-suited for dry climates."
        }
      ]
    },
    {
      "name": "Zaid",
      "crops": [
        {
          "name": "Sunflower",
          "soilType": "Sandy loam",
          "growTime": "80 days",
          "costEstimation": "₹9,000 per acre",
          "description": "An oilseed crop tolerant to high temperatures."
        },
        {
          "name": "Pumpkin",
          "soilType": "Sandy loam",
          "growTime": "75 days",
          "costEstimation": "₹6,500 per acre",
          "description": "A versatile vegetable crop high in fiber and nutrients."
        }
      ]
    }
  ]
},
{
  "name": "Tenkasi",
  "seasons": [
    {
      "name": "Kharif",
      "crops": [
        {
          "name": "Paddy",
          "soilType": "Clay loam",
          "growTime": "120 days",
          "costEstimation": "₹14,000 per acre",
          "description": "A staple crop in Tamil Nadu, well-suited to areas with moderate rainfall."
        },
        {
          "name": "Maize",
          "soilType": "Loamy",
          "growTime": "90 days",
          "costEstimation": "₹10,000 per acre",
          "description": "A versatile cereal crop grown for food, fodder, and industry."
        }
      ]
    },
    {
      "name": "Rabi",
      "crops": [
        {
          "name": "Chili",
          "soilType": "Sandy loam",
          "growTime": "120 days",
          "costEstimation": "₹15,000 per acre",
          "description": "A spice crop popular for its high yield and resilience in Tenkasi's climate."
        },
        {
          "name": "Sesame",
          "soilType": "Sandy loam",
          "growTime": "90 days",
          "costEstimation": "₹7,000 per acre",
          "description": "An oilseed crop well-suited for the dry climate and light soils of Tenkasi."
        }
      ]
    },
    {
      "name": "Zaid",
      "crops": [
        {
          "name": "Cucumber",
          "soilType": "Loamy",
          "growTime": "60 days",
          "costEstimation": "₹6,000 per acre",
          "description": "A quick-growing vegetable crop, ideal for the summer season."
        },
        {
          "name": "Bitter Gourd",
          "soilType": "Loamy",
          "growTime": "70 days",
          "costEstimation": "₹8,000 per acre",
          "description": "A summer vegetable crop known for its health benefits."
        }
      ]
    }
  ]
},
{
  "name": "Thoothukudi",
  "seasons": [
    {
      "name": "Kharif",
      "crops": [
        {
          "name": "Pearl Millet",
          "soilType": "Sandy loam",
          "growTime": "85 days",
          "costEstimation": "₹5,500 per acre",
          "description": "A drought-resistant cereal crop ideal for arid regions and low rainfall."
        },
        {
          "name": "Green Gram",
          "soilType": "Loamy",
          "growTime": "75 days",
          "costEstimation": "₹6,500 per acre",
          "description": "A pulse crop that enriches soil fertility and is resilient to dry conditions."
        }
      ]
    },
    {
      "name": "Rabi",
      "crops": [
        {
          "name": "Sorghum",
          "soilType": "Sandy loam",
          "growTime": "100 days",
          "costEstimation": "₹7,500 per acre",
          "description": "A versatile and drought-tolerant crop suitable for fodder and grain."
        },
        {
          "name": "Cotton",
          "soilType": "Loamy",
          "growTime": "180 days",
          "costEstimation": "₹12,000 per acre",
          "description": "A cash crop that performs well in semi-arid conditions and supports the local textile industry."
        }
      ]
    },
    {
      "name": "Zaid",
      "crops": [
        {
          "name": "Sesame",
          "soilType": "Sandy",
          "growTime": "85 days",
          "costEstimation": "₹7,000 per acre",
          "description": "An oilseed crop suitable for high temperatures and minimal water requirements."
        },
        {
          "name": "Watermelon",
          "soilType": "Sandy loam",
          "growTime": "70 days",
          "costEstimation": "₹8,500 per acre",
          "description": "A high-demand summer fruit crop that thrives in warm climates."
        }
      ]
    }
  ]
},
{
  "name": "Chennai",
  "seasons": [
    {
      "name": "Kharif",
      "crops": [
        {
          "name": "Paddy",
          "soilType": "Clay loam",
          "growTime": "120 days",
          "costEstimation": "₹16,000 per acre",
          "description": "A staple crop well-suited for areas with moderate rainfall, like the outskirts of Chennai."
        },
        {
          "name": "Groundnut",
          "soilType": "Sandy loam",
          "growTime": "90 days",
          "costEstimation": "₹12,000 per acre",
          "description": "A legume crop rich in oil and protein, grows well in Chennai's climate with proper irrigation."
        }
      ]
    },
    {
      "name": "Rabi",
      "crops": [
        {
          "name": "Chili",
          "soilType": "Sandy loam",
          "growTime": "100 days",
          "costEstimation": "₹18,000 per acre",
          "description": "A high-value spice crop that thrives in Chennai's post-monsoon season."
        },
        {
          "name": "Tomato",
          "soilType": "Loamy",
          "growTime": "90 days",
          "costEstimation": "₹15,000 per acre",
          "description": "A cash crop widely cultivated in Chennai's rural areas, well-suited for the dry season."
        }
      ]
    },
    {
      "name": "Zaid",
      "crops": [
        {
          "name": "Watermelon",
          "soilType": "Sandy loam",
          "growTime": "80 days",
          "costEstimation": "₹9,500 per acre",
          "description": "A heat-tolerant fruit crop popular for its high yield and demand in the summer."
        },
        {
          "name": "Cucumber",
          "soilType": "Loamy",
          "growTime": "60 days",
          "costEstimation": "₹7,000 per acre",
          "description": "A quick-growing vegetable crop suited for Chennai’s warm climate."
        }
      ]
    }
  ]
},
{
  "name": "Mayiladuthurai",
  "seasons": [
    {
      "name": "Kharif",
      "crops": [
        {
          "name": "Paddy",
          "soilType": "Clay loam",
          "growTime": "120 days",
          "costEstimation": "₹15,000 per acre",
          "description": "A staple crop requiring abundant water, ideal for areas with consistent monsoon rains."
        },
        {
          "name": "Black Gram",
          "soilType": "Loamy",
          "growTime": "90 days",
          "costEstimation": "₹6,000 per acre",
          "description": "A pulse crop that enriches soil with nitrogen and is suitable for moderate rainfall."
        }
      ]
    },
    {
      "name": "Rabi",
      "crops": [
        {
          "name": "Mustard",
          "soilType": "Sandy loam",
          "growTime": "90 days",
          "costEstimation": "₹8,000 per acre",
          "description": "An oilseed crop suited for the cooler months and lower water requirements."
        },
        {
          "name": "Sunflower",
          "soilType": "Loamy",
          "growTime": "110 days",
          "costEstimation": "₹10,000 per acre",
          "description": "A drought-resistant crop that performs well in well-drained soils, ideal for winter cultivation."
        }
      ]
    },
    {
      "name": "Zaid",
      "crops": [
        {
          "name": "Pumpkin",
          "soilType": "Sandy loam",
          "growTime": "80 days",
          "costEstimation": "₹7,500 per acre",
          "description": "A vegetable crop that grows well in warmer climates with moderate watering needs."
        },
        {
          "name": "Muskmelon",
          "soilType": "Sandy",
          "growTime": "70 days",
          "costEstimation": "₹8,000 per acre",
          "description": "A fruit crop suited for summer heat, requiring minimal water once established."
        }
      ]
    }
  ]
},
{
  "name": "Pudukottai",
  "seasons": [
    {
      "name": "Kharif",
      "crops": [
        {
          "name": "Pearl Millet",
          "soilType": "Sandy loam",
          "growTime": "85 days",
          "costEstimation": "₹5,000 per acre",
          "description": "A hardy cereal crop, resistant to drought, ideal for regions with low rainfall and higher temperatures."
        },
        {
          "name": "Green Gram",
          "soilType": "Loamy",
          "growTime": "75 days",
          "costEstimation": "₹6,500 per acre",
          "description": "A nitrogen-fixing pulse crop that enriches soil fertility and grows well under moderate rainfall."
        }
      ]
    },
    {
      "name": "Rabi",
      "crops": [
        {
          "name": "Sorghum",
          "soilType": "Sandy loam",
          "growTime": "100 days",
          "costEstimation": "₹7,000 per acre",
          "description": "A drought-tolerant crop used for both fodder and grain, suitable for cooler months with limited water."
        },
        {
          "name": "Cotton",
          "soilType": "Loamy",
          "growTime": "180 days",
          "costEstimation": "₹12,000 per acre",
          "description": "A valuable cash crop that thrives in semi-arid conditions, widely grown in Pudukottai's favorable climate."
        }
      ]
    },
    {
      "name": "Zaid",
      "crops": [
        {
          "name": "Sesame",
          "soilType": "Sandy",
          "growTime": "85 days",
          "costEstimation": "₹7,000 per acre",
          "description": "An oilseed crop that tolerates high temperatures and grows well with minimal water, perfect for summer."
        },
        {
          "name": "Watermelon",
          "soilType": "Sandy loam",
          "growTime": "70 days",
          "costEstimation": "₹8,500 per acre",
          "description": "A popular summer fruit crop that thrives in hot climates and provides a high yield."
        }
      ]
    }
  ]
},
{
  "name": "Perambalur",
  "seasons": [
    {
      "name": "Kharif",
      "crops": [
        {
          "name": "Maize",
          "soilType": "Loamy",
          "growTime": "110 days",
          "costEstimation": "₹9,000 per acre",
          "description": "A versatile cereal crop with high adaptability to Perambalur's soil and climate, ideal for areas with moderate rainfall."
        },
        {
          "name": "Cotton",
          "soilType": "Sandy loam",
          "growTime": "180 days",
          "costEstimation": "₹12,000 per acre",
          "description": "A cash crop that performs well in semi-arid regions, suitable for the Kharif season in Perambalur."
        }
      ]
    },
    {
      "name": "Rabi",
      "crops": [
        {
          "name": "Chickpea",
          "soilType": "Sandy loam",
          "growTime": "90 days",
          "costEstimation": "₹7,000 per acre",
          "description": "A drought-resistant legume crop that improves soil fertility, ideal for winter cultivation."
        },
        {
          "name": "Sunflower",
          "soilType": "Loamy",
          "growTime": "100 days",
          "costEstimation": "₹10,000 per acre",
          "description": "An oilseed crop that is well-suited for Perambalur’s dry winters, yielding high-quality oil."
        }
      ]
    },
    {
      "name": "Zaid",
      "crops": [
        {
          "name": "Watermelon",
          "soilType": "Sandy loam",
          "growTime": "75 days",
          "costEstimation": "₹8,500 per acre",
          "description": "A summer fruit crop that thrives in Perambalur’s hot weather, providing a good return for farmers."
        },
        {
          "name": "Pumpkin",
          "soilType": "Loamy",
          "growTime": "80 days",
          "costEstimation": "₹7,000 per acre",
          "description": "A warm-season vegetable that requires minimal care and yields well in loamy soil."
        }
      ]
    }
  ]
},
{
  "name": "Nagapattinam",
  "seasons": [
    {
      "name": "Kharif",
      "crops": [
        {
          "name": "Paddy",
          "soilType": "Clay",
          "growTime": "120 days",
          "costEstimation": "₹16,000 per acre",
          "description": "A water-intensive staple crop, ideal for Nagapattinam’s coastal climate with abundant monsoon rains."
        },
        {
          "name": "Sugarcane",
          "soilType": "Clay loam",
          "growTime": "360 days",
          "costEstimation": "₹25,000 per acre",
          "description": "A cash crop that grows well with high water availability, widely cultivated in the Kharif season."
        }
      ]
    },
    {
      "name": "Rabi",
      "crops": [
        {
          "name": "Black Gram",
          "soilType": "Loamy",
          "growTime": "90 days",
          "costEstimation": "₹6,500 per acre",
          "description": "A legume crop that enriches soil fertility, performs well in post-monsoon conditions."
        },
        {
          "name": "Sesame",
          "soilType": "Sandy loam",
          "growTime": "85 days",
          "costEstimation": "₹7,500 per acre",
          "description": "An oilseed crop that grows well in Nagapattinam’s slightly cooler and drier winter months."
        }
      ]
    },
    {
      "name": "Zaid",
      "crops": [
        {
          "name": "Green Gram",
          "soilType": "Loamy",
          "growTime": "70 days",
          "costEstimation": "₹6,000 per acre",
          "description": "A quick-growing pulse crop that thrives with minimal water, ideal for summer."
        },
        {
          "name": "Cucumber",
          "soilType": "Sandy loam",
          "growTime": "60 days",
          "costEstimation": "₹7,000 per acre",
          "description": "A fast-growing summer vegetable popular for its demand and suitability in warm climates."
        }
      ]
    }
  ]
},
{
  "name": "Ariyalur",
  "seasons": [
    {
      "name": "Kharif",
      "crops": [
        {
          "name": "Cotton",
          "soilType": "Sandy loam",
          "growTime": "180 days",
          "costEstimation": "₹12,000 per acre",
          "description": "A hardy cash crop well-suited for Ariyalur's semi-arid conditions, providing a good yield in the Kharif season."
        },
        {
          "name": "Maize",
          "soilType": "Loamy",
          "growTime": "100 days",
          "costEstimation": "₹9,500 per acre",
          "description": "A versatile cereal crop that adapts well to Ariyalur’s soil, growing best with moderate rainfall."
        }
      ]
    },
    {
      "name": "Rabi",
      "crops": [
        {
          "name": "Chickpea",
          "soilType": "Sandy loam",
          "growTime": "90 days",
          "costEstimation": "₹7,200 per acre",
          "description": "A drought-resistant legume that adds nitrogen to the soil and requires minimal water, ideal for the winter season."
        },
        {
          "name": "Sunflower",
          "soilType": "Loamy",
          "growTime": "95 days",
          "costEstimation": "₹9,000 per acre",
          "description": "An oilseed crop with high adaptability to dry winters, providing good quality oil and yield."
        }
      ]
    },
    {
      "name": "Zaid",
      "crops": [
        {
          "name": "Watermelon",
          "soilType": "Sandy loam",
          "growTime": "75 days",
          "costEstimation": "₹8,000 per acre",
          "description": "A summer fruit crop that thrives in warm temperatures and generates high profits in the local market."
        },
        {
          "name": "Muskmelon",
          "soilType": "Sandy",
          "growTime": "70 days",
          "costEstimation": "₹8,200 per acre",
          "description": "A warm-weather fruit crop that grows well in sandy soil, ideal for hot and dry summer conditions."
        }
      ]
    }
  ]
},
{
  "name": "TRICHY",
  "seasons": [
    {
      "name": "Kharif",
      "crops": [
        {
          "name": "Paddy",
          "soilType": "Clay loam",
          "growTime": "120 days",
          "costEstimation": "₹15,500 per acre",
          "description": "A staple crop requiring significant water, suitable for Trichirappalli's rainy season."
        },
        {
          "name": "Sugarcane",
          "soilType": "Clay loam",
          "growTime": "360 days",
          "costEstimation": "₹24,000 per acre",
          "description": "A high-water-requirement cash crop widely grown in the Kharif season, providing steady income for farmers."
        }
      ]
    },
    {
      "name": "Rabi",
      "crops": [
        {
          "name": "Black Gram",
          "soilType": "Loamy",
          "growTime": "90 days",
          "costEstimation": "₹6,800 per acre",
          "description": "A legume that improves soil fertility, thriving in post-monsoon soil conditions with moderate water needs."
        },
        {
          "name": "Mustard",
          "soilType": "Sandy loam",
          "growTime": "85 days",
          "costEstimation": "₹8,000 per acre",
          "description": "An oilseed crop that performs well in the dry winter months, requiring minimal water."
        }
      ]
    },
    {
      "name": "Zaid",
      "crops": [
        {
          "name": "Green Gram",
          "soilType": "Loamy",
          "growTime": "70 days",
          "costEstimation": "₹6,200 per acre",
          "description": "A short-duration pulse crop that grows well with minimal water, suitable for the summer season."
        },
        {
          "name": "Pumpkin",
          "soilType": "Sandy loam",
          "growTime": "80 days",
          "costEstimation": "₹7,300 per acre",
          "description": "A summer vegetable crop that performs well in hot weather and sandy soil."
        }
      ]
    }
  ]
},
{
  "name": "Theni",
  "seasons": [
    {
      "name": "Kharif",
      "crops": [
        {
          "name": "Paddy",
          "soilType": "Clay loam",
          "growTime": "120 days",
          "costEstimation": "₹15,000 per acre",
          "description": "A water-intensive staple crop suitable for the monsoon season, especially in areas near water sources."
        },
        {
          "name": "Banana",
          "soilType": "Loamy",
          "growTime": "300 days",
          "costEstimation": "₹30,000 per acre",
          "description": "A perennial crop ideal for Theni's warm climate, providing a steady income due to high demand."
        }
      ]
    },
    {
      "name": "Rabi",
      "crops": [
        {
          "name": "Tomato",
          "soilType": "Loamy",
          "growTime": "90 days",
          "costEstimation": "₹7,500 per acre",
          "description": "A widely grown vegetable crop that performs well during the cooler winter months with moderate water needs."
        },
        {
          "name": "Carrot",
          "soilType": "Sandy loam",
          "growTime": "90 days",
          "costEstimation": "₹8,000 per acre",
          "description": "A winter vegetable that yields high returns and grows best in Theni’s favorable climate."
        }
      ]
    },
    {
      "name": "Zaid",
      "crops": [
        {
          "name": "Watermelon",
          "soilType": "Sandy loam",
          "growTime": "75 days",
          "costEstimation": "₹8,500 per acre",
          "description": "A summer fruit crop ideal for warm temperatures, providing a high yield in a short duration."
        },
        {
          "name": "Chili",
          "soilType": "Loamy",
          "growTime": "100 days",
          "costEstimation": "₹9,000 per acre",
          "description": "A summer spice crop well-suited to hot weather, providing good profit margins."
        }
      ]
    }
  ]
},
{
  "name": "Sivagangai",
  "seasons": [
    {
      "name": "Kharif",
      "crops": [
        {
          "name": "Pearl Millet",
          "soilType": "Sandy loam",
          "growTime": "85 days",
          "costEstimation": "₹5,000 per acre",
          "description": "A drought-resistant cereal crop ideal for areas with low rainfall, providing a staple food source."
        },
        {
          "name": "Green Gram",
          "soilType": "Loamy",
          "growTime": "75 days",
          "costEstimation": "₹6,500 per acre",
          "description": "A legume crop that enriches soil fertility and performs well under moderate rainfall."
        }
      ]
    },
    {
      "name": "Rabi",
      "crops": [
        {
          "name": "Groundnut",
          "soilType": "Sandy loam",
          "growTime": "120 days",
          "costEstimation": "₹8,000 per acre",
          "description": "An oilseed crop that performs well in dry winter conditions, providing good yields."
        },
        {
          "name": "Sorghum",
          "soilType": "Loamy",
          "growTime": "100 days",
          "costEstimation": "₹7,000 per acre",
          "description": "A drought-tolerant grain crop that is ideal for fodder and grain, well-suited to Sivagangai's climate."
        }
      ]
    },
    {
      "name": "Zaid",
      "crops": [
        {
          "name": "Sesame",
          "soilType": "Sandy",
          "growTime": "85 days",
          "costEstimation": "₹7,500 per acre",
          "description": "An oilseed crop that tolerates high temperatures, perfect for hot and dry summer conditions."
        },
        {
          "name": "Pumpkin",
          "soilType": "Sandy loam",
          "growTime": "80 days",
          "costEstimation": "₹7,200 per acre",
          "description": "A summer vegetable that grows well with minimal care and provides high returns."
        }
      ]
    }
  ]
},
{
  "name": "Dindigul",
  "seasons": [
    {
      "name": "Kharif",
      "crops": [
        {
          "name": "Paddy",
          "soilType": "Clay loam",
          "growTime": "120 days",
          "costEstimation": "₹15,000 per acre",
          "description": "A high-yielding staple crop that requires abundant water, ideal for Dindigul’s Kharif season with monsoon rains."
        },
        {
          "name": "Banana",
          "soilType": "Loamy",
          "growTime": "300 days",
          "costEstimation": "₹30,000 per acre",
          "description": "A popular and high-profit fruit crop that performs well in Dindigul’s warm climate, with consistent demand in markets."
        }
      ]
    },
    {
      "name": "Rabi",
      "crops": [
        {
          "name": "Tomato",
          "soilType": "Loamy",
          "growTime": "90 days",
          "costEstimation": "₹7,500 per acre",
          "description": "A high-demand vegetable crop that provides a quick turnover, ideal for cooler winter months."
        },
        {
          "name": "Carrot",
          "soilType": "Sandy loam",
          "growTime": "90 days",
          "costEstimation": "₹8,500 per acre",
          "description": "A profitable winter vegetable crop suitable for Dindigul's winter, yielding high returns due to market demand."
        }
      ]
    },
    {
      "name": "Zaid",
      "crops": [
        {
          "name": "Watermelon",
          "soilType": "Sandy loam",
          "growTime": "75 days",
          "costEstimation": "₹8,500 per acre",
          "description": "A high-profit summer fruit crop well-suited to hot weather, yielding excellent returns in a short growing period."
        },
        {
          "name": "Chili",
          "soilType": "Loamy",
          "growTime": "100 days",
          "costEstimation": "₹9,500 per acre",
          "description": "A profitable spice crop with stable market demand, thriving in Dindigul’s summer conditions."
        }
      ]
    }
  ]
},
{
  "name": "Cuddalore",
  "seasons": [
    {
      "name": "Kharif",
      "crops": [
        {
          "name": "Sugarcane",
          "soilType": "Clay loam",
          "growTime": "360 days",
          "costEstimation": "₹24,000 per acre",
          "description": "A high-profit cash crop that thrives with high water availability, providing a steady income for farmers."
        },
        {
          "name": "Paddy",
          "soilType": "Clay",
          "growTime": "120 days",
          "costEstimation": "₹16,000 per acre",
          "description": "A profitable staple crop with high yield potential, ideal for areas with abundant monsoon rainfall."
        }
      ]
    },
    {
      "name": "Rabi",
      "crops": [
        {
          "name": "Black Gram",
          "soilType": "Loamy",
          "growTime": "90 days",
          "costEstimation": "₹6,800 per acre",
          "description": "A legume crop that improves soil fertility and has high demand, yielding good profits in winter."
        },
        {
          "name": "Sesame",
          "soilType": "Sandy loam",
          "growTime": "85 days",
          "costEstimation": "₹7,500 per acre",
          "description": "An oilseed crop suitable for dry winter months, with stable market prices and profitable returns."
        }
      ]
    },
    {
      "name": "Zaid",
      "crops": [
        {
          "name": "Green Gram",
          "soilType": "Loamy",
          "growTime": "70 days",
          "costEstimation": "₹6,200 per acre",
          "description": "A quick-growing pulse crop, perfect for Cuddalore’s summer season, with high demand in local markets."
        },
        {
          "name": "Cucumber",
          "soilType": "Sandy loam",
          "growTime": "60 days",
          "costEstimation": "₹7,500 per acre",
          "description": "A fast-growing vegetable crop that yields high profits in summer, meeting the demand for fresh produce."
        }
      ]
    }
  ]
},
{
  "name": "Dharmapuri",
  "seasons": [
    {
      "name": "Kharif",
      "crops": [
        {
          "name": "Millet (Bajra)",
          "soilType": "Sandy loam",
          "growTime": "85 days",
          "costEstimation": "₹5,200 per acre",
          "description": "A drought-resistant grain crop that thrives in low rainfall areas, offering good returns due to its high local demand."
        },
        {
          "name": "Groundnut",
          "soilType": "Red sandy",
          "growTime": "120 days",
          "costEstimation": "₹8,000 per acre",
          "description": "An oilseed crop with high market demand, suitable for Dharmapuri's climate and ideal for Kharif season."
        }
      ]
    },
    {
      "name": "Rabi",
      "crops": [
        {
          "name": "Turmeric",
          "soilType": "Loamy",
          "growTime": "250 days",
          "costEstimation": "₹20,000 per acre",
          "description": "A high-value spice crop that yields substantial profits, particularly in Dharmapuri’s winter season with proper water management."
        },
        {
          "name": "Sunflower",
          "soilType": "Loamy",
          "growTime": "90 days",
          "costEstimation": "₹9,000 per acre",
          "description": "An oilseed crop that adapts well to dry winters, producing a profitable harvest with significant demand for its oil."
        }
      ]
    },
    {
      "name": "Zaid",
      "crops": [
        {
          "name": "Watermelon",
          "soilType": "Sandy loam",
          "growTime": "75 days",
          "costEstimation": "₹8,500 per acre",
          "description": "A summer fruit crop that is highly profitable and thrives in Dharmapuri's hot and dry climate."
        },
        {
          "name": "Chili",
          "soilType": "Loamy",
          "growTime": "100 days",
          "costEstimation": "₹10,000 per acre",
          "description": "A high-demand spice crop that performs well in warm weather, providing a steady income from summer harvests."
        }
      ]
    }
  ]
},
{
  "name": "Kallakurichi",
  "seasons": [
    {
      "name": "Kharif",
      "crops": [
        {
          "name": "Sugarcane",
          "soilType": "Clay loam",
          "growTime": "360 days",
          "costEstimation": "₹25,000 per acre",
          "description": "A high-yield cash crop that performs well in Kallakurichi’s monsoon season, with high profitability and market demand."
        },
        {
          "name": "Paddy",
          "soilType": "Clay",
          "growTime": "120 days",
          "costEstimation": "₹16,000 per acre",
          "description": "A staple crop with high yield potential, ideal for Kallakurichi’s Kharif season due to abundant water availability."
        }
      ]
    },
    {
      "name": "Rabi",
      "crops": [
        {
          "name": "Sesame",
          "soilType": "Sandy loam",
          "growTime": "85 days",
          "costEstimation": "₹7,500 per acre",
          "description": "An oilseed crop with stable demand and profitability, ideal for Kallakurichi’s dry winter conditions."
        },
        {
          "name": "Horse Gram",
          "soilType": "Loamy",
          "growTime": "70 days",
          "costEstimation": "₹5,000 per acre",
          "description": "A drought-tolerant pulse crop that enriches soil fertility, highly suited to post-monsoon conditions."
        }
      ]
    },
    {
      "name": "Zaid",
      "crops": [
        {
          "name": "Green Gram",
          "soilType": "Loamy",
          "growTime": "70 days",
          "costEstimation": "₹6,500 per acre",
          "description": "A quick-growing pulse crop that is profitable in summer with moderate water needs."
        },
        {
          "name": "Cucumber",
          "soilType": "Sandy loam",
          "growTime": "60 days",
          "costEstimation": "₹7,800 per acre",
          "description": "A high-profit summer vegetable crop with high market demand, thriving in warm weather."
        }
      ]
    }
  ]
},
{
  "name": "Kancheepuram",
  "seasons": [
    {
      "name": "Kharif",
      "crops": [
        {
          "name": "Paddy",
          "soilType": "Clay",
          "growTime": "120 days",
          "costEstimation": "₹15,500 per acre",
          "description": "A water-intensive staple crop with high yield potential, well-suited to Kancheepuram’s monsoon season with good rainfall."
        },
        {
          "name": "Banana",
          "soilType": "Loamy",
          "growTime": "300 days",
          "costEstimation": "₹45,000 per acre",
          "description": "A profitable fruit crop with steady demand, thriving in warm and humid conditions and well-suited for Kharif planting."
        }
      ]
    },
    {
      "name": "Rabi",
      "crops": [
        {
          "name": "Brinjal (Eggplant)",
          "soilType": "Sandy loam",
          "growTime": "90 days",
          "costEstimation": "₹10,000 per acre",
          "description": "A popular vegetable with high market demand, yielding good profits during the winter season."
        },
        {
          "name": "Groundnut",
          "soilType": "Loamy",
          "growTime": "120 days",
          "costEstimation": "₹8,000 per acre",
          "description": "An oilseed crop that performs well in winter with moderate water needs, offering profitable yields."
        }
      ]
    },
    {
      "name": "Zaid",
      "crops": [
        {
          "name": "Watermelon",
          "soilType": "Sandy loam",
          "growTime": "75 days",
          "costEstimation": "₹8,500 per acre",
          "description": "A highly profitable summer fruit crop that thrives in hot conditions, ideal for Kancheepuram’s climate."
        },
        {
          "name": "Bitter Gourd",
          "soilType": "Loamy",
          "growTime": "70 days",
          "costEstimation": "₹7,000 per acre",
          "description": "A summer vegetable with high demand, offering good returns and well-suited to the warm Zaid season."
        }
      ]
    }
  ]
},
{
  "name": "Krishnagiri",
  "seasons": [
    {
      "name": "Kharif",
      "crops": [
        {
          "name": "Ragi (Finger Millet)",
          "soilType": "Red sandy loam",
          "growTime": "100 days",
          "costEstimation": "₹5,500 per acre",
          "description": "A staple grain crop with high nutritional value, drought-resistant and suitable for moderate rainfall conditions."
        },
        {
          "name": "Tomato",
          "soilType": "Loamy",
          "growTime": "75 days",
          "costEstimation": "₹12,000 per acre",
          "description": "A high-profit vegetable crop with continuous market demand, thriving in Kharif’s mild climate and moderate rainfall."
        }
      ]
    },
    {
      "name": "Rabi",
      "crops": [
        {
          "name": "Carrot",
          "soilType": "Loamy",
          "growTime": "90 days",
          "costEstimation": "₹10,500 per acre",
          "description": "A root vegetable with high demand in winter, yielding good profits and suitable for Krishnagiri’s cool winter season."
        },
        {
          "name": "Sunflower",
          "soilType": "Loamy",
          "growTime": "90 days",
          "costEstimation": "₹9,000 per acre",
          "description": "An oilseed crop that performs well in dry winter months, offering profitable returns with minimal water needs."
        }
      ]
    },
    {
      "name": "Zaid",
      "crops": [
        {
          "name": "Green Chilli",
          "soilType": "Loamy",
          "growTime": "75 days",
          "costEstimation": "₹10,000 per acre",
          "description": "A summer crop with consistent demand and high profitability, thriving in warm weather conditions."
        },
        {
          "name": "Okra (Lady’s Finger)",
          "soilType": "Sandy loam",
          "growTime": "60 days",
          "costEstimation": "₹7,500 per acre",
          "description": "A fast-growing summer vegetable with high local demand, well-suited for Krishnagiri’s summer climate."
        }
      ]
    }
  ]
},
{
  "name": "Ranipet",
  "seasons": [
    {
      "name": "Kharif",
      "crops": [
        {
          "name": "Paddy",
          "soilType": "Clay",
          "growTime": "120 days",
          "costEstimation": "₹15,000 per acre",
          "description": "A high-yield staple crop suitable for monsoon season, with good profitability and market demand in Ranipet."
        },
        {
          "name": "Maize",
          "soilType": "Loamy",
          "growTime": "100 days",
          "costEstimation": "₹10,000 per acre",
          "description": "A versatile cereal crop with steady demand, well-suited to Kharif’s moderate rainfall, yielding high profits."
        }
      ]
    },
    {
      "name": "Rabi",
      "crops": [
        {
          "name": "Chickpea",
          "soilType": "Sandy loam",
          "growTime": "110 days",
          "costEstimation": "₹7,500 per acre",
          "description": "A legume crop that enhances soil fertility, offering good yields and stable market prices during winter."
        },
        {
          "name": "Mustard",
          "soilType": "Loamy",
          "growTime": "90 days",
          "costEstimation": "₹8,500 per acre",
          "description": "An oilseed crop ideal for cooler temperatures and dry conditions, providing profitable returns."
        }
      ]
    },
    {
      "name": "Zaid",
      "crops": [
        {
          "name": "Bottle Gourd",
          "soilType": "Loamy",
          "growTime": "65 days",
          "costEstimation": "₹6,800 per acre",
          "description": "A summer vegetable crop with high demand, well-suited for Ranipet’s warm Zaid season."
        },
        {
          "name": "Sweet Corn",
          "soilType": "Sandy loam",
          "growTime": "75 days",
          "costEstimation": "₹7,500 per acre",
          "description": "A profitable summer crop with high market demand, thriving in hot conditions with minimal water needs."
        }
      ]
    }
  ]
},
{
  "name": "Namakkal",
  "seasons": [
    {
      "name": "Kharif",
      "crops": [
        {
          "name": "Ragi (Finger Millet)",
          "soilType": "Red sandy loam",
          "growTime": "100 days",
          "costEstimation": "₹5,500 per acre",
          "description": "A highly nutritious and drought-resistant grain, ideal for Namakkal’s moderate rainfall during Kharif."
        },
        {
          "name": "Cotton",
          "soilType": "Loamy",
          "growTime": "150 days",
          "costEstimation": "₹12,000 per acre",
          "description": "A fiber crop with high profitability, performing well with the Kharif rainfall and yielding good returns."
        }
      ]
    },
    {
      "name": "Rabi",
      "crops": [
        {
          "name": "Coriander",
          "soilType": "Loamy",
          "growTime": "60 days",
          "costEstimation": "₹6,500 per acre",
          "description": "An herb with high demand, well-suited to Namakkal’s cool winter season, providing profitable returns."
        },
        {
          "name": "Sunflower",
          "soilType": "Sandy loam",
          "growTime": "90 days",
          "costEstimation": "₹9,000 per acre",
          "description": "An oilseed crop with good profitability, ideal for dry winter conditions and low water needs."
        }
      ]
    },
    {
      "name": "Zaid",
      "crops": [
        {
          "name": "Cucumber",
          "soilType": "Sandy loam",
          "growTime": "60 days",
          "costEstimation": "₹7,800 per acre",
          "description": "A high-yield summer vegetable crop with high market demand, well-suited for Namakkal’s warm weather."
        },
        {
          "name": "Green Gram",
          "soilType": "Loamy",
          "growTime": "70 days",
          "costEstimation": "₹6,200 per acre",
          "description": "A short-duration pulse crop that yields well in summer, suitable for the Zaid season."
        }
      ]
    }
  ]
},
{
  "name": "Vellore",
  "seasons": [
    {
      "name": "Kharif",
      "crops": [
        {
          "name": "Paddy",
          "soilType": "Clay",
          "growTime": "120 days",
          "costEstimation": "₹15,000 per acre",
          "description": "A water-intensive staple crop with high yield potential, well-suited to Vellore’s monsoon season with good rainfall."
        },
        {
          "name": "Maize",
          "soilType": "Loamy",
          "growTime": "100 days",
          "costEstimation": "₹10,000 per acre",
          "description": "A versatile and profitable cereal crop, suitable for Vellore’s Kharif season, offering high yields with moderate rainfall."
        }
      ]
    },
    {
      "name": "Rabi",
      "crops": [
        {
          "name": "Groundnut",
          "soilType": "Sandy loam",
          "growTime": "120 days",
          "costEstimation": "₹9,000 per acre",
          "description": "An oilseed crop ideal for the dry winter conditions in Vellore, providing good profits with moderate water requirements."
        },
        {
          "name": "Sunflower",
          "soilType": "Loamy",
          "growTime": "90 days",
          "costEstimation": "₹9,500 per acre",
          "description": "A profitable oilseed crop that thrives in dry winter conditions, with stable market prices and good returns."
        }
      ]
    },
    {
      "name": "Zaid",
      "crops": [
        {
          "name": "Watermelon",
          "soilType": "Sandy loam",
          "growTime": "75 days",
          "costEstimation": "₹8,500 per acre",
          "description": "A highly profitable summer fruit crop that thrives in warm weather, ideal for Vellore’s hot climate."
        },
        {
          "name": "Bottle Gourd",
          "soilType": "Loamy",
          "growTime": "70 days",
          "costEstimation": "₹7,000 per acre",
          "description": "A fast-growing vegetable crop that does well in the summer heat, offering good returns with minimal care."
        }
      ]
    }
  ]
},
{
  "name": "Tiruvallur",
  "seasons": [
    {
      "name": "Kharif",
      "crops": [
        {
          "name": "Paddy",
          "soilType": "Clay",
          "growTime": "120 days",
          "costEstimation": "₹15,500 per acre",
          "description": "A staple crop suited for Thiruvallur’s monsoon season, requiring ample water for optimal growth and high yield."
        },
        {
          "name": "Maize",
          "soilType": "Loamy",
          "growTime": "100 days",
          "costEstimation": "₹10,200 per acre",
          "description": "A profitable cereal crop that performs well with moderate rainfall, suitable for Thiruvallur’s Kharif season."
        }
      ]
    },
    {
      "name": "Rabi",
      "crops": [
        {
          "name": "Chickpea",
          "soilType": "Sandy loam",
          "growTime": "90 days",
          "costEstimation": "₹7,500 per acre",
          "description": "A legume crop ideal for the dry Rabi season, enhancing soil fertility and providing good returns."
        },
        {
          "name": "Mustard",
          "soilType": "Loamy",
          "growTime": "85 days",
          "costEstimation": "₹8,000 per acre",
          "description": "An oilseed crop that does well in winter, requiring minimal water, and has steady demand and profitability."
        }
      ]
    },
    {
      "name": "Zaid",
      "crops": [
        {
          "name": "Green Gram",
          "soilType": "Loamy",
          "growTime": "70 days",
          "costEstimation": "₹6,300 per acre",
          "description": "A quick-growing pulse crop, well-suited to Thiruvallur’s summer season, with high market demand and profitability."
        },
        {
          "name": "Bitter Gourd",
          "soilType": "Sandy loam",
          "growTime": "60 days",
          "costEstimation": "₹7,500 per acre",
          "description": "A high-demand summer vegetable crop that grows well in warm weather, providing good yields and returns."
        }
      ]
    }
  ]
},
{
  "name": "Thiruvarur",
  "seasons": [
    {
      "name": "Kharif",
      "crops": [
        {
          "name": "Paddy",
          "soilType": "Clay",
          "growTime": "120 days",
          "costEstimation": "₹16,000 per acre",
          "description": "A staple crop essential to Thiruvarur’s agriculture, benefiting from monsoon rains and providing high yields."
        },
        {
          "name": "Sugarcane",
          "soilType": "Clay loam",
          "growTime": "360 days",
          "costEstimation": "₹25,000 per acre",
          "description": "A high-profit crop that grows well in Thiruvarur’s monsoon season, with steady demand and good income."
        }
      ]
    },
    {
      "name": "Rabi",
      "crops": [
        {
          "name": "Black Gram",
          "soilType": "Loamy",
          "growTime": "90 days",
          "costEstimation": "₹7,000 per acre",
          "description": "A legume crop that enhances soil fertility and performs well in the winter season, yielding profitable returns."
        },
        {
          "name": "Sesame",
          "soilType": "Sandy loam",
          "growTime": "85 days",
          "costEstimation": "₹7,500 per acre",
          "description": "An oilseed crop suitable for the dry winter months, with good profitability and steady market demand."
        }
      ]
    },
    {
      "name": "Zaid",
      "crops": [
        {
          "name": "Watermelon",
          "soilType": "Sandy loam",
          "growTime": "75 days",
          "costEstimation": "₹8,500 per acre",
          "description": "A profitable summer fruit crop ideal for Thiruvarur’s hot climate, meeting high market demand."
        },
        {
          "name": "Cucumber",
          "soilType": "Loamy",
          "growTime": "60 days",
          "costEstimation": "₹7,500 per acre",
          "description": "A fast-growing vegetable crop that performs well in warm weather and provides high profits in summer."
        }
      ]
    }
  ]
},
{
  "name": "Nilgiri",
  "seasons": [
    {
      "name": "Kharif",
      "crops": [
        {
          "name": "Tea",
          "soilType": "Well-drained acidic soil",
          "growTime": "3-5 years to mature (continuous harvest)",
          "costEstimation": "₹50,000 per acre (initial setup)",
          "description": "A high-value crop ideally suited to Nilgiri’s cool climate, offering consistent yields once established and high market demand."
        },
        {
          "name": "Potato",
          "soilType": "Loamy, well-drained",
          "growTime": "90 days",
          "costEstimation": "₹15,000 per acre",
          "description": "A root vegetable that thrives in cool conditions, providing high yields and significant profits due to its staple status in markets."
        }
      ]
    },
    {
      "name": "Rabi",
      "crops": [
        {
          "name": "Carrot",
          "soilType": "Loamy, rich in organic matter",
          "growTime": "75 days",
          "costEstimation": "₹12,000 per acre",
          "description": "A root vegetable with high demand, offering high yields in Nilgiri’s cool climate, especially suitable for winter cultivation."
        },
        {
          "name": "Broccoli",
          "soilType": "Well-drained loamy soil",
          "growTime": "85 days",
          "costEstimation": "₹20,000 per acre",
          "description": "A high-value vegetable crop, favored by cooler temperatures, with strong demand in urban markets."
        }
      ]
    },
    {
      "name": "Zaid",
      "crops": [
        {
          "name": "Strawberry",
          "soilType": "Well-drained, slightly acidic soil",
          "growTime": "75-90 days",
          "costEstimation": "₹35,000 per acre",
          "description": "A profitable fruit crop that grows well in cool climates, with high demand in fresh and processed markets."
        },
        {
          "name": "Cabbage",
          "soilType": "Loamy soil, rich in nutrients",
          "growTime": "90 days",
          "costEstimation": "₹10,000 per acre",
          "description": "A leafy vegetable suited for cooler temperatures, providing steady yields and reliable market demand."
        }
      ]
    }
  ]
},
{
  "name": "Tirupathur",
  "seasons": [
    {
      "name": "Kharif",
      "crops": [
        {
          "name": "Maize (Corn)",
          "soilType": "Loamy",
          "growTime": "100 days",
          "costEstimation": "₹10,000 per acre",
          "description": "A versatile and profitable cereal crop that performs well in Kharif season, offering high yields with moderate water."
        },
        {
          "name": "Turmeric",
          "soilType": "Sandy loam",
          "growTime": "210 days",
          "costEstimation": "₹20,000 per acre",
          "description": "A high-demand spice crop with significant profitability, ideal for Tirupathur's monsoon season with good rainfall."
        }
      ]
    },
    {
      "name": "Rabi",
      "crops": [
        {
          "name": "Horse Gram",
          "soilType": "Loamy",
          "growTime": "70 days",
          "costEstimation": "₹5,500 per acre",
          "description": "A hardy legume crop that enriches soil fertility and is suitable for Tirupathur’s dry winter climate."
        },
        {
          "name": "Groundnut",
          "soilType": "Sandy loam",
          "growTime": "120 days",
          "costEstimation": "₹9,000 per acre",
          "description": "An oilseed crop ideal for dry winter conditions, offering good returns and stable market demand."
        }
      ]
    },
    {
      "name": "Zaid",
      "crops": [
        {
          "name": "Bitter Gourd",
          "soilType": "Loamy",
          "growTime": "70 days",
          "costEstimation": "₹7,200 per acre",
          "description": "A high-demand vegetable crop that thrives in warm weather, providing good returns for the summer season."
        },
        {
          "name": "Watermelon",
          "soilType": "Sandy loam",
          "growTime": "75 days",
          "costEstimation": "₹8,500 per acre",
          "description": "A popular summer fruit crop with high profitability, suitable for Tirupathur’s warm and dry summer."
        }
      ]
    }
  ]
},
{
  "name": "Viluppuram",
  "seasons": [
    {
      "name": "Kharif",
      "crops": [
        {
          "name": "Cotton",
          "soilType": "Loamy",
          "growTime": "180 days",
          "costEstimation": "₹20,000 per acre",
          "description": "A profitable cash crop with high demand, suitable for Kharif season in Viluppuram due to its resilience and good rainfall requirements."
        },
        {
          "name": "Sugarcane",
          "soilType": "Clay loam",
          "growTime": "360 days",
          "costEstimation": "₹24,000 per acre",
          "description": "A high-profit cash crop with stable demand, ideal for Viluppuram’s well-watered areas during the monsoon."
        }
      ]
    },
    {
      "name": "Rabi",
      "crops": [
        {
          "name": "Black Gram",
          "soilType": "Loamy",
          "growTime": "90 days",
          "costEstimation": "₹6,800 per acre",
          "description": "A legume crop that improves soil fertility and provides good yields in the winter season with moderate water."
        },
        {
          "name": "Chickpea",
          "soilType": "Sandy loam",
          "growTime": "100 days",
          "costEstimation": "₹7,500 per acre",
          "description": "An essential pulse crop that grows well in winter with minimal water, offering stable market demand and profitability."
        }
      ]
    },
    {
      "name": "Zaid",
      "crops": [
        {
          "name": "Green Gram",
          "soilType": "Loamy",
          "growTime": "70 days",
          "costEstimation": "₹6,200 per acre",
          "description": "A high-demand summer pulse crop that grows quickly and is suited for the warm summer in Viluppuram."
        },
        {
          "name": "Pumpkin",
          "soilType": "Sandy loam",
          "growTime": "80 days",
          "costEstimation": "₹7,300 per acre",
          "description": "A profitable summer vegetable crop, ideal for hot weather and sandy loam soil in Viluppuram."
        }
      ]
    }
  ]
},
{
  "name": "Chengalpattu",
  "seasons": [
    {
      "name": "Kharif",
      "crops": [
        {
          "name": "Banana",
          "soilType": "Loamy",
          "growTime": "300 days",
          "costEstimation": "₹45,000 per acre",
          "description": "A profitable fruit crop with consistent market demand, thriving in Chengalpattu’s warm and humid monsoon season."
        },
        {
          "name": "Turmeric",
          "soilType": "Sandy loam",
          "growTime": "210 days",
          "costEstimation": "₹20,000 per acre",
          "description": "A high-value spice crop, well-suited to the Kharif season with moderate rainfall and high profit potential."
        }
      ]
    },
    {
      "name": "Rabi",
      "crops": [
        {
          "name": "Chickpea",
          "soilType": "Loamy",
          "growTime": "100 days",
          "costEstimation": "₹7,500 per acre",
          "description": "A pulse crop ideal for winter, with high demand and good profitability, suited to Chengalpattu's mild winter conditions."
        },
        {
          "name": "Brinjal (Eggplant)",
          "soilType": "Sandy loam",
          "growTime": "90 days",
          "costEstimation": "₹10,000 per acre",
          "description": "A vegetable crop with steady demand, offering good yields during the winter season."
        }
      ]
    },
    {
      "name": "Zaid",
      "crops": [
        {
          "name": "Cucumber",
          "soilType": "Loamy",
          "growTime": "60 days",
          "costEstimation": "₹7,500 per acre",
          "description": "A high-profit vegetable crop for summer, thriving in warm conditions and ideal for Chengalpattu’s Zaid season."
        },
        {
          "name": "Watermelon",
          "soilType": "Sandy loam",
          "growTime": "75 days",
          "costEstimation": "₹8,500 per acre",
          "description": "A summer fruit crop with high demand, suitable for Chengalpattu’s hot and dry summer."
        }
      ]
    }
  ]
},
{
  "name": "Karur",
  "seasons": [
    {
      "name": "Kharif",
      "crops": [
        {
          "name": "Sunflower",
          "soilType": "Loamy",
          "growTime": "90 days",
          "costEstimation": "₹9,000 per acre",
          "description": "A profitable oilseed crop suitable for the monsoon season with moderate water needs and steady demand."
        },
        {
          "name": "Cotton",
          "soilType": "Sandy loam",
          "growTime": "160 days",
          "costEstimation": "₹20,000 per acre",
          "description": "A high-value cash crop with strong market demand, performing well in Karur’s warm monsoon season."
        }
      ]
    },
    {
      "name": "Rabi",
      "crops": [
        {
          "name": "Sorghum",
          "soilType": "Loamy",
          "growTime": "100 days",
          "costEstimation": "₹7,500 per acre",
          "description": "A drought-resistant cereal crop ideal for winter, providing good returns with minimal water."
        },
        {
          "name": "Mustard",
          "soilType": "Sandy loam",
          "growTime": "85 days",
          "costEstimation": "₹8,000 per acre",
          "description": "An oilseed crop suitable for winter months, with high demand and moderate water requirements."
        }
      ]
    },
    {
      "name": "Zaid",
      "crops": [
        {
          "name": "Pumpkin",
          "soilType": "Loamy",
          "growTime": "80 days",
          "costEstimation": "₹7,200 per acre",
          "description": "A profitable vegetable crop for summer with high demand, well-suited to Karur’s warm climate."
        },
        {
          "name": "Bitter Gourd",
          "soilType": "Sandy loam",
          "growTime": "70 days",
          "costEstimation": "₹7,500 per acre",
          "description": "A summer vegetable crop with steady market demand, ideal for Karur's warm, dry season."
        }
      ]
    }
  ]
},
{
  "name": "Tiruvannamalai",
  "seasons": [
    {
      "name": "Kharif",
      "crops": [
        {
          "name": "Pearl Millet",
          "soilType": "Sandy loam",
          "growTime": "85 days",
          "costEstimation": "₹5,500 per acre",
          "description": "A drought-tolerant cereal crop, ideal for Tiruvannamalai’s Kharif season, with high yield potential in low rainfall conditions."
        },
        {
          "name": "Castor",
          "soilType": "Loamy",
          "growTime": "180 days",
          "costEstimation": "₹12,000 per acre",
          "description": "An oilseed crop well-suited to semi-arid climates, providing good profits and performing well in monsoon season."
        }
      ]
    },
    {
      "name": "Rabi",
      "crops": [
        {
          "name": "Chickpea",
          "soilType": "Loamy",
          "growTime": "100 days",
          "costEstimation": "₹7,000 per acre",
          "description": "A profitable pulse crop that grows well in winter, with low water needs and high market demand."
        },
        {
          "name": "Onion",
          "soilType": "Sandy loam",
          "growTime": "90 days",
          "costEstimation": "₹12,500 per acre",
          "description": "A high-value vegetable crop for winter, offering good returns due to strong market demand."
        }
      ]
    },
    {
      "name": "Zaid",
      "crops": [
        {
          "name": "Watermelon",
          "soilType": "Sandy loam",
          "growTime": "75 days",
          "costEstimation": "₹8,500 per acre",
          "description": "A profitable summer fruit crop suited to Tiruvannamalai’s hot season, with high demand in the summer months."
        },
        {
          "name": "Bottle Gourd",
          "soilType": "Loamy",
          "growTime": "70 days",
          "costEstimation": "₹7,000 per acre",
          "description": "A summer vegetable with high demand, offering good returns and requiring minimal care in hot conditions."
        }
      ]
    }
  ]
}



















  ];
  String? selectedSeason;

 @override
Widget build(BuildContext context) {
  // Find the district data based on the selected district
  final districtData = districts.firstWhere(
    (district) =>
        district['name'].toUpperCase() == widget.selectedDistrict.toUpperCase(),
    orElse: () => {},
  );

  return Scaffold(
    appBar: AppBar(
      title: Text(
        '${districtData['name'] ?? widget.selectedDistrict} Crops',
        style: TextStyle(
          fontWeight: FontWeight.bold,
          color: Colors.white,
          fontSize: 20.0,
        ),
      ),
      backgroundColor: Colors.green[800],
      elevation: 4,
      shadowColor: Colors.green[200],
      actions: [
        IconButton(
          icon: Icon(Icons.cloud, color: Colors.white),
          onPressed: () {
            // Navigate to district map with weather data
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => WeatherScreen(),
              ),
            );
          },
        ),
      ],
    ),
    body: Center(
      child: districtData.isNotEmpty
          ? Column(
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
                ),
                Expanded(
                  child: ListView.builder(
                    itemCount: districtData['seasons'].length,
                    padding: EdgeInsets.symmetric(vertical: 10.0, horizontal: 14.0),
                    itemBuilder: (context, seasonIndex) {
                      final season = districtData['seasons'][seasonIndex];
                      return Card(
                        elevation: 4,
                        margin: EdgeInsets.symmetric(vertical: 10.0),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12.0),
                        ),
                        color: _getSeasonColor(season['name']),
                        child: ExpansionTile(
                          backgroundColor: Colors.transparent,
                          leading: Icon(Icons.calendar_month, color: Colors.green[700]),
                          title: Text(
                            season['name'],
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: Colors.green[900],
                              fontSize: 19.0,
                            ),
                          ),
                          children: season['crops'].map<Widget>((crop) {
                            return Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 10.0),
                              child: Card(
                                margin: EdgeInsets.symmetric(vertical: 6.0),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(8.0),
                                ),
                                child: ExpansionTile(
                                  leading: Icon(Icons.agriculture, color: Colors.brown[600]),
                                  title: Text(
                                    crop['name'],
                                    style: TextStyle(
                                      fontWeight: FontWeight.w600,
                                      color: Colors.brown[700],
                                      fontSize: 17.0,
                                    ),
                                  ),
                                  children: [
                                    _buildCropInfoTile(Icons.description, 'Description', crop['description']),
                                    _buildCropInfoTile(Icons.landscape, 'Soil Type', crop['soilType']),
                                    _buildCropInfoTile(Icons.access_time, 'Grow Time', crop['growTime']),
                                    _buildCropInfoTile(Icons.attach_money, 'Cost Estimation', crop['costEstimation']),
                                  ],
                                ),
                              ),
                            );
                          }).toList(),
                        ),
                      );
                    },
                  ),
                ),
              ],
            )
          : Center(
              child: Text(
                'No data available for this district.',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.grey[700],
                ),
              ),
            ),
    ),
  );
}

// Helper method to get the season color based on the season name
Color _getSeasonColor(String seasonName) {
  if (seasonName == "Kharif") {
    return const Color.fromARGB(255, 181, 255, 187);  // Kharif season - green color
  } else if (seasonName == "Rabi") {
    return const Color.fromARGB(255, 127, 202, 255);  // Rabi season - blue color
  } else if (seasonName == "Zaid") {
    return const Color.fromARGB(255, 252, 193, 90);  // Zaid season - orange color
  } else {
    return Colors.grey[200] ?? Colors.grey;  // Default color if no match
  }
}


// Helper method to build crop information tiles
Widget _buildCropInfoTile(IconData icon, String title, String value) {
  return ListTile(
    leading: Icon(icon, color: Colors.green[700]),
    title: Text(
      '$title: $value',
      style: TextStyle(fontWeight: FontWeight.w500),
    ),
  );
}
}