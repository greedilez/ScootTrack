import 'dart:async';

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import 'app_state.dart';
import 'catalog.dart';
import 'models.dart';

const mint = Color(0xFFB8F36A);
const coral = Color(0xFFFF7562);
const blue = Color(0xFF75D8FF);
const panel = Color(0xFF1B211C);
const muted = Color(0xFFA6B0A7);

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key, required this.state});
  final AppState state;
  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  int page = 0;
  static const data = [
    (
      'BIRMINGHAM IS YOUR LINE',
      'Find routes, parks, and street spots built into your offline city guide.',
      Icons.route_rounded,
    ),
    (
      'BUILD REAL SKILLS',
      'Follow step-by-step trick guides and unlock your personal skill tree.',
      Icons.account_tree_rounded,
    ),
    (
      'RIDE. LOG. REPEAT.',
      'Track sessions, training streaks, goals, and the health of your scooter.',
      Icons.timer_rounded,
    ),
  ];
  @override
  Widget build(BuildContext context) {
    final item = data[page];
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const BrandMark(),
              const Spacer(),
              Container(
                height: 260,
                width: double.infinity,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(36),
                  gradient: LinearGradient(
                    colors: [
                      mint.withValues(alpha: .9),
                      const Color(0xFF39765E),
                    ],
                  ),
                ),
                child: Icon(item.$3, color: const Color(0xFF101510), size: 116),
              ),
              const SizedBox(height: 32),
              Text(
                item.$1,
                style: const TextStyle(
                  fontSize: 34,
                  height: .95,
                  fontWeight: FontWeight.w900,
                ),
              ),
              const SizedBox(height: 14),
              Text(
                item.$2,
                style: const TextStyle(
                  color: muted,
                  fontSize: 17,
                  height: 1.45,
                ),
              ),
              const Spacer(),
              Row(
                children: [
                  ...List.generate(
                    3,
                    (i) => AnimatedContainer(
                      duration: const Duration(milliseconds: 250),
                      margin: const EdgeInsets.only(right: 6),
                      height: 7,
                      width: i == page ? 28 : 7,
                      decoration: BoxDecoration(
                        color: i == page ? mint : Colors.white24,
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                  ),
                  const Spacer(),
                  FilledButton(
                    onPressed: () => page == 2
                        ? widget.state.finishOnboarding()
                        : setState(() => page++),
                    style: FilledButton.styleFrom(
                      backgroundColor: mint,
                      foregroundColor: Colors.black,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 24,
                        vertical: 18,
                      ),
                    ),
                    child: Text(
                      page == 2 ? 'START RIDING' : 'NEXT',
                      style: const TextStyle(fontWeight: FontWeight.w900),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class AppShell extends StatefulWidget {
  const AppShell({super.key, required this.state});
  final AppState state;
  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> {
  int index = 0;
  late final screens = [
    Dashboard(state: widget.state, navigate: (i) => setState(() => index = i)),
    ExploreScreen(state: widget.state),
    SessionScreen(state: widget.state),
    TrainingScreen(state: widget.state),
    GearScreen(state: widget.state),
  ];
  @override
  Widget build(BuildContext context) => Scaffold(
    body: IndexedStack(index: index, children: screens),
    bottomNavigationBar: NavigationBar(
      selectedIndex: index,
      onDestinationSelected: (value) => setState(() => index = value),
      backgroundColor: const Color(0xFF171C18),
      indicatorColor: mint,
      destinations: const [
        NavigationDestination(
          icon: Icon(Icons.grid_view_rounded),
          selectedIcon: Icon(Icons.grid_view_rounded, color: Colors.black),
          label: 'Home',
        ),
        NavigationDestination(
          icon: Icon(Icons.explore_outlined),
          selectedIcon: Icon(Icons.explore, color: Colors.black),
          label: 'Explore',
        ),
        NavigationDestination(
          icon: Icon(Icons.play_circle_outline),
          selectedIcon: Icon(Icons.play_circle, color: Colors.black),
          label: 'Session',
        ),
        NavigationDestination(
          icon: Icon(Icons.local_fire_department_outlined),
          selectedIcon: Icon(Icons.local_fire_department, color: Colors.black),
          label: 'Train',
        ),
        NavigationDestination(
          icon: Icon(Icons.build_outlined),
          selectedIcon: Icon(Icons.build, color: Colors.black),
          label: 'Gear',
        ),
      ],
    ),
  );
}

class Dashboard extends StatelessWidget {
  const Dashboard({super.key, required this.state, required this.navigate});
  final AppState state;
  final ValueChanged<int> navigate;
  @override
  Widget build(BuildContext context) {
    final hours = state.totalSeconds / 3600;
    return PageFrame(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 28),
        children: [
          Row(
            children: [
              const BrandMark(),
              const Spacer(),
              CircleAvatar(
                backgroundColor: mint.withValues(alpha: .15),
                child: const Icon(Icons.offline_bolt, color: mint),
              ),
            ],
          ),
          const SizedBox(height: 28),
          Text(_greeting(), style: const TextStyle(color: muted, fontSize: 15)),
          const Text(
            'READY TO ROLL?',
            style: TextStyle(
              fontSize: 34,
              height: 1,
              fontWeight: FontWeight.w900,
            ),
          ),
          const SizedBox(height: 22),
          Container(
            padding: const EdgeInsets.all(22),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(28),
              gradient: const LinearGradient(
                colors: [Color(0xFFB8F36A), Color(0xFF73C982)],
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'YOUR RIDING SNAPSHOT',
                  style: TextStyle(
                    color: Colors.black54,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                const SizedBox(height: 22),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    DarkStat(
                      value: '${state.sessions.length}',
                      label: 'SESSIONS',
                    ),
                    DarkStat(value: hours.toStringAsFixed(1), label: 'HOURS'),
                    DarkStat(
                      value: '${state.masteredTricks.length}',
                      label: 'TRICKS',
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 26),
          const SectionTitle('QUICK START'),
          const SizedBox(height: 12),
          GridView.count(
            crossAxisCount: 2,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            mainAxisSpacing: 12,
            crossAxisSpacing: 12,
            childAspectRatio: 1.35,
            children: [
              QuickCard(
                'FIND A SPOT',
                'Birmingham guide',
                Icons.map_rounded,
                mint,
                () => navigate(1),
              ),
              QuickCard(
                'START SESSION',
                'Track this ride',
                Icons.timer_rounded,
                coral,
                () => navigate(2),
              ),
              QuickCard(
                'TRAIN TODAY',
                '${state.activeDays} day streak',
                Icons.bolt_rounded,
                blue,
                () => navigate(3),
              ),
              QuickCard(
                'CHECK GEAR',
                '${state.gear.length} components',
                Icons.build_rounded,
                const Color(0xFFD5A6FF),
                () => navigate(4),
              ),
            ],
          ),
          const SizedBox(height: 26),
          Row(
            children: [
              const Expanded(child: SectionTitle('SKILL PROGRESS')),
              TextButton(
                onPressed: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => SkillTreeScreen(state: state),
                  ),
                ),
                child: const Text('OPEN TREE'),
              ),
            ],
          ),
          ProgressCard(
            value: state.masteredTricks.length / tricks.length,
            title:
                '${state.masteredTricks.length} of ${tricks.length} mastered',
            subtitle: 'Your next unlock is waiting',
          ),
          const SizedBox(height: 26),
          Row(
            children: [
              const Expanded(child: SectionTitle('TRICK LIBRARY')),
              TextButton(
                onPressed: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => TrickLibraryScreen(state: state),
                  ),
                ),
                child: const Text('VIEW ALL'),
              ),
            ],
          ),
          SizedBox(
            height: 128,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: 4,
              separatorBuilder: (_, _) => const SizedBox(width: 10),
              itemBuilder: (_, i) => SizedBox(
                width: 210,
                child: TrickTile(trick: tricks[i], state: state),
              ),
            ),
          ),
        ],
      ),
    );
  }

  String _greeting() {
    final h = DateTime.now().hour;
    return h < 12
        ? 'Good morning, rider'
        : h < 18
        ? 'Good afternoon, rider'
        : 'Good evening, rider';
  }
}

class ExploreScreen extends StatefulWidget {
  const ExploreScreen({super.key, required this.state});
  final AppState state;
  @override
  State<ExploreScreen> createState() => _ExploreScreenState();
}

class _ExploreScreenState extends State<ExploreScreen> {
  PlaceKind? filter;
  @override
  Widget build(BuildContext context) {
    final shown = filter == null
        ? places
        : places.where((p) => p.kind == filter).toList();
    return PageFrame(
      child: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const PageHeading(
            kicker: 'OFFLINE CITY GUIDE',
            title: 'EXPLORE BIRMINGHAM',
          ),
          const SizedBox(height: 18),
          Wrap(
            spacing: 8,
            children: [
              FilterChip(
                label: const Text('All'),
                selected: filter == null,
                onSelected: (_) => setState(() => filter = null),
              ),
              ...PlaceKind.values.map(
                (kind) => FilterChip(
                  label: Text(kind.name.toUpperCase()),
                  selected: filter == kind,
                  onSelected: (_) => setState(() => filter = kind),
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          ...shown.map(
            (place) => Padding(
              padding: const EdgeInsets.only(bottom: 14),
              child: PlaceCard(place: place, state: widget.state),
            ),
          ),
        ],
      ),
    );
  }
}

class PlaceCard extends StatelessWidget {
  const PlaceCard({super.key, required this.place, required this.state});
  final RidePlace place;
  final AppState state;
  @override
  Widget build(BuildContext context) => InkWell(
    onTap: () => Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => PlaceDetail(place: place, state: state),
      ),
    ),
    borderRadius: BorderRadius.circular(26),
    child: Container(
      height: 190,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(26),
        gradient: LinearGradient(
          colors: place.gradient.map(Color.new).toList(),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Tag(place.kind.name.toUpperCase(), dark: true),
              const Spacer(),
              if (state.visitedPlaces.contains(place.id))
                const Icon(Icons.check_circle, color: Colors.white),
            ],
          ),
          const Spacer(),
          Text(
            place.name,
            style: const TextStyle(
              fontSize: 25,
              height: 1,
              fontWeight: FontWeight.w900,
            ),
          ),
          const SizedBox(height: 6),
          Row(
            children: [
              const Icon(Icons.location_on, size: 16),
              Text(place.area),
              const Spacer(),
              const Icon(Icons.star, size: 16),
              Text(' ${place.rating}'),
            ],
          ),
        ],
      ),
    ),
  );
}

