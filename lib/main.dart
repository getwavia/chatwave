import 'package:flutter/material.dart';

void main() => runApp(const ChatWaveApp());

class UserProfile {
  static String username = '@yourname';
  static String phone = '+234 803 123 4567';
  static String privacy = 'hide';
  static String phoneToShow({bool viewerIsContact = false}) {
    if (privacy == 'public') return phone;
    if (privacy == 'contacts' && viewerIsContact) return phone;
    return '🔒 Number hidden';
  }
  static String profileText({bool viewerIsContact = false}) =>
      '$username\n${phoneToShow(viewerIsContact: viewerIsContact)}';
}

class ChatWaveApp extends StatelessWidget {
  const ChatWaveApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'CHAT WAVE',
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: const Color(0xFF0F172A),
        colorScheme: const ColorScheme.dark(primary: Color(0xFF2563EB)),
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _tab = 0;
  final _msg = TextEditingController();
  final List<String> _chats = ['Aisha: How far? 🔒 @aisha', 'Musa: Bros, WAVE Group sweet o!'];
  final _username = TextEditingController(text: 'yourname');
  String _privacy = 'hide';
  String _preview = '';
  String _note = '';

  void _savePrivate() {
    final name = _username.text.trim().replaceAll('@', '').replaceAll(' ', '_').toLowerCase();
    if (name.length < 3) { setState(() => _note = 'Username too short'); return; }
    UserProfile.username = '@$name';
    UserProfile.privacy = _privacy;
    setState(() {
      _note = '✅ Saved! You be ${UserProfile.username}';
      _preview = 'Stranger go see:\n${UserProfile.profileText()}\n\nContact go see:\n${UserProfile.profileText(viewerIsContact: true)}';
    });
  }

  Widget _chatsPage() => Column(children: [
        Expanded(child: ListView.builder(
          itemCount: _chats.length,
          itemBuilder: (_, i) => ListTile(
            leading: CircleAvatar(child: Text(_chats[i][0])),
            title: Text(_chats[i]),
          ),
        )),
        Padding(padding: const EdgeInsets.all(8), child: Row(children: [
          Expanded(child: TextField(controller: _msg, decoration: const InputDecoration(hintText: 'Message...', border: OutlineInputBorder()))),
          IconButton(icon: const Icon(Icons.send), onPressed: () {
            if (_msg.text.trim().isEmpty) return;
            setState(() { _chats.add('You ${UserProfile.username}: ${_msg.text}'); _msg.clear(); });
          }),
        ])),
      ]);

  Widget _privatePage() => ListView(padding: const EdgeInsets.all(16), children: [
        const Text('Your number na your private, no be public.',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.blue)),
        const SizedBox(height: 16),
        TextField(controller: _username,
            decoration: const InputDecoration(labelText: 'Pick your @username', prefixText: '@', border: OutlineInputBorder())),
        const SizedBox(height: 16),
        const Text('Who fit see my number?', style: TextStyle(fontWeight: FontWeight.bold)),
        RadioListTile<String>(value: 'hide', groupValue: _privacy,
            onChanged: (v) => setState(() => _privacy = v!), title: const Text('🔒 Hide am - Nobody see my number')),
        RadioListTile<String>(value: 'contacts', groupValue: _privacy,
            onChanged: (v) => setState(() => _privacy = v!), title: const Text('👥 Show to my contacts only')),
        RadioListTile<String>(value: 'public', groupValue: _privacy,
            onChanged: (v) => setState(() => _privacy = v!), title: const Text('📢 Showcase public - Seller')),
        ElevatedButton(onPressed: _savePrivate, child: const Text('Save Chat Private')),
        OutlinedButton(
            onPressed: () => setState(() => _note = '📲 Shared: ${UserProfile.phone}\nNa only this person go see am'),
            child: const Text('Share My Number to this person')),
        const SizedBox(height: 16),
        Text(_note, style: const TextStyle(color: Colors.orange)),
        const SizedBox(height: 8),
        Text(_preview, style: const TextStyle(color: Colors.green, fontSize: 16)),
      ]);

  Widget _simplePage(String title, String body) => Center(
        child: Padding(padding: const EdgeInsets.all(24),
            child: Text('$title\n\n$body', textAlign: TextAlign.center, style: const TextStyle(fontSize: 18))),
      );

  @override
  Widget build(BuildContext context) {
    final pages = [
      _chatsPage(),
      _privatePage(),
      _simplePage('🌍 Translate + AI', 'Type @AI translate to Hausa, Yoruba, Igbo, Pidgin'),
      _simplePage('👑 WAVE Groups', 'Announcement + Chat\nTransfer Ownership, group never die'),
      _simplePage('🛍️ Shop Status', 'Price + Chat to Buy\nStatus wey no expire'),
    ];
    return Scaffold(
      appBar: AppBar(title: const Text('CHAT WAVE 🌊')),
      body: pages[_tab],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _tab,
        onTap: (i) => setState(() => _tab = i),
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.chat), label: 'Chats'),
          BottomNavigationBarItem(icon: Icon(Icons.lock), label: 'Private'),
          BottomNavigationBarItem(icon: Icon(Icons.translate), label: 'AI'),
          BottomNavigationBarItem(icon: Icon(Icons.group), label: 'Groups'),
          BottomNavigationBarItem(icon: Icon(Icons.store), label: 'Shop'),
        ],
      ),
    );
  }
}
