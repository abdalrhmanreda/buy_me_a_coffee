import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:iconsax_plus/iconsax_plus.dart';
import '../../../core/helpers/spacing.dart';
import '../../../core/utils/app_text.dart';
import 'widgets/origin_deck_card.dart';
import 'widgets/perfect_match_card.dart';
import 'widgets/sensory_profiler_panel.dart';
import 'widgets/specialty_coffee_profile.dart';

class ExploreTab extends StatefulWidget {
  final Function(String title, String subtitle, double price, String imageUrl)?
  onAddItemToCart;

  const ExploreTab({super.key, this.onAddItemToCart});

  @override
  State<ExploreTab> createState() => _ExploreTabState();
}

class _ExploreTabState extends State<ExploreTab> with TickerProviderStateMixin {
  late AnimationController _waveController;
  late AnimationController _steamController;

  double _roastLevelSlider = 2.0;
  final Set<String> _selectedFlavorNotes = {};

  final List<String> _allFlavorNotes = [
    'Floral',
    'Citric',
    'Sweet',
    'Caramel',
    'Chocolatey',
    'Nutty',
    'Bold',
    'Earthy',
  ];

  final List<SpecialtyCoffeeProfile> _coffeeCatalog = const [
    SpecialtyCoffeeProfile(
      name: 'Ethiopia Sidama Ardi',
      region: 'Sidama Region, 2100m',
      description:
          'Delicate, sweet brew boasting notes of jasmine blossom, peach jam, and lemon zest.',
      price: 5.75,
      roastLevel: 1,
      flavorNotes: ['Floral', 'Citric', 'Sweet'],
      gradientColors: [Color(0xFFE8C547), Color(0xFFC19B1B)],
      liquidColor: Color(0xFFDCA96F),
      imageUrl:
          'https://lh3.googleusercontent.com/aida-public/AB6AXuCOr-B5wfcv9LN9BV6YZWf0u2jxZJwZsP80LqMioYmUOGkIaa8mEw9d5ZqQxpw6y5DCTlGlLryJEwRLPzTouoLcZCEor0A0qb02kBe9CODtiRBjBj_aR4PndgFaNHR9gEj8kOl_mDkK_qAiBxQoY_XN5Pb1IF0hgexnSdV17jNeH7nXymZIRfYZLYjpIEfAsI0p3rqKKCeFcGNyWMyQu5cZd9ofyirO1nYKreieQNRf0D4jEau4-WHuRWM67TWDeWYIOWM_q1h8cjmV',
    ),
    SpecialtyCoffeeProfile(
      name: 'Colombia Geisha Finca',
      region: 'Huila Andes, 1850m',
      description:
          'Award-winning profile with honey glaze body, orange blossom, and almond finish.',
      price: 6.50,
      roastLevel: 2,
      flavorNotes: ['Caramel', 'Sweet', 'Nutty'],
      gradientColors: [Color(0xFFFFB74D), Color(0xFFF57C00)],
      liquidColor: Color(0xFF9E6539),
      imageUrl:
          'https://lh3.googleusercontent.com/aida-public/AB6AXuDVfJZ2hx9y75nccekFy55bRNLKD646BiY3Kgf-LqwwicmfPvO21_uqxjBIMRm6Wljs4NXTBm_ux6-yhcQGOCk33_e2GKJF_NG1aalp5exgGqalcJXUJEnUnayr8U17e_AXKmJQCyrUcpAF0ig-kcdAR_TD1_UA68ShzbieIcTJjYifxhCJjiRDIR7GrJogmIJXegHN93Qlvln0HJbQ1hxjKd51IeRrJ_UJRt5UcjDnmT5bbiTGFQteTfmYpM7CcIV0XsuvLYDnWKt0',
    ),
    SpecialtyCoffeeProfile(
      name: 'Guatemala Antigua El Fuego',
      region: 'Sacatepéquez, 1600m',
      description:
          'Medium-bodied roast rich in creaminess, presenting toasted cacao and milk chocolate notes.',
      price: 5.95,
      roastLevel: 3,
      flavorNotes: ['Chocolatey', 'Caramel', 'Nutty'],
      gradientColors: [Color(0xFF8D6E63), Color(0xFF4E342E)],
      liquidColor: Color(0xFF5D3E25),
      imageUrl:
          'https://lh3.googleusercontent.com/aida-public/AB6AXuB8pIqGG99l6LDwdf-PnzRca2hqcgUD7lSNTPBrNAx3-9eEfmYbXvuep4sAQNprt6ptgj74QnwdtlyQaSZCqQp44KlndEtRMqJWAV3Y3jhKVC-wo0R15_HmeRoxZruI2IqjAmJlpJuy7KtOprTb_jOMRkkO2ceqckg66F1FqMbQ-4YIylkKZ153bvgWxviBWYIeVOj-6BGuBaFw2cys3Q36YS9r6e4sAGZ7KEaqLyrI8R_cQGtz7aqK1jzPWPA0iC5k-PEow5RIXmas',
    ),
    SpecialtyCoffeeProfile(
      name: 'Sumatra Mandheling Reserve',
      region: 'Gayo Highlands, 1500m',
      description:
          'Intense wet-hulled dark roast with thick velvet body, earthy cedarwood, and rich dark cocoa.',
      price: 5.80,
      roastLevel: 4,
      flavorNotes: ['Bold', 'Earthy', 'Chocolatey'],
      gradientColors: [Color(0xFF78909C), Color(0xFF37474F)],
      liquidColor: Color(0xFF2E1C0C),
      imageUrl:
          'https://lh3.googleusercontent.com/aida-public/AB6AXuCOr-B5wfcv9LN9BV6YZWf0u2jxZJwZsP80LqMioYmUOGkIaa8mEw9d5ZqQxpw6y5DCTlGlLryJEwRLPzTouoLcZCEor0A0qb02kBe9CODtiRBjBj_aR4PndgFaNHR9gEj8kOl_mDkK_qAiBxQoY_XN5Pb1IF0hgexnSdV17jNeH7nXymZIRfYZLYjpIEfAsI0p3rqKKCeFcGNyWMyQu5cZd9ofyirO1nYKreieQNRf0D4jEau4-WHuRWM67TWDeWYIOWM_q1h8cjmV',
    ),
  ];

