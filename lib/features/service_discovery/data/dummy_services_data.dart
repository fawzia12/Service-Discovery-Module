import 'package:flutter/material.dart';

import '../models/home_service.dart';
import '../models/service_category.dart';
import '../models/service_package.dart';

/// Local dummy catalog directly aligned with Chill Ghar's Figma screens.
abstract final class DummyServicesData {
  static const List<ServiceCategory> categories = [
    ServiceCategory(
      id: 'cleaning',
      name: 'Cleaning',
      icon: Icons.auto_awesome_outlined,
    ),
    ServiceCategory(
      id: 'kitchen',
      name: 'Kitchen',
      icon: Icons.restaurant_outlined,
    ),
    ServiceCategory(
      id: 'laundry',
      name: 'Laundry',
      icon: Icons.local_laundry_service_outlined,
    ),
    ServiceCategory(
      id: 'ironing',
      name: 'Ironing',
      icon: Icons.checkroom_outlined,
    ),
    ServiceCategory(
      id: 'car_wash',
      name: 'Car wash',
      icon: Icons.directions_car_outlined,
    ),
    ServiceCategory(
      id: 'bike_wash',
      name: 'Bike wash',
      icon: Icons.two_wheeler_outlined,
    ),
    ServiceCategory(
      id: 'beauty',
      name: 'Beauty',
      icon: Icons.content_cut_outlined,
    ),
  ];

