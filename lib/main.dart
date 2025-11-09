import 'package:flutter/material.dart';

void main() {
  runApp(const NavigationLatihanApp());
}

class NavigationLatihanApp extends StatelessWidget {
  const NavigationLatihanApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Latihan Bab 5: Routing',
      theme: ThemeData(primarySwatch: Colors.blue),
      
      // Latihan 2: Named Routes Didefinisikan di sini
      initialRoute: '/',
      routes: {
        '/': (context) => const NavigationTabsPage(),
        '/named_about': (context) => const AboutPageNamed(),
        '/named_contact': (context) => const ContactPageNamed(),
      },
    );
  }
}

// Halaman Utama dengan Tab (Wadah untuk semua Latihan)
class NavigationTabsPage extends StatelessWidget {
  const NavigationTabsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Latihan 5.4 Navigation'),
          bottom: const TabBar(
            tabs: [
              Tab(text: 'Simple'),
              Tab(text: 'Named'),
              Tab(text: 'Dynamic'),
            ],
          ),
        ),
        body: const TabBarView(
          children: [
            Latihan1SimpleNav(),
            Latihan2NamedNav(),
            Latihan3DynamicNav(),
          ],
        ),
      ),
    );
  }
}



class Latihan1SimpleNav extends StatelessWidget {
  const Latihan1SimpleNav({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: ElevatedButton(
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const AboutPageSimple()),
            );
          },
          child: const Text('Go to About Page'),
        ),
      ),
    );
  }
}

class AboutPageSimple extends StatelessWidget {
  const AboutPageSimple({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('About Page (Simple)')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text('Ini adalah Halaman About.'),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const ContactPageSimple()),
                );
              },
              child: const Text('Go to Contact Page'),
            ),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text('Back to Home'),
            ),
          ],
        ),
      ),
    );
  }
}

class ContactPageSimple extends StatelessWidget {
  const ContactPageSimple({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Contact Page (Simple)')),
      body: Center(
        child: ElevatedButton(
          onPressed: () {
            Navigator.pop(context);
          },
          child: const Text('Back to About'),
        ),
      ),
    );
  }
}



class Latihan2NamedNav extends StatelessWidget {
  const Latihan2NamedNav({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: ElevatedButton(
          onPressed: () {
            // Mengirim data menggunakan 'arguments'
            Navigator.pushNamed(
              context,
              '/named_about',
              arguments: 'Pesan Selamat Datang dari Home!', 
            );
          },
          child: const Text('Go to About Page (Named + Data)'),
        ),
      ),
    );
  }
}

class AboutPageNamed extends StatelessWidget {
  const AboutPageNamed({super.key});

  @override
  Widget build(BuildContext context) {
    // Menerima data dari 'arguments'
    final String welcomeMessage = ModalRoute.of(context)!.settings.arguments as String? ?? 'Tidak ada data diterima.';

    return Scaffold(
      appBar: AppBar(title: const Text('About Page (Named)')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(welcomeMessage, style: const TextStyle(fontSize: 16)),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                Navigator.pushNamed(context, '/named_contact');
              },
              child: const Text('Go to Contact Page'),
            ),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text('Back'),
            ),
          ],
        ),
      ),
    );
  }
}

class ContactPageNamed extends StatelessWidget {
  const ContactPageNamed({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Contact Page (Named)')),
      body: Center(
        child: ElevatedButton(
          onPressed: () {
            Navigator.pop(context);
          },
          child: const Text('Back'),
        ),
      ),
    );
  }
}



class Latihan3DynamicNav extends StatefulWidget {
  const Latihan3DynamicNav({super.key});

  @override
  State<Latihan3DynamicNav> createState() => _Latihan3DynamicNavState();
}

class _Latihan3DynamicNavState extends State<Latihan3DynamicNav> {
  final TextEditingController _titleController = TextEditingController();

  void _goToDynamicPage() {
    final String dynamicTitle = _titleController.text.isEmpty ? 'Halaman Dinamis Default' : _titleController.text;

    // Navigasi Dinamis: Membuat halaman baru saat runtime
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => DynamicPageCustom(title: dynamicTitle),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: <Widget>[
          const Text('Latihan 3: Navigasi Dinamis dari Input'),
          const SizedBox(height: 20),
          TextField(
            controller: _titleController,
            decoration: const InputDecoration(
              labelText: 'Judul Halaman Dinamis',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 20),
          ElevatedButton(
            onPressed: _goToDynamicPage,
            child: const Text('Buat & Go to Dynamic Page'),
          ),
        ],
      ),
    );
  }
}

class DynamicPageCustom extends StatelessWidget {
  final String title;
  const DynamicPageCustom({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(title),
      ),
      body: Center(
        child: ElevatedButton(
          onPressed: () {
            Navigator.pop(context);
          },
          child: const Text('Back'),
        ),
      ),
    );
  }
}