import 'package:flutter/material.dart';

void main() {
  runApp(const FutureHuman());
}



class FutureHuman extends StatefulWidget {
  const FutureHuman({super.key});

  @override
  State<FutureHuman> createState() => _FutureHumanState();
}

class _FutureHumanState extends State<FutureHuman> {
  ThemeMode mode = ThemeMode.dark;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Future Human V1',
      theme: ThemeData.light(),
      darkTheme: ThemeData.dark(),
      themeMode: mode,
      home: Stack(
        children: [
          const Dashboard(),
          Positioned(
            bottom: 20,
            right: 20,
            child: Material(
              child: PopupMenuButton<ThemeMode>(
                icon: const Icon(Icons.brightness_6),
                onSelected: (value) {
                  setState(() => mode = value);
                },
                itemBuilder: (context) => const [
                  PopupMenuItem(
                    value: ThemeMode.light,
                    child: Text('Light Mode'),
                  ),
                  PopupMenuItem(
  value: ThemeMode.dark,
                    child: Text('Dark Mode'),
                  ),
                  PopupMenuItem(
                    value: ThemeMode.system,
                    child: Text('System Default'),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
}

class Dashboard extends StatefulWidget {
  const Dashboard({super.key});

  @override
  State<Dashboard> createState() => _DashboardState();
}

class _DashboardState extends State<Dashboard> {
  bool malayalam = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.surface,
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.surface,
        title: const Text('Future Human V1'),
        actions: [
          TextButton(
            onPressed: () {
              setState(() {
                malayalam = !malayalam;
              });
            },
            child: Text(
              malayalam ? 'English' : 'മലയാളം',
              style: const TextStyle(),
          
              ),
            ),
          ),
        ],
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            const SizedBox(height: 20),
            const Icon(
              Icons.hub_outlined,
              color: Colors.cyanAccent,
              size: 80,
            ),
            const SizedBox(height: 20),
            const Text(
              'FUTURE HUMAN',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: Colors.cyanAccent,
              ),
            ),
            const SizedBox(height: 12),
            Text(
              malayalam
                  ? 'സ്വാഗതം, Ghost'
                  : 'Welcome, Ghost',
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 20),
            ),
            const SizedBox(height: 30),
            feature(
              Icons.smart_toy_outlined,
              'AI Assistant',
              'എഐ അസിസ്റ്റന്റ്',
            ),
            feature(
              Icons.fitness_center,
              'Fitness Coach',
              'ഫിറ്റ്നസ് കോച്ച്',
            ),
            feature(
              Icons.psychology,
              'Brain Science',
              'മസ്തിഷ്ക ശാസ്ത്രം',
            ),
            feature(
              Icons.code,
              'App Development',
              'ആപ്പ് നിർമ്മാണം',
            ),
            feature(
              Icons.restaurant,
              'Nutrition',
              'പോഷകാഹാരം',
            ),
            feature(
              Icons.settings,
              'Settings',
              'ക്രമീകരണങ്ങൾ',
            ),
          ],
        ),
      ),
    );
  }

  Widget feature(
    IconData icon,
    String english,
    String mal,
  ) {
    return Card(
      color: const Color(0xFF15243D),
      margin: const EdgeInsets.only(bottom: 14),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.all(12),
        leading: Icon(
          icon,
          color: Colors.cyanAccent,
          size: 32,
        ),
        title: Text(
          malayalam ? mal : english,
          style: const TextStyle(fontSize: 18),
        ),
        trailing: const Icon(
          Icons.arrow_forward_ios,
          size: 16,
        ),
        onTap: () {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                malayalam
                    ? '$mal ഉടൻ ലഭ്യമാകും'
                    : '$english coming soon',
              ),
            ),
          );
        },
      ),
    );
  }
}