class PlaceDetail extends StatelessWidget {
  const PlaceDetail({super.key, required this.place, required this.state});
  final RidePlace place;
  final AppState state;
  @override
  Widget build(BuildContext context) => Scaffold(
    body: AnimatedBuilder(
      animation: state,
      builder: (_, _) => ListView(
        children: [
          Container(
            height: 300,
            padding: const EdgeInsets.fromLTRB(20, 54, 20, 22),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: place.gradient.map(Color.new).toList(),
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                IconButton.filledTonal(
                  onPressed: () => Navigator.pop(context),
                  icon: const Icon(Icons.arrow_back),
                ),
                const Spacer(),
                Tag(place.kind.name.toUpperCase(), dark: true),
                const SizedBox(height: 10),
                Text(
                  place.name,
                  style: const TextStyle(
                    fontSize: 36,
                    height: .95,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                Text(
                  '${place.area} | ${place.rating} (${place.reviewCount} reviews)',
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(22),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  place.description,
                  style: const TextStyle(
                    color: muted,
                    fontSize: 17,
                    height: 1.5,
                  ),
                ),
                const SizedBox(height: 22),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: place.features.map((e) => Tag(e)).toList(),
                ),
                const SizedBox(height: 24),
                InfoRow(
                  Icons.route,
                  place.distanceKm == 0
                      ? 'Session spot'
                      : '${place.distanceKm} km route',
                  '${place.difficulty}/3 difficulty',
                ),
                const SizedBox(height: 24),
                SizedBox(
                  width: double.infinity,
                  child: FilledButton.icon(
                    onPressed: () => state.toggleVisited(place.id),
                    icon: Icon(
                      state.visitedPlaces.contains(place.id)
                          ? Icons.check
                          : Icons.add_location_alt,
                    ),
                    label: Text(
                      state.visitedPlaces.contains(place.id)
                          ? 'MARKED AS VISITED'
                          : 'MARK AS VISITED',
                    ),
                  ),
                ),
                const SizedBox(height: 26),
                const SectionTitle('RIDER NOTES'),
                const SizedBox(height: 12),
                const Review(
                  'Alex M.',
                  'Great surface and enough room to practise without pressure.',
                  5,
                ),
                const Review(
                  'Jamie R.',
                  'Best before lunch. The guide description is spot on.',
                  4,
                ),
              ],
            ),
          ),
        ],
      ),
    ),
  );
}

