import 'package:flutter/material.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  int selected = 0;
  static const titles = ['Dashboard', 'Game history', 'Player profile'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8FAF8),
      appBar: AppBar(
        automaticallyImplyLeading: false,
        centerTitle: false,
        backgroundColor: Colors.transparent,
        title: Text(
          titles[selected],
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: SafeArea(
        child: Align(
          alignment: Alignment.topCenter,
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 620),
            child: ListView(
              key: PageStorageKey(selected),
              padding: const EdgeInsets.all(16),
              children: [
                if (selected != 1) ...[
                  Container(
                    padding: const EdgeInsets.all(22),
                    decoration: BoxDecoration(
                      color: const Color(0xFF174A39),
                      borderRadius: BorderRadius.circular(24),
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                selected == 0
                                    ? 'Welcome back, Nepali103'
                                    : 'Rix Prajapati',
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(height: 16),
                              const Text(
                                '1,284',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 36,
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                              const Text(
                                'Rapid rating',
                                style: TextStyle(color: Color(0xFFCCEAD9)),
                              ),
                            ],
                          ),
                        ),
                        Image.asset('assets/images/chess_logo.png', width: 74),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),
                  const Text(
                    'Weekly goal',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 10),
                  LinearProgressIndicator(
                    semanticsLabel: 'Weekly game goal',
                    value: games.length / 7,
                    minHeight: 9,
                    borderRadius: const BorderRadius.all(Radius.circular(6)),
                  ),
                  const SizedBox(height: 8),
                  Text('${games.length} of 7 games played'),
                  const SizedBox(height: 16),
                ],
                if (selected == 2) ...[
                  const ListTile(
                    leading: Icon(Icons.local_fire_department_outlined),
                    title: Text('Practice streak'),
                    trailing: Text('4 days'),
                  ),
                  const ListTile(
                    leading: Icon(Icons.timer_outlined),
                    title: Text('Favorite format'),
                    trailing: Text('Rapid'),
                  ),
                ] else ...[
                  if (selected == 0)
                    Row(
                      children: [
                        const Expanded(
                          child: Text(
                            'Recent games',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        TextButton(
                          onPressed: () => setState(() => selected = 1),
                          child: const Text('See all'),
                        ),
                      ],
                    ),
                  for (final (name, detail, result) in games.take(
                    selected == 0 ? 3 : games.length,
                  ))
                    Card(
                      color: Colors.white,
                      elevation: 0,
                      child: ListTile(
                        leading: CircleAvatar(child: Text(name[0])),
                        title: Text(name),
                        subtitle: Text(detail),
                        trailing: Text(
                          result,
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: switch (result) {
                              'Won' => const Color(0xFF245E49),
                              'Lost' => const Color(0xFFA43D33),
                              _ => Colors.blueGrey.shade700,
                            },
                          ),
                        ),
                      ),
                    ),
                ],
              ],
            ),
          ),
        ),
      ),
      bottomNavigationBar: NavigationBar(
        indicatorColor: const Color(0xFFCCEAD9),
        selectedIndex: selected,
        onDestinationSelected: (index) => setState(() => selected = index),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home),
            label: 'Home',
          ),
          NavigationDestination(icon: Icon(Icons.history), label: 'Games'),
          NavigationDestination(
            icon: Icon(Icons.person_outline),
            selectedIcon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}

const games = [
  ('Nelish', 'Rapid / Today', 'Won'),
  ('Rix', 'Blitz / Today', 'Draw'),
  ('Rix', 'Rapid / Yesterday', 'Lost'),
  ('Alex', 'Rapid / 2 days ago', 'Won'),
  ('Jay', 'Blitz / 3 days ago', 'Won'),
  ('Suraj', 'Blitz / 4 days ago', 'Won'),
];
