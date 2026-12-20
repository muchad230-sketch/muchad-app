import 'dart:math';
import 'package:flutter/material.dart';
void main() => runApp(const MuchadApp());
class MuchadApp extends StatelessWidget {
  const MuchadApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'MUCHAD',
      theme: ThemeData.dark(useMaterial3: true).copyWith(
        scaffoldBackgroundColor: Colors.black,
        colorScheme: const ColorScheme.dark(primary: Colors.amber),
      ),
      home: const Home(),
    );
  }
}
class Home extends StatefulWidget {
  const Home({super.key});
  @override
  State<Home> createState() => _HomeState();
}
class _HomeState extends State<Home> {
  String result = 'Hitamo tool ushaka';
  final passCtrl = TextEditingController();
  final quotes = [
    'Urukundo nyarwo ntirurangira.',
    'Wowe uri umutima wanjye.',
    'By Muchad, For The World',
    'Ndagukunda kuruta ejo.',
  ];
  void generate() {
    const chars = 'ABCDEFGHJKLMNPQRSTUVWXYZabcdefghijkmnpqrstuvwxyz23456789@#%!';
    final r = Random.secure();
    setState(() {
      result = List.generate(16, (i) => chars[r.nextInt(chars.length)]).join();
    });
  }
  void check() {
    final p = passCtrl.text;
    var s = 0;
    if (p.length >= 8) s++;
    if (p.length >= 12) s++;
    if (RegExp(r'[A-Z]').hasMatch(p)) s++;
    if (RegExp(r'[0-9]').hasMatch(p)) s++;
    if (RegExp(r'[^A-Za-z0-9]').hasMatch(p)) s++;
    setState(() {
      result = s <= 2 ? 'Password yawe ni intege nke!' : s <= 4 ? 'Password yawe iri hagati.' : 'Password yawe ni ikomeye cyane!';
    });
  }
  Widget btn(String t, IconData i, VoidCallback f) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: FilledButton.icon(
        onPressed: f,
        icon: Icon(i),
        label: Text(t),
        style: FilledButton.styleFrom(
          backgroundColor: Colors.amber,
          foregroundColor: Colors.black,
          minimumSize: const Size(double.infinity, 56),
        ),
      ),
    );
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.black,
        title: const Text('MUCHAD', style: TextStyle(color: Colors.amber, fontWeight: FontWeight.bold)),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const Text('👑', style: TextStyle(fontSize: 70)),
            const Text('BY MUCHAD', style: TextStyle(fontSize: 34, fontWeight: FontWeight.bold, color: Colors.amber)),
            const Text('For The World', style: TextStyle(color: Colors.white70)),
            const SizedBox(height: 24),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(color: Colors.white10, borderRadius: BorderRadius.circular(16), border: Border.all(color: Colors.amber)),
              child: SelectableText(result, textAlign: TextAlign.center, style: const TextStyle(fontSize: 19)),
            ),
            const SizedBox(height: 20),
            btn('Kora Password Nshya', Icons.key, generate),
            TextField(
              controller: passCtrl,
              obscureText: true,
              decoration: const InputDecoration(labelText: 'Andika password yawe', border: OutlineInputBorder()),
            ),
            btn('Reba Imbaraga za Password', Icons.shield, check),
            btn('Amagambo y Urukundo', Icons.favorite, () {
              setState(() {
                result = quotes[Random().nextInt(quotes.length)];
              });
            }),
            const SizedBox(height: 16),
            const Text('Made by Muchad', style: TextStyle(color: Colors.amber)),
          ],
        ),
      ),
    );
  }
}