class TrickLibraryScreen extends StatelessWidget {
  const TrickLibraryScreen({super.key, required this.state});
  final AppState state;
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(
      title: const Text(
        'TRICK LIBRARY',
        style: TextStyle(fontWeight: FontWeight.w900),
      ),
    ),
    body: AnimatedBuilder(
      animation: state,
      builder: (_, _) => ListView.separated(
        padding: const EdgeInsets.all(20),
        itemCount: tricks.length,
        separatorBuilder: (_, _) => const SizedBox(height: 12),
        itemBuilder: (_, i) => TrickTile(trick: tricks[i], state: state),
      ),
    ),
  );
}

class TrickTile extends StatelessWidget {
  const TrickTile({super.key, required this.trick, required this.state});
  final Trick trick;
  final AppState state;
  @override
  Widget build(BuildContext context) {
    final mastered = state.masteredTricks.contains(trick.id);
    final unlocked = state.canMaster(trick);
    return Card(
      child: InkWell(
        borderRadius: BorderRadius.circular(22),
        onTap: () => Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => TrickDetail(trick: trick, state: state),
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              CircleAvatar(
                radius: 24,
                backgroundColor: (unlocked ? mint : Colors.white24).withValues(
                  alpha: .18,
                ),
                child: Icon(
                  mastered
                      ? Icons.check
                      : unlocked
                      ? Icons.sports_gymnastics
                      : Icons.lock_outline,
                  color: unlocked ? mint : muted,
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      trick.name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontWeight: FontWeight.w800,
                        fontSize: 17,
                      ),
                    ),
                    Text(
                      '${trick.category} | Level ${trick.level} | ${trick.minutes} min',
                      style: const TextStyle(color: muted, fontSize: 12),
                    ),
                  ],
                ),
              ),
              const Icon(Icons.chevron_right),
            ],
          ),
        ),
      ),
    );
  }
}

class TrickDetail extends StatelessWidget {
  const TrickDetail({super.key, required this.trick, required this.state});
  final Trick trick;
  final AppState state;
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(
      title: Text(
        trick.name.toUpperCase(),
        style: const TextStyle(fontWeight: FontWeight.w900),
      ),
    ),
    body: AnimatedBuilder(
      animation: state,
      builder: (_, _) {
        final mastered = state.masteredTricks.contains(trick.id);
        final unlocked = state.canMaster(trick);
        return ListView(
          padding: const EdgeInsets.all(20),
          children: [
            Container(
              height: 210,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(30),
                gradient: LinearGradient(
                  colors: [mint.withValues(alpha: .9), const Color(0xFF336B58)],
                ),
              ),
              child: const Icon(
                Icons.sports_gymnastics,
                color: Colors.black,
                size: 88,
              ),
            ),
            const SizedBox(height: 22),
            Row(
              children: [
                Tag('LEVEL ${trick.level}'),
                const SizedBox(width: 8),
                Tag('${trick.minutes} MIN'),
              ],
            ),
            const SizedBox(height: 16),
            Text(
              trick.description,
              style: const TextStyle(fontSize: 18, color: muted, height: 1.45),
            ),
            const SizedBox(height: 24),
            const SectionTitle('STEP BY STEP'),
            const SizedBox(height: 12),
            ...trick.steps.indexed.map((e) => NumberedStep(e.$1 + 1, e.$2)),
            const SizedBox(height: 20),
            const SectionTitle('COACH NOTES'),
            const SizedBox(height: 10),
            ...trick.tips.map(
              (tip) => Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: InfoRow(Icons.bolt, tip, ''),
              ),
            ),
            if (!unlocked)
              Padding(
                padding: const EdgeInsets.only(top: 18),
                child: Text(
                  'Unlock by mastering: ${trick.prerequisites.join(', ')}',
                  style: const TextStyle(color: coral),
                ),
              ),
            const SizedBox(height: 24),
            FilledButton.icon(
              onPressed: unlocked ? () => state.toggleMastered(trick) : null,
              icon: Icon(mastered ? Icons.undo : Icons.check),
              label: Text(mastered ? 'MARK AS PRACTISING' : 'MARK AS MASTERED'),
            ),
          ],
        );
      },
    ),
  );
}

class SkillTreeScreen extends StatelessWidget {
  const SkillTreeScreen({super.key, required this.state});
  final AppState state;
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(
      title: const Text(
        'SKILL TREE',
        style: TextStyle(fontWeight: FontWeight.w900),
      ),
    ),
    body: AnimatedBuilder(
      animation: state,
      builder: (_, _) => ListView(
        padding: const EdgeInsets.all(20),
        children: [
          ProgressCard(
            value: state.masteredTricks.length / tricks.length,
            title: '${state.masteredTricks.length} skills mastered',
            subtitle: 'Complete prerequisites to unlock advanced moves',
          ),
          const SizedBox(height: 22),
          ...List.generate(
            5,
            (level) => Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'LEVEL ${level + 1}',
                  style: const TextStyle(
                    color: muted,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 10),
                ...tricks
                    .where((t) => t.level == level + 1)
                    .map(
                      (t) => Padding(
                        padding: const EdgeInsets.only(bottom: 10),
                        child: TrickTile(trick: t, state: state),
                      ),
                    ),
                if (level < 4)
                  Center(
                    child: Container(
                      width: 2,
                      height: 24,
                      color: Colors.white24,
                    ),
                  ),
                const SizedBox(height: 8),
              ],
            ),
          ),
        ],
      ),
    ),
  );
}

class SessionScreen extends StatefulWidget {
  const SessionScreen({super.key, required this.state});
  final AppState state;
  @override
  State<SessionScreen> createState() => _SessionScreenState();
}

class _SessionScreenState extends State<SessionScreen> {
  Timer? timer;
  int seconds = 0;
  bool running = false;
  String goal = 'Time';
  double goalValue = 30;
  double distance = 0;
  int trickCount = 0;
  @override
  void dispose() {
    timer?.cancel();
    super.dispose();
  }

  void toggle() {
    if (running) {
      timer?.cancel();
    } else {
      timer = Timer.periodic(
        const Duration(seconds: 1),
        (_) => setState(() => seconds++),
      );
    }
    setState(() => running = !running);
  }

