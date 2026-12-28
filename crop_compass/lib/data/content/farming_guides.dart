import 'package:flutter/material.dart';

import '../models/academy.dart';

const farmingGuides = [
  FarmingGuide(
    title: 'Organic Compost Preparation',
    icon: Icons.recycling_rounded,
    color: Color(0xFF4CAF50),
    steps: [
      'Collect farm waste: crop residues, dried leaves, cow dung, and kitchen scraps.',
      'Choose a shady spot and dig a pit 3ft x 3ft x 3ft.',
      'Layer green (nitrogen-rich) and brown (carbon-rich) materials alternately.',
      'Add water to keep the pile moist like a wrung sponge.',
      'Turn the pile every 2 weeks to allow aeration.',
      'Compost is ready in 2-3 months when it turns dark brown and crumbly.',
      'Apply 2-3 tonnes per acre before sowing for best results.',
    ],
  ),
  FarmingGuide(
    title: 'Drip Irrigation Setup',
    icon: Icons.water_drop_rounded,
    color: Color(0xFF1E88E5),
    steps: [
      'Plan the layout: Measure your field and sketch the pipe network.',
      'Install the main water tank on an elevated platform (6-8 ft height).',
      'Connect the main pipe (PVC, 63mm) from the tank to the field.',
      'Lay sub-main pipes (40mm) along the crop rows.',
      'Attach lateral pipes (16mm) with drippers spaced as per crop needs.',
      'Install a filter unit to prevent clogging of drippers.',
      'Test the system, check for leaks, and adjust water flow rate.',
      'Benefits: Saves 40-60% water vs. flood irrigation, boosts yield.',
    ],
  ),
  FarmingGuide(
    title: 'Eco-Friendly Pest Control',
    icon: Icons.bug_report_rounded,
    color: Color(0xFFE65100),
    steps: [
      'Neem Spray: Mix 5ml neem oil + 1ml liquid soap in 1 litre water.',
      'Panchagavya: Ferment cow dung, urine, milk, curd, and ghee for 15 days.',
      'Yellow Sticky Traps: Hang yellow-coated cards to catch whiteflies.',
      'Companion Planting: Grow marigold alongside vegetables to repel aphids.',
      'Crop Rotation: Alternate crops seasonally to break pest life cycles.',
      'Biocontrol: Release Trichogramma wasps for stem borer control.',
      'Avoid chemical pesticides to protect soil health.',
    ],
  ),
  FarmingGuide(
    title: 'Soil Preparation Basics',
    icon: Icons.landscape_rounded,
    color: Color(0xFF795548),
    steps: [
      'Test your soil pH (ideal: 6.0-7.5 for most crops).',
      'Deep plough the field 3-4 weeks before sowing to aerate the soil.',
      'Break large clods using a cultivator or harrow.',
      'Apply organic manure (FYM or compost) at 5-8 tonnes per acre.',
      'Level the field for uniform water distribution.',
      'Form ridges and furrows or raised beds as per crop requirements.',
      'Apply basal dose of fertilizers based on soil test recommendations.',
    ],
  ),
  FarmingGuide(
    title: 'Crop Rotation Guide',
    icon: Icons.autorenew_rounded,
    color: Color(0xFF7B1FA2),
    steps: [
      'Never grow the same crop on the same soil for consecutive seasons.',
      'Follow legume crops (e.g., Green Gram) with cereal crops (e.g., Paddy).',
      'Legumes fix nitrogen in the soil, benefiting the next cereal crop.',
      'Alternate deep-rooted and shallow-rooted crops for soil health.',
      'Example: Paddy (Kharif) → Chickpea (Rabi) → Watermelon (Zaid).',
      'Crop rotation reduces pest/disease buildup naturally.',
      'Plan 3-year rotations for maximum soil fertility improvement.',
    ],
  ),
];