  final List<Map<String, dynamic>> _origins = [
    {
      'country': 'Ethiopia',
      'region': 'Yirgacheffe & Sidamo',
      'altitude': '1900m - 2200m',
      'process': 'Washed / Natural',
      'taste': 'Floral, Citrusy, Jasmine, Tea-like',
      'bgGradient': [Color(0xFFECEFF1), Color(0xFFCFD8DC)],
      'funFact':
          'The birthplace of Arabica coffee. Coffee trees grow wild in forestry reserves here.',
    },
    {
      'country': 'Colombia',
      'region': 'Huila & Antioquia',
      'altitude': '1700m - 2000m',
      'process': 'Honey / Washed',
      'taste': 'Chocolate, Nutty, Sweet Caramel, Red Apple',
      'bgGradient': [Color(0xFFFFF9C4), Color(0xFFFFF176)],
      'funFact':
          'Famous for shade-grown mountain farming yielding highly balanced acidity.',
    },
    {
      'country': 'Costa Rica',
      'region': 'Tarrazú Highlands',
      'altitude': '1600m - 1900m',
      'process': 'Honey / Natural',
      'taste': 'Brown Sugar, Apricot, Honeyed Sweetness',
      'bgGradient': [Color(0xFFE0F2F1), Color(0xFF80CBC4)],
      'funFact':
          'Volcanic soils produce dense hard-bean coffees with crisp, snappy acidity.',
    },
    {
      'country': 'Sumatra',
      'region': 'Gayo & Mandheling',
      'altitude': '1200m - 1500m',
      'process': 'Giling Basah (Wet-Hulled)',
      'taste': 'Earthy, Cedarwood, Dark Cocoa, Black Tea',
      'bgGradient': [Color(0xFFD7CCC8), Color(0xFFA1887F)],
      'funFact':
          'The unique wet-hulling process gives Sumatra its signature herbal and cedar profile.',
    },
  ];

  @override
  void initState() {
    super.initState();
    _waveController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2500),
    )..repeat();

    _steamController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2000),
    )..repeat();
  }

  @override
  void dispose() {
    _waveController.dispose();
    _steamController.dispose();
    super.dispose();
  }

  Map<String, dynamic> _calculateMatch(SpecialtyCoffeeProfile coffee) {
    double score = 0.0;

    final double roastDiff = (coffee.roastLevel - _roastLevelSlider).abs();
    final double roastScore = math.max(0.0, 1.0 - (roastDiff / 3.0)) * 60.0;
    score += roastScore;

    if (_selectedFlavorNotes.isNotEmpty) {
      int matchedNotesCount = 0;
      for (final note in _selectedFlavorNotes) {
        if (coffee.flavorNotes.contains(note)) {
          matchedNotesCount++;
        }
      }
      final double flavorScore =
          (matchedNotesCount / _selectedFlavorNotes.length) * 40.0;
      score += flavorScore;
    } else {
      score += 40.0;
    }

    return {
      'profile': coffee,
      'score': score.clamp(20.0, 100.0),
      'percent': score.clamp(20.0, 100.0).round(),
    };
  }

  Map<String, dynamic> _getPerfectMatch() {
    Map<String, dynamic> bestMatch = {
      'profile': _coffeeCatalog[0],
      'score': 0.0,
      'percent': 0,
    };

    for (final coffee in _coffeeCatalog) {
      final match = _calculateMatch(coffee);
      if (match['score'] > bestMatch['score']) {
        bestMatch = match;
      }
    }
    return bestMatch;
  }

  Color _getFluidColor() {
    if (_roastLevelSlider <= 2.0) {
      final double t = _roastLevelSlider - 1.0;
      return Color.lerp(const Color(0xFFDCA96F), const Color(0xFF9E6539), t)!;
    } else if (_roastLevelSlider <= 3.0) {
      final double t = _roastLevelSlider - 2.0;
      return Color.lerp(const Color(0xFF9E6539), const Color(0xFF5D3E25), t)!;
    } else {
      final double t = _roastLevelSlider - 3.0;
      return Color.lerp(const Color(0xFF5D3E25), const Color(0xFF2E1C0C), t)!;
    }
  }

  @override
  Widget build(BuildContext context) {
    final double topPadding = MediaQuery.of(context).padding.top;
    final double actualTopPadding = topPadding > 0 ? topPadding : 20.0;

    final perfectMatchInfo = _getPerfectMatch();
    final SpecialtyCoffeeProfile recommended =
        perfectMatchInfo['profile'] as SpecialtyCoffeeProfile;
    final int matchPercent = perfectMatchInfo['percent'] as int;
    final Color fluidColor = _getFluidColor();

    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      padding: EdgeInsets.only(
        top: actualTopPadding + 16,
        bottom: 120,
        left: 24,
        right: 24,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildHeader(),
          Spacing.verticalSpaceMedium,
          SensoryProfilerPanel(
            roastLevelSlider: _roastLevelSlider,
            fluidColor: fluidColor,
            waveController: _waveController,
            steamController: _steamController,
            allFlavorNotes: _allFlavorNotes,
            selectedFlavorNotes: _selectedFlavorNotes,
            onRoastLevelChanged: (val) {
              setState(() => _roastLevelSlider = val);
            },
            onFlavorNoteToggled: (note) {
              setState(() {
                if (_selectedFlavorNotes.contains(note)) {
                  _selectedFlavorNotes.remove(note);
                } else {
                  _selectedFlavorNotes.add(note);
                }
              });
            },
          ),
          Spacing.verticalSpaceMedium,
          AppHeading(
            'Perfect Match Recommendation',
            fontSize: 18,
            color: Colors.black,
          ),
          const SizedBox(height: 12),
          PerfectMatchCard(
            recommended: recommended,
            matchPercent: matchPercent,
            selectedFlavorNotes: _selectedFlavorNotes,
            onAddTap: () {
              if (widget.onAddItemToCart != null) {
                widget.onAddItemToCart!(
                  recommended.name,
                  recommended.region,
                  recommended.price,
                  recommended.imageUrl,
                );
              }
            },
          ),
          Spacing.verticalSpaceLarge,
          _buildOriginsDeckSection(),
        ],
      ),
    );
  }

  Widget _buildHeader() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const AppHeading(
                'Sensory Explorer',
                fontSize: 26,
                color: Colors.black,
                overflow: TextOverflow.ellipsis,
                maxLines: 1,
              ),
              const SizedBox(height: 4),
              AppBodyText(
                'Dial in your perfect roasting profile',
                color: Colors.grey.shade600,
                fontWeight: FontWeight.w600,
                overflow: TextOverflow.ellipsis,
                maxLines: 1,
              ),
            ],
          ),
        ),
        const SizedBox(width: 16),
        Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: Colors.white,
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.04),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: const Icon(
            IconsaxPlusLinear.flash_1,
            color: Color(0xFFFFD500),
            size: 24,
          ),
        ),
      ],
    );
  }

  Widget _buildOriginsDeckSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        AppHeading(
          'Geographical Origins Deck',
          fontSize: 18,
          color: Colors.black,
        ),
        const SizedBox(height: 4),
        AppBodyText(
          'Swipe & learn about coffee producing countries',
          color: Colors.grey.shade600,
          fontWeight: FontWeight.w600,
        ),
        const SizedBox(height: 12),
        SizedBox(
          height: 200,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            physics: const BouncingScrollPhysics(),
            itemCount: _origins.length,
            itemBuilder: (context, index) {
              final origin = _origins[index];
              return OriginDeckCard(
                country: origin['country'] as String,
                region: origin['region'] as String,
                altitude: origin['altitude'] as String,
                process: origin['process'] as String,
                funFact: origin['funFact'] as String,
                taste: origin['taste'] as String,
                bgGradient: origin['bgGradient'] as List<Color>,
              );
            },
          ),
        ),
      ],
    );
  }
}