  void finish() {
    if (seconds == 0) return;
    widget.state.addSession(
      RideSession(
        id: DateTime.now().microsecondsSinceEpoch.toString(),
        startedAt: DateTime.now(),
        durationSeconds: seconds,
        distanceKm: distance,
        tricks: trickCount,
        goalType: goal,
        goalValue: goalValue,
      ),
    );
    timer?.cancel();
    setState(() {
      seconds = 0;
      running = false;
      distance = 0;
      trickCount = 0;
    });
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text('Session saved offline')));
  }

  @override
  Widget build(BuildContext context) {
    final progress = goal == 'Time'
        ? seconds / (goalValue * 60)
        : goal == 'Distance'
        ? distance / goalValue
        : trickCount / goalValue;
    return PageFrame(
      child: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const PageHeading(kicker: 'LIVE RIDE', title: 'SESSION'),
          const SizedBox(height: 18),
          Center(
            child: SizedBox(
              width: 260,
              height: 260,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  SizedBox.expand(
                    child: CircularProgressIndicator(
                      value: progress.clamp(0, 1),
                      strokeWidth: 12,
                      backgroundColor: Colors.white12,
                      color: mint,
                    ),
                  ),
                  Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        _clock(seconds),
                        style: const TextStyle(
                          fontSize: 46,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                      Text(
                        '$goal GOAL',
                        style: const TextStyle(
                          color: muted,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 18),
          SegmentedButton<String>(
            segments: const [
              ButtonSegment(value: 'Time', label: Text('Time')),
              ButtonSegment(value: 'Distance', label: Text('Distance')),
              ButtonSegment(value: 'Tricks', label: Text('Tricks')),
            ],
            selected: {goal},
            onSelectionChanged: running
                ? null
                : (value) => setState(() {
                    goal = value.first;
                    goalValue = goal == 'Time'
                        ? 30
                        : goal == 'Distance'
                        ? 5
                        : 10;
                  }),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: MetricAdjust(
                  label: 'DISTANCE',
                  value: '${distance.toStringAsFixed(1)} km',
                  onMinus: () =>
                      setState(() => distance = (distance - .1).clamp(0, 999)),
                  onPlus: () => setState(() => distance += .1),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: MetricAdjust(
                  label: 'TRICKS',
                  value: '$trickCount',
                  onMinus: () => setState(
                    () => trickCount = (trickCount - 1).clamp(0, 999),
                  ),
                  onPlus: () => setState(() => trickCount++),
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              Expanded(
                child: FilledButton.icon(
                  onPressed: toggle,
                  style: FilledButton.styleFrom(
                    padding: const EdgeInsets.all(18),
                    backgroundColor: running ? coral : mint,
                    foregroundColor: Colors.black,
                  ),
                  icon: Icon(running ? Icons.pause : Icons.play_arrow),
                  label: Text(running ? 'PAUSE' : 'START'),
                ),
              ),
              if (seconds > 0) ...[
                const SizedBox(width: 10),
                IconButton.filledTonal(
                  onPressed: finish,
                  icon: const Icon(Icons.stop),
                ),
              ],
            ],
          ),
          const SizedBox(height: 28),
          const SectionTitle('RECENT SESSIONS'),
          const SizedBox(height: 12),
          if (widget.state.sessions.isEmpty)
            const EmptyCard(
              icon: Icons.history,
              title: 'No rides logged yet',
              body: 'Start the timer and save your first Birmingham session.',
            ),
          ...widget.state.sessions
              .take(5)
              .map((s) => SessionTile(session: s, state: widget.state)),
        ],
      ),
    );
  }

  String _clock(int value) =>
      '${(value ~/ 60).toString().padLeft(2, '0')}:${(value % 60).toString().padLeft(2, '0')}';
}

class TrainingScreen extends StatelessWidget {
  const TrainingScreen({super.key, required this.state});
  final AppState state;
  @override
  Widget build(BuildContext context) => PageFrame(
    child: AnimatedBuilder(
      animation: state,
      builder: (_, _) => ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const PageHeading(kicker: 'KEEP THE MOMENTUM', title: 'TRAINING'),
          const SizedBox(height: 18),
          Container(
            padding: const EdgeInsets.all(22),
            decoration: BoxDecoration(
              color: coral,
              borderRadius: BorderRadius.circular(28),
            ),
            child: Row(
              children: [
                const Icon(
                  Icons.local_fire_department,
                  color: Colors.black,
                  size: 54,
                ),
                const SizedBox(width: 16),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '${state.activeDays} DAY STREAK',
                      style: const TextStyle(
                        color: Colors.black,
                        fontSize: 25,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                    const Text(
                      'Any ride or practice keeps it alive',
                      style: TextStyle(color: Colors.black54),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 26),
          const SectionTitle('THIS WEEK'),
          const SizedBox(height: 10),
          ...weeklyTasks.indexed.map(
            (e) => TrainingTask(id: 'w${e.$1}', title: e.$2, state: state),
          ),
          const SizedBox(height: 24),
          const SectionTitle('MONTHLY CHALLENGES'),
          const SizedBox(height: 10),
          ...monthlyChallenges.indexed.map(
            (e) => TrainingTask(
              id: 'm${e.$1}',
              title: e.$2,
              state: state,
              challenge: true,
            ),
          ),
          const SizedBox(height: 22),
          ProgressCard(
            value:
                state.completedTraining.length /
                (weeklyTasks.length + monthlyChallenges.length),
            title: '${state.completedTraining.length} tasks complete',
            subtitle: 'Training progress is saved on this device',
          ),
        ],
      ),
    ),
  );
}

class GearScreen extends StatelessWidget {
  const GearScreen({super.key, required this.state});
  final AppState state;
  @override
  Widget build(BuildContext context) => PageFrame(
    child: AnimatedBuilder(
      animation: state,
      builder: (_, _) => ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              const Expanded(
                child: PageHeading(kicker: 'SCOOTER HEALTH', title: 'MY GEAR'),
              ),
              IconButton.filled(
                onPressed: () => showAddGear(context, state),
                icon: const Icon(Icons.add),
              ),
            ],
          ),
          const SizedBox(height: 20),
          if (state.gear.isEmpty)
            const EmptyCard(
              icon: Icons.build_circle_outlined,
              title: 'Build your scooter profile',
              body:
                  'Add wheels, brake, bars, grips, or bearings and ScootTrack will monitor service windows.',
            ),
          ...state.gear.map((item) => GearCard(item: item, state: state)),
          const SizedBox(height: 18),
          const InfoRow(
            Icons.offline_bolt,
            'Maintenance reminders stay offline',
            'No account required',
          ),
        ],
      ),
    ),
  );
}