  static const List<HomeService> services = [
    HomeService(
      id: 'home-cleaning',
      categoryId: 'cleaning',
      categoryLabel: 'Cleaning',
      name: 'Home cleaning',
      shortDescription: 'Complete room, floor, and surface cleaning at flat rates.',
      fullDescription:
          'Trained and CNIC-verified Chill Ghar professionals bring eco-friendly supplies and vacuum equipment for spotless rooms, kitchens, and living spaces.',
      rating: 4.8,
      reviewCount: 2450,
      duration: '2 to 4 hrs',
      locationLabel: 'Your home',
      icon: Icons.cleaning_services_outlined,
      accentIcon: Icons.auto_awesome_outlined,
      isPopular: true,
      isRecommended: true,
      packages: [
        ServicePackage(
          id: 'home-cleaning-basic',
          tier: PackageTier.basic,
          name: 'Standard cleaning',
          featuresSummary: 'Dusting, sweeping, mopping, trash removal',
          price: 1200,
          includedItems: [
            'Dry dusting of furniture, shelves & ceiling fans',
            'Full sweeping, wet mopping & trash bag disposal',
            'Base price for up to 2 BHK, extra rooms +Rs 500',
          ],
        ),
        ServicePackage(
          id: 'home-cleaning-standard',
          tier: PackageTier.standard,
          name: 'Deep cleaning',
          featuresSummary: 'Kitchen, bathrooms, floor scrub, sanitization',
          price: 2500,
          includedItems: [
            'Trained professionals bring eco-friendly cleaning supplies & vacuum',
            'Kitchen, bathrooms & floor scrubbing with sanitization',
            'Free rework within 24 hours if you are not satisfied',
          ],
        ),
        ServicePackage(
          id: 'home-cleaning-premium',
          tier: PackageTier.premium,
          name: 'Full house sanitize',
          featuresSummary: 'Deep clean + disinfection & sofa shampoo',
          price: 5800,
          includedItems: [
            'Complete deep clean + hospital-grade surface disinfection',
            'Dry-foam sofa, mattress & curtain vacuum shampooing',
            '2-person dedicated crew + 24-hour free rework guarantee',
          ],
        ),
      ],
    ),
    HomeService(
      id: 'car-wash',
      categoryId: 'car_wash',
      categoryLabel: 'Car wash',
      name: 'Car wash at home',
      shortDescription: 'Foam wash, interior vacuum, and detailing in your driveway.',
      fullDescription:
          'Save a trip to the service station. Our doorstep car care partner brings water, foam tools, and microfiber kits directly to your driveway.',
      rating: 4.8,
      reviewCount: 1240,
      duration: '45 to 90 min',
      locationLabel: 'Your driveway',
      icon: Icons.directions_car_outlined,
      accentIcon: Icons.local_car_wash_outlined,
      isPopular: true,
      isRecommended: false,
      packages: [
        ServicePackage(
          id: 'car-wash-basic',
          tier: PackageTier.basic,
          name: 'Exterior wash',
          featuresSummary: 'Foam wash, rinse, tyre shine',
          price: 900,
          includedItems: [
            'High-pressure snow foam wash & microfiber dry',
            'Wheel rim scrub & long-lasting tyre dressing',
            'Flat price for sedans and hatchbacks, SUV +Rs 300',
          ],
        ),
        ServicePackage(
          id: 'car-wash-standard',
          tier: PackageTier.standard,
          name: 'Exterior + interior',
          featuresSummary: 'Plus vacuum, dashboard, mats, glass',
          price: 1600,
          includedItems: [
            'Partner brings water, foam and all tools',
            'Full interior vacuum, dashboard polish & floor mat wash',
            'Free redo within 24 hours if you are not happy',
          ],
        ),
        ServicePackage(
          id: 'car-wash-premium',
          tier: PackageTier.premium,
          name: 'Full detailing',
          featuresSummary: 'Deep interior, polish, wax finish',
          price: 4500,
          includedItems: [
            'Deep seat & carpet stain extraction + AC vent sanitizing',
            'Machine paint rub-polish & protective carnauba wax coat',
            'Engine bay wipe-down + 24-hour satisfaction guarantee',
          ],
        ),
      ],
    ),
    HomeService(
      id: 'beauty-salon',
      categoryId: 'beauty',
      categoryLabel: 'Beauty',
      name: 'Beauty & salon at home',
      shortDescription: 'Certified women beauticians with sterile salon-grade kits.',
      fullDescription:
          'Enjoy hygienic grooming, hydra-facials, mani-pedi, and spa treatments in the comfort of your home with sealed disposable supplies.',
      rating: 4.6,
      reviewCount: 1480,
      duration: '45 to 90 min',
      locationLabel: 'Your doorstep',
      icon: Icons.spa_outlined,
      accentIcon: Icons.content_cut_outlined,
      isPopular: true,
      isRecommended: true,
      packages: [
        ServicePackage(
          id: 'beauty-basic',
          tier: PackageTier.basic,
          name: 'Basic Beauty Care',
          featuresSummary: 'Basic grooming and everyday beauty care',
          price: 1199,
          includedItems: [
            'Eyebrow & upper-lip threading + gentle face cleanup',
            'Single-use sealed sheets, towels & sanitized tools',
            'Certified female beautician arrives at your doorstep',
          ],
        ),
        ServicePackage(
          id: 'beauty-standard',
          tier: PackageTier.standard,
          name: 'Hydra-facial & mani-pedi',
          featuresSummary:
              'Skin brightening facial, vacuum hydration, cuticle care & hand-foot massage',
          price: 2499,
          includedItems: [
            'Certified beautician brings sterile kits, sealed disposables & LED lamp',
            '100% genuine dermatologist-tested, salon-grade organic products',
            'Full manicure, pedicure & relaxing hand-foot massage',
          ],
        ),
        ServicePackage(
          id: 'beauty-premium',
          tier: PackageTier.premium,
          name: 'Complete bridal & wellness spa',
          featuresSummary:
              'Luxury gold facial, aromatherapy massage, full body polish & hair spa',
          price: 4499,
          includedItems: [
            '24K gold radiance facial + full-body brightening polish',
            '60-min aromatherapy relaxation massage & nourishing hair spa',
            'Premium sealed single-use bridal kit & senior artist',
          ],
        ),
      ],
    ),
    HomeService(
      id: 'kitchen-cleaning',
      categoryId: 'kitchen',
      categoryLabel: 'Kitchen',
      name: 'Kitchen cleaning at home',
      shortDescription: 'Degreasing for countertops, chimney, cabinets, and stove.',
      fullDescription:
          'Deep kitchen sanitization targeting stubborn oil stains, cabinet exteriors, tiles, sinks, and everyday kitchen appliances.',
      rating: 4.5,
      reviewCount: 1500,
      duration: '4 to 6 hrs',
      locationLabel: 'Your kitchen',
      icon: Icons.restaurant_outlined,
      accentIcon: Icons.kitchen_outlined,
      isPopular: false,
      isRecommended: true,
      packages: [
        ServicePackage(
          id: 'kitchen-basic',
          tier: PackageTier.basic,
          name: 'Basic Kitchen Cleaning',
          featuresSummary: 'Countertops, sink and stovetop cleaning',
          price: 999,
          includedItems: [
            'Kitchen countertops, backsplash & shelf wipe-down',
            'Sink, faucet descaling & stovetop burner degreasing',
            'Food-safe eco-friendly cleaning sprays included',
          ],
        ),
        ServicePackage(
          id: 'kitchen-standard',
          tier: PackageTier.standard,
          name: 'Deep Kitchen Cleaning',
          featuresSummary: 'Cabinets, appliances, tiles and grease removal',
          price: 1899,
          includedItems: [
            'Cabinet exteriors, wall tiles & exhaust hood degreasing',
            'Microwave, fridge exterior & stovetop deep stain removal',
            'Sink sanitization & floor scrubbing included',
          ],
        ),
        ServicePackage(
          id: 'kitchen-premium',
          tier: PackageTier.premium,
          name: 'Full Kitchen Cleaning',
          featuresSummary:
              'Complete kitchen deep cleaning, including all surfaces and appliances',
          price: 2999,
          includedItems: [
            'Inside & outside cleaning of all cabinets, drawers & pantry',
            'Deep chimney filter soak, oven & refrigerator interior clean',
            'Anti-bacterial drain treatment + 24-hour free rework',
          ],
        ),
      ],
    ),
    HomeService(
      id: 'laundry-service',
      categoryId: 'laundry',
      categoryLabel: 'Laundry',
      name: 'Laundry service at home',
      shortDescription: 'Color-sorted wash, soft drying, and crisp doorstep return.',
      fullDescription:
          'Hassle-free garment care with fabric-safe detergents, careful sorting by color, hygienic drying, and neat folding or pressing.',
      rating: 4.5,
      reviewCount: 999,
      duration: '24 to 48 hrs',
      locationLabel: 'Pickup & delivery',
      icon: Icons.local_laundry_service_outlined,
      accentIcon: Icons.dry_cleaning_outlined,
      isPopular: true,
      isRecommended: false,
      packages: [
        ServicePackage(
          id: 'laundry-basic',
          tier: PackageTier.basic,
          name: 'Wash & Fold',
          featuresSummary: 'Washing, drying and neatly folding clothes',
          price: 499,
          includedItems: [
            'Clothes sorting by color and fabric (up to 5 kg load)',
            'Quality gentle detergent wash & hygienic tumble drying',
            'Neatly folded & packed for doorstep delivery',
          ],
        ),
        ServicePackage(
          id: 'laundry-standard',
          tier: PackageTier.standard,
          name: 'Wash & Iron',
          featuresSummary: 'Washing, drying, ironing and folding clothes',
          price: 799,
          includedItems: [
            'Color-safe wash & fabric conditioner treatment (up to 6 kg)',
            'Crisp steam pressing for shirts, kurtas & trousers',
            'Free doorstep pickup & 24–48 hr return delivery',
          ],
        ),
        ServicePackage(
          id: 'laundry-premium',
          tier: PackageTier.premium,
          name: 'Premium Laundry Care',
          featuresSummary:
              'Complete laundry care for everyday and delicate clothes',
          price: 1299,
          includedItems: [
            'Up to 10 kg load including delicates, linens & light stains',
            'Pre-wash stain removal + steam finish on hangers',
            'Priority express turnaround & protective garment bags',
          ],
        ),
      ],
    ),
    HomeService(
      id: 'ironing-steam',
      categoryId: 'ironing',
      categoryLabel: 'Ironing',
      name: 'Ironing & steam press at home',
      shortDescription: 'Wrinkle-free steam press with hanger packaging in 24 hrs.',
      fullDescription:
          'Commercial-grade steam ironing tailored for everyday wear, formal shirts, suits, and delicate ethnic outfits with protective garment covers.',
      rating: 4.6,
      reviewCount: 1120,
      duration: '24 hrs',
      locationLabel: 'Doorstep pickup',
      icon: Icons.iron_outlined,
      accentIcon: Icons.checkroom_outlined,
      isPopular: false,
      isRecommended: true,
      packages: [
        ServicePackage(
          id: 'ironing-basic',
          tier: PackageTier.basic,
          name: 'Everyday steam press',
          featuresSummary:
              'T-shirts, shirts, trousers & daily wear (up to 10 pcs)',
          price: 399,
          includedItems: [
            'Temperature-controlled steam press for up to 10 garments',
            'Crisp crease setting for shirts & cotton trousers',
            'Neatly folded in moisture-free packaging',
          ],
        ),
        ServicePackage(
          id: 'ironing-standard',
          tier: PackageTier.standard,
          name: 'Premium crisp press',
          featuresSummary:
              'Suits, formal shirts, dresses, heavy cotton & hanger packaging',
          price: 699,
          includedItems: [
            'Commercial grade steam irons safe for all delicate fabrics',
            'Free wrinkle-free hanger packaging & garment covers',
            'Free doorstep pickup & delivery within 24 hours',
          ],
        ),
        ServicePackage(
          id: 'ironing-premium',
          tier: PackageTier.premium,
          name: 'Bulk wardrobe press',
          featuresSummary:
              'Up to 25 items including bedsheets, curtains & ethnic wear',
          price: 1568,
          includedItems: [
            'Up to 25 pieces including embroidered suits, bedsheets & curtains',
            'Fabric-specific steam finishing with zero shine marks',
            'Dedicated hanger rack delivery + priority 24-hr slot',
          ],
        ),
      ],
    ),
    HomeService(
      id: 'bike-wash',
      categoryId: 'bike_wash',
      categoryLabel: 'Bike wash',
      name: 'Bike wash at home',
      shortDescription: 'Foam bath, chain degreasing, and protective body polish.',
      fullDescription:
          'On-site motorcycle wash and detailing with foam cannon, chain cleaning and lubrication, and zero-scratch microfiber finish.',
      rating: 4.7,
      reviewCount: 860,
      duration: '30 to 45 min',
      locationLabel: 'Your driveway',
      icon: Icons.two_wheeler_outlined,
      accentIcon: Icons.build_circle_outlined,
      isPopular: false,
      isRecommended: false,
      packages: [
        ServicePackage(
          id: 'bike-basic',
          tier: PackageTier.basic,
          name: 'Quick foam wash',
          featuresSummary: 'Pressure rinse, foam bath, tyre shine',
          price: 488,
          includedItems: [
            'Snow-foam wash & mud-guard pressure rinse',
            'Microfiber towel dry & tyre sidewall shine',
            'Partner brings portable water & wash kit',
          ],
        ),
        ServicePackage(
          id: 'bike-standard',
          tier: PackageTier.standard,
          name: 'Deep wash & degrease',
          featuresSummary: 'Chain clean, engine degrease, foam wash & polish',
          price: 789,
          includedItems: [
            'Partner brings water tank, foam cannon and tools',
            'Chain cleaning & lubrication included for geared bikes',
            'Free touch-up redo within 24 hours if not satisfied',
          ],
        ),
        ServicePackage(
          id: 'bike-premium',
          tier: PackageTier.premium,
          name: 'Premium Bike Detailing',
          featuresSummary:
              'Deep cleaning, body polish and complete bike care',
          price: 1499,
          includedItems: [
            'Full engine & chrome rust-spot polishing + chain lube',
            'Fuel tank & fairing UV wax coating for lasting gloss',
            'Matte/gloss seat conditioning + 24-hour satisfaction redo',
          ],
        ),
      ],
    ),
    HomeService(
      id: 'bathroom-cleaning',
      categoryId: 'cleaning',
      categoryLabel: 'Cleaning',
      name: 'Bathroom cleaning',
      shortDescription: 'Tile descaling, mirror shine, and deep germ removal.',
      fullDescription:
          'Focused bathroom deep scrub covering floor tiles, washbasins, shower glass, faucets, and sanitary fixtures with hospital-grade disinfectants.',
      rating: 4.7,
      reviewCount: 1340,
      duration: '1.5 to 2 hrs',
      locationLabel: 'Your home',
      icon: Icons.bathtub_outlined,
      accentIcon: Icons.clean_hands_outlined,
      isPopular: false,
      isRecommended: true,
      packages: [
        ServicePackage(
          id: 'bath-basic',
          tier: PackageTier.basic,
          name: 'Single bathroom clean',
          featuresSummary: '1 bathroom scrub, tiles, basin & sanitization',
          price: 950,
          includedItems: [
            '1 bathroom floor & wall tile scrubbing',
            'Washbasin, mirror & toilet fixture sanitization',
            'Partner brings non-acidic tile-safe disinfectants',
          ],
        ),
        ServicePackage(
          id: 'bath-standard',
          tier: PackageTier.standard,
          name: '2 bathrooms combo',
          featuresSummary: '2 bathrooms deep scrub, mirror & drain clean',
          price: 1700,
          includedItems: [
            'Hard-water stain and limescale removal for 2 bathrooms',
            'Shower glass descaling, faucet polish & drain clean',
            'Free touch-up within 24 hours if needed',
          ],
        ),
        ServicePackage(
          id: 'bath-premium',
          tier: PackageTier.premium,
          name: 'Full home bathrooms',
          featuresSummary: 'Up to 4 bathrooms + exhaust & glass descaling',
          price: 3200,
          includedItems: [
            'Complete deep scrub for up to 4 bathrooms',
            'Exhaust fan dust removal, grout brightening & glass polish',
            'Hospital-grade odor-neutralizing sanitization',
          ],
        ),
      ],
    ),
    HomeService(
      id: 'mehndi-art',
      categoryId: 'beauty',
      categoryLabel: 'Beauty',
      name: 'Mehndi & festive care',
      shortDescription: 'Organic mehndi artistry at home for Eid, parties & weddings.',
      fullDescription:
          'Experienced women mehndi artists visit your home using chemical-free organic henna cones for minimal, festive, or bridal designs.',
      rating: 4.9,
      reviewCount: 740,
      duration: '1 to 2 hrs',
      locationLabel: 'Your doorstep',
      icon: Icons.brush_outlined,
      accentIcon: Icons.auto_awesome_outlined,
      isPopular: false,
      isRecommended: false,
      packages: [
        ServicePackage(
          id: 'mehndi-basic',
          tier: PackageTier.basic,
          name: 'Minimalist hand mehndi',
          featuresSummary: 'Front-hand Arabic patterns for both hands',
          price: 850,
          includedItems: [
            '100% natural, skin-safe organic henna cones',
            'Modern minimalist or Arabic trails on both front hands',
            'Aftercare oil balm tip for richer dark stain',
          ],
        ),
        ServicePackage(
          id: 'mehndi-standard',
          tier: PackageTier.standard,
          name: 'Festive front & back',
          featuresSummary: 'Detailed Eid or party designs for hands & wrists',
          price: 1650,
          includedItems: [
            'Front & back coverage up to mid-forearm on both hands',
            'Choice of traditional, floral, or mandala patterns',
            'Verified female artist visits your home on time',
          ],
        ),
        ServicePackage(
          id: 'mehndi-premium',
          tier: PackageTier.premium,
          name: 'Bridal mehndi package',
          featuresSummary: 'Full intricate arms & feet bridal mehndi',
          price: 4800,
          includedItems: [
            'Intricate full-arm (up to elbows) & feet bridal artwork',
            'Freshly mixed organic bridal henna + lemon-sugar sealant',
            'Senior bridal artist with custom motif consultation',
          ],
        ),
      ],
    ),
  ];
}