Future<void> showAddGear(BuildContext context, AppState state) async {
  final name = TextEditingController();
  final notes = TextEditingController();
  String category = 'Wheels';
  double interval = 90;
  await showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    builder: (context) => StatefulBuilder(
      builder: (context, setLocal) => Padding(
        padding: EdgeInsets.fromLTRB(
          20,
          24,
          20,
          MediaQuery.viewInsetsOf(context).bottom + 24,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'ADD GEAR',
              style: TextStyle(fontSize: 26, fontWeight: FontWeight.w900),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: name,
              decoration: const InputDecoration(labelText: 'Part name'),
            ),
            const SizedBox(height: 10),
            DropdownButtonFormField<String>(
              initialValue: category,
              items: [
                'Wheels',
                'Brake',
                'Bars',
                'Grips',
                'Bearings',
                'Deck',
                'Other',
              ].map((e) => DropdownMenuItem(value: e, child: Text(e))).toList(),
              onChanged: (v) => category = v!,
            ),
            const SizedBox(height: 10),
            TextField(
              controller: notes,
              decoration: const InputDecoration(labelText: 'Notes (optional)'),
            ),
            const SizedBox(height: 14),
            Text('Service every ${interval.round()} days'),
            Slider(
              value: interval,
              min: 30,
              max: 365,
              divisions: 11,
              onChanged: (v) => setLocal(() => interval = v),
            ),
            SizedBox(
              width: double.infinity,
              child: FilledButton(
                onPressed: () {
                  if (name.text.trim().isEmpty) return;
                  state.addGear(
                    GearItem(
                      id: DateTime.now().microsecondsSinceEpoch.toString(),
                      name: name.text.trim(),
                      category: category,
                      installedAt: DateTime.now(),
                      serviceIntervalDays: interval.round(),
                      notes: notes.text.trim(),
                    ),
                  );
                  Navigator.pop(context);
                },
                child: const Text('SAVE COMPONENT'),
              ),
            ),
          ],
        ),
      ),
    ),
  );
}

class PageFrame extends StatelessWidget {
  const PageFrame({super.key, required this.child});
  final Widget child;
  @override
  Widget build(BuildContext context) => SafeArea(child: child);
}

class BrandMark extends StatelessWidget {
  const BrandMark({super.key});
  @override
  Widget build(BuildContext context) => const Row(
    mainAxisSize: MainAxisSize.min,
    children: [
      Icon(Icons.route_rounded, color: mint),
      SizedBox(width: 8),
      Text(
        'SCOOT',
        style: TextStyle(fontWeight: FontWeight.w900, letterSpacing: 1.5),
      ),
      Text(
        'TRACK',
        style: TextStyle(
          color: mint,
          fontWeight: FontWeight.w900,
          letterSpacing: 1.5,
        ),
      ),
    ],
  );
}

class PageHeading extends StatelessWidget {
  const PageHeading({super.key, required this.kicker, required this.title});
  final String kicker, title;
  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(
        kicker,
        style: const TextStyle(
          color: mint,
          fontWeight: FontWeight.w900,
          letterSpacing: 1.3,
        ),
      ),
      Text(
        title,
        style: const TextStyle(
          fontSize: 32,
          height: 1,
          fontWeight: FontWeight.w900,
        ),
      ),
    ],
  );
}

class SectionTitle extends StatelessWidget {
  const SectionTitle(this.text, {super.key});
  final String text;
  @override
  Widget build(BuildContext context) => Text(
    text,
    style: const TextStyle(
      fontSize: 17,
      fontWeight: FontWeight.w900,
      letterSpacing: .7,
    ),
  );
}

class DarkStat extends StatelessWidget {
  const DarkStat({super.key, required this.value, required this.label});
  final String value, label;
  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(
        value,
        style: const TextStyle(
          color: Colors.black,
          fontSize: 30,
          fontWeight: FontWeight.w900,
        ),
      ),
      Text(
        label,
        style: const TextStyle(
          color: Colors.black54,
          fontSize: 10,
          fontWeight: FontWeight.w900,
        ),
      ),
    ],
  );
}

class QuickCard extends StatelessWidget {
  const QuickCard(
    this.title,
    this.subtitle,
    this.icon,
    this.color,
    this.onTap, {
    super.key,
  });
  final String title, subtitle;
  final IconData icon;
  final Color color;
  final VoidCallback onTap;
  @override
  Widget build(BuildContext context) => Card(
    child: InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(22),
      child: Padding(
        padding: const EdgeInsets.all(15),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, color: color),
            const Spacer(),
            Text(title, style: const TextStyle(fontWeight: FontWeight.w900)),
            Text(
              subtitle,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(color: muted, fontSize: 11),
            ),
          ],
        ),
      ),
    ),
  );
}

class ProgressCard extends StatelessWidget {
  const ProgressCard({
    super.key,
    required this.value,
    required this.title,
    required this.subtitle,
  });
  final double value;
  final String title, subtitle;
  @override
  Widget build(BuildContext context) => Card(
    child: Padding(
      padding: const EdgeInsets.all(18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 17),
          ),
          Text(subtitle, style: const TextStyle(color: muted)),
          const SizedBox(height: 14),
          LinearProgressIndicator(
            value: value.clamp(0, 1),
            minHeight: 9,
            borderRadius: BorderRadius.circular(9),
            color: mint,
            backgroundColor: Colors.white12,
          ),
        ],
      ),
    ),
  );
}

class Tag extends StatelessWidget {
  const Tag(this.text, {super.key, this.dark = false});
  final String text;
  final bool dark;
  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
    decoration: BoxDecoration(
      color: dark ? Colors.black.withValues(alpha: .28) : Colors.white10,
      borderRadius: BorderRadius.circular(20),
    ),
    child: Text(
      text,
      style: TextStyle(
        color: dark ? Colors.white : muted,
        fontSize: 10,
        fontWeight: FontWeight.w900,
      ),
    ),
  );
}

class InfoRow extends StatelessWidget {
  const InfoRow(this.icon, this.title, this.trailing, {super.key});
  final IconData icon;
  final String title, trailing;
  @override
  Widget build(BuildContext context) => Row(
    children: [
      CircleAvatar(
        backgroundColor: mint.withValues(alpha: .12),
        child: Icon(icon, color: mint, size: 19),
      ),
      const SizedBox(width: 12),
      Expanded(
        child: Text(title, style: const TextStyle(fontWeight: FontWeight.w700)),
      ),
      Text(trailing, style: const TextStyle(color: muted, fontSize: 12)),
    ],
  );
}

class Review extends StatelessWidget {
  const Review(this.name, this.text, this.stars, {super.key});
  final String name, text;
  final int stars;
  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: 14),
    child: Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Text(name, style: const TextStyle(fontWeight: FontWeight.w800)),
                const Spacer(),
                Text('$stars/5', style: const TextStyle(color: mint)),
              ],
            ),
            const SizedBox(height: 8),
            Text(text, style: const TextStyle(color: muted)),
          ],
        ),
      ),
    ),
  );
}

class NumberedStep extends StatelessWidget {
  const NumberedStep(this.number, this.text, {super.key});
  final int number;
  final String text;
  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: 12),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CircleAvatar(
          radius: 16,
          backgroundColor: mint,
          child: Text(
            '$number',
            style: const TextStyle(
              color: Colors.black,
              fontWeight: FontWeight.w900,
            ),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.only(top: 5),
            child: Text(text, style: const TextStyle(height: 1.4)),
          ),
        ),
      ],
    ),
  );
}

class MetricAdjust extends StatelessWidget {
  const MetricAdjust({
    super.key,
    required this.label,
    required this.value,
    required this.onMinus,
    required this.onPlus,
  });
  final String label, value;
  final VoidCallback onMinus, onPlus;
  @override
  Widget build(BuildContext context) => Card(
    child: Padding(
      padding: const EdgeInsets.all(12),
      child: Column(
        children: [
          Text(
            label,
            style: const TextStyle(
              color: muted,
              fontSize: 10,
              fontWeight: FontWeight.w800,
            ),
          ),
          Text(
            value,
            style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 18),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              IconButton(onPressed: onMinus, icon: const Icon(Icons.remove)),
              IconButton(onPressed: onPlus, icon: const Icon(Icons.add)),
            ],
          ),
        ],
      ),
    ),
  );
}

class SessionTile extends StatelessWidget {
  const SessionTile({super.key, required this.session, required this.state});
  final RideSession session;
  final AppState state;
  @override
  Widget build(BuildContext context) => Card(
    margin: const EdgeInsets.only(bottom: 10),
    child: ListTile(
      leading: const CircleAvatar(
        backgroundColor: Colors.white10,
        child: Icon(Icons.electric_scooter, color: mint),
      ),
      title: Text(
        DateFormat('EEE, d MMM | HH:mm').format(session.startedAt),
        style: const TextStyle(fontWeight: FontWeight.w800),
      ),
      subtitle: Text(
        '${session.durationSeconds ~/ 60} min | ${session.distanceKm.toStringAsFixed(1)} km | ${session.tricks} tricks',
      ),
      trailing: IconButton(
        onPressed: () => state.deleteSession(session.id),
        icon: const Icon(Icons.delete_outline),
      ),
    ),
  );
}

class TrainingTask extends StatelessWidget {
  const TrainingTask({
    super.key,
    required this.id,
    required this.title,
    required this.state,
    this.challenge = false,
  });
  final String id, title;
  final AppState state;
  final bool challenge;
  @override
  Widget build(BuildContext context) {
    final done = state.completedTraining.contains(id);
    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      child: CheckboxListTile(
        value: done,
        onChanged: (_) => state.toggleTraining(id),
        activeColor: challenge ? coral : mint,
        checkColor: Colors.black,
        title: Text(
          title,
          style: TextStyle(
            fontWeight: FontWeight.w700,
            decoration: done ? TextDecoration.lineThrough : null,
          ),
        ),
        secondary: Icon(
          challenge ? Icons.emoji_events : Icons.checklist,
          color: challenge ? coral : mint,
        ),
      ),
    );
  }
}

class GearCard extends StatelessWidget {
  const GearCard({super.key, required this.item, required this.state});
  final GearItem item;
  final AppState state;
  @override
  Widget build(BuildContext context) {
    final color = item.health > .5
        ? mint
        : item.health > .2
        ? Colors.orange
        : coral;
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                CircleAvatar(
                  backgroundColor: color.withValues(alpha: .15),
                  child: Icon(Icons.settings, color: color),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        item.name,
                        style: const TextStyle(
                          fontWeight: FontWeight.w900,
                          fontSize: 17,
                        ),
                      ),
                      Text(item.category, style: const TextStyle(color: muted)),
                    ],
                  ),
                ),
                PopupMenuButton<String>(
                  onSelected: (v) => v == 'service'
                      ? state.serviceGear(item.id)
                      : state.removeGear(item.id),
                  itemBuilder: (_) => const [
                    PopupMenuItem(
                      value: 'service',
                      child: Text('Mark serviced'),
                    ),
                    PopupMenuItem(value: 'delete', child: Text('Delete')),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 14),
            LinearProgressIndicator(
              value: item.health,
              color: color,
              backgroundColor: Colors.white12,
              minHeight: 8,
              borderRadius: BorderRadius.circular(8),
            ),
            const SizedBox(height: 8),
            Text(
              item.daysRemaining >= 0
                  ? '${item.daysRemaining} days until service'
                  : 'Service overdue by ${-item.daysRemaining} days',
              style: TextStyle(
                color: color,
                fontSize: 12,
                fontWeight: FontWeight.w700,
              ),
            ),
            if (item.notes.isNotEmpty)
              Padding(
                padding: const EdgeInsets.only(top: 8),
                child: Text(item.notes, style: const TextStyle(color: muted)),
              ),
          ],
        ),
      ),
    );
  }
}

class EmptyCard extends StatelessWidget {
  const EmptyCard({
    super.key,
    required this.icon,
    required this.title,
    required this.body,
  });
  final IconData icon;
  final String title, body;
  @override
  Widget build(BuildContext context) => Card(
    child: Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        children: [
          Icon(icon, size: 46, color: mint),
          const SizedBox(height: 12),
          Text(
            title,
            textAlign: TextAlign.center,
            style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 18),
          ),
          const SizedBox(height: 6),
          Text(
            body,
            textAlign: TextAlign.center,
            style: const TextStyle(color: muted, height: 1.4),
          ),
        ],
      ),
    ),
  );
}
