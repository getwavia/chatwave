import 'package:flutter/material.dart';
void main() => runApp(const ChatWaveApp());
class UserProfile {
  static String username = '@your_username';
  static String phone = 'Your private number';
  static String privacy = 'hide';
  static String phoneToShow({bool viewerIsContact = false}) {
    if (privacy == 'public') return phone;
    if (privacy == 'contacts' && viewerIsContact) return phone;
    return '🔒 Number hidden';
  }
}
class ChatWaveApp extends StatelessWidget {
  const ChatWaveApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    title: 'CHAT WAVE',
    theme: ThemeData(
      scaffoldBackgroundColor: Colors.white,
      colorScheme: const ColorScheme.light(primary: Color(0xFF075E54)),
      appBarTheme: const AppBarTheme(backgroundColor: Colors.white, foregroundColor: Colors.black, elevation: 0),
    ),
    home: const HomePage(),
  );
}
class HomePage extends StatefulWidget {
  const HomePage({super.key});
  @override
  State<HomePage> createState() => _HomePageState();
}
class _HomePageState extends State<HomePage> {
  int _tab = 0;
  String _filter = 'All';
  final _username = TextEditingController(text: 'your_username');
  String _privacy = 'hide';
  String _note = '';
  final List<Map<String, dynamic>> _people = [
    {'name': 'Aisha', 'user': '@aisha', 'last': 'How far? 🔒', 'time': '10:48 am', 'unread': 1, 'group': false},
    {'name': 'Musa', 'user': '@musa', 'last': 'Bros, WAVE Group sweet o!', 'time': '7:33 am', 'unread': 1, 'group': false},
    {'name': 'WAVE Group', 'user': '@wavegroup', 'last': '~ Musa: Welcome everybody', 'time': 'Yesterday', 'unread': 3, 'group': true},
    {'name': 'WAVIA Support', 'user': '@wavia', 'last': 'Welcome to CHAT WAVE 🌊', 'time': 'Yesterday', 'unread': 0, 'group': false},
  ];
  Widget _chips() {
    final filters = ['All', 'Unread 5', 'Favourites', 'Groups 1'];
    return SizedBox(height: 44, child: ListView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.symmetric(horizontal: 12),
      children: filters.map((f) => Padding(
        padding: const EdgeInsets.only(right: 8),
        child: ChoiceChip(label: Text(f), selected: _filter == f,
          onSelected: (_) => setState(() => _filter = f),
          selectedColor: const Color(0xFFD9FDD3), backgroundColor: Colors.white,
          side: const BorderSide(color: Color(0xFFE5E7EB))),
      )).toList(),
    ));
  }
  Widget _chatsPage() {
    var list = _people;
    if (_filter.startsWith('Unread')) list = _people.where((p) => (p['unread'] as int) > 0).toList();
    if (_filter.startsWith('Groups')) list = _people.where((p) => p['group'] == true).toList();
    return Column(children: [
      Padding(padding: const EdgeInsets.fromLTRB(16, 4, 16, 8), child: TextField(
        decoration: InputDecoration(hintText: 'Search...', prefixIcon: const Icon(Icons.search),
          filled: true, fillColor: const Color(0xFFF0F2F5),
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(28), borderSide: BorderSide.none),
          contentPadding: EdgeInsets.zero),
      )),
      _chips(),
      const ListTile(leading: Icon(Icons.archive_outlined), title: Text('Archived', style: TextStyle(fontWeight: FontWeight.w600))),
      Expanded(child: ListView.builder(
        itemCount: list.length,
        itemBuilder: (_, i) {
          final p = list[i];
          final unread = p['unread'] as int;
          return ListTile(
            leading: CircleAvatar(radius: 26, backgroundColor: const Color(0xFF075E54),
              child: Icon(p['group'] == true ? Icons.group : Icons.person, color: Colors.white)),
            title: Text(p['name'] as String, style: const TextStyle(fontWeight: FontWeight.w600)),
            subtitle: Text(p['last'] as String, maxLines: 1, overflow: TextOverflow.ellipsis),
            trailing: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
              Text(p['time'] as String, style: TextStyle(fontSize: 12, color: unread > 0 ? const Color(0xFF25D366) : Colors.grey)),
              const SizedBox(height: 4),
              if (unread > 0) CircleAvatar(radius: 10, backgroundColor: const Color(0xFF25D366),
                child: Text('$unread', style: const TextStyle(fontSize: 11, color: Colors.white))),
            ]),
            onTap: () => Navigator.push(context, MaterialPageRoute(
              builder: (_) => ChatScreen(name: p['name'] as String, user: p['user'] as String))),
          );
        },
      )),
    ]);
  }
  Widget _updatesPage() => ListView(children: const [
    Padding(padding: EdgeInsets.all(16), child: Text('Status', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold))),
    ListTile(leading: CircleAvatar(radius: 26, child: Icon(Icons.person)),
      title: Text('My Status', style: TextStyle(fontWeight: FontWeight.w600)),
      subtitle: Text('Tap to add status update'),
      trailing: Icon(Icons.add_circle, color: Color(0xFF25D366))),
    ListTile(leading: CircleAvatar(radius: 26, backgroundColor: Color(0xFF25D366), child: Icon(Icons.person, color: Colors.white)),
      title: Text('Aisha'), subtitle: Text('10 minutes ago')),
    ListTile(leading: CircleAvatar(radius: 26, backgroundColor: Color(0xFF25D366), child: Icon(Icons.person, color: Colors.white)),
      title: Text('Musa'), subtitle: Text('1 hour ago')),
    Divider(),
    Padding(padding: EdgeInsets.all(16), child: Text('Channels', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold))),
    ListTile(leading: CircleAvatar(child: Icon(Icons.campaign)),
      title: Text('WAVIA Official'), subtitle: Text('CHAT WAVE news 🌊')),
  ]);
  Widget _simple(String title, String body, IconData icon) => Center(child: Padding(
    padding: const EdgeInsets.all(24),
    child: Column(mainAxisSize: MainAxisSize.min, children: [
      Icon(icon, size: 64, color: const Color(0xFF075E54)),
      const SizedBox(height: 16),
      Text(title, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
      const SizedBox(height: 8),
      Text(body, textAlign: TextAlign.center),
    ]),
  ));
  Widget _privatePage() => ListView(padding: const EdgeInsets.all(16), children: [
    ListTile(leading: const CircleAvatar(child: Icon(Icons.person)),
      title: Text(UserProfile.username), subtitle: Text(UserProfile.phoneToShow())),
    const Divider(),
    const Text('Your number na your private, no be public.',
      style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFF075E54))),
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
    ElevatedButton(
      style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF25D366), foregroundColor: Colors.white),
      onPressed: () => setState(() {
        UserProfile.username = '@${_username.text.trim().toLowerCase()}';
        UserProfile.privacy = _privacy;
        _note = '✅ Saved! You be ${UserProfile.username}\nStranger go see: ${UserProfile.phoneToShow()}';
      }),
      child: const Text('Save Chat Private'),
    ),
    const SizedBox(height: 12),
    Text(_note, style: const TextStyle(color: Colors.green, fontSize: 16)),
  ]);
  Widget _toolsPage() => ListView(children: const [
    ListTile(leading: Icon(Icons.store), title: Text('🛍️ Shop Status'), subtitle: Text('Price + Chat to Buy')),
    ListTile(leading: Icon(Icons.group), title: Text('👑 WAVE Groups'), subtitle: Text('Announcement + Chat, transfer ownership')),
    ListTile(leading: Icon(Icons.business), title: Text('🏢 Business Tools'), subtitle: Text('Catalogue, labels, quick replies')),
  ]);
  @override
  Widget build(BuildContext context) {
    final titles = ['CHAT WAVE', 'Calls', 'Updates', 'Private', 'Tools'];
    final pages = [_chatsPage(), _simple('Calls', 'Voice and video call go dey here', Icons.call),
      _updatesPage(), _privatePage(), _toolsPage()];
    return Scaffold(
      appBar: AppBar(
        title: Text(titles[_tab], style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 24)),
        actions: [
          IconButton(icon: const Icon(Icons.camera_alt_outlined), onPressed: () {}),
          IconButton(icon: const Icon(Icons.more_vert), onPressed: () {}),
        ],
      ),
      body: pages[_tab],
      floatingActionButton: _tab == 0
        ? Column(mainAxisSize: MainAxisSize.min, children: [
            FloatingActionButton(heroTag: 'ai', backgroundColor: Colors.white,
              onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const AiScreen())),
              child: const Icon(Icons.auto_awesome, color: Colors.purple)),
            const SizedBox(height: 12),
            FloatingActionButton(heroTag: 'newchat', backgroundColor: const Color(0xFF25D366),
              onPressed: () {}, child: const Icon(Icons.add_comment, color: Colors.white)),
          ])
        : null,
      bottomNavigationBar: NavigationBar(
        selectedIndex: _tab,
        onDestinationSelected: (i) => setState(() => _tab = i),
        destinations: const [
          NavigationDestination(icon: Badge(label: Text('5'), child: Icon(Icons.chat_bubble_outline)), label: 'Chats'),
          NavigationDestination(icon: Icon(Icons.call_outlined), label: 'Calls'),
          NavigationDestination(icon: Badge(child: Icon(Icons.circle_outlined)), label: 'Updates'),
          NavigationDestination(icon: Icon(Icons.lock_outline), label: 'Private'),
          NavigationDestination(icon: Icon(Icons.storefront_outlined), label: 'Tools'),
        ],
      ),
    );
  }
}
class Bubble extends StatelessWidget {
  final bool me;
  final String text;
  const Bubble({super.key, required this.me, required this.text});
  @override
  Widget build(BuildContext context) => Align(
    alignment: me ? Alignment.centerRight : Alignment.centerLeft,
    child: Container(
      margin: const EdgeInsets.symmetric(vertical: 3),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      constraints: BoxConstraints(maxWidth: MediaQuery.of(context).size.width * 0.75),
      decoration: BoxDecoration(
        color: me ? const Color(0xFFD9FDD3) : Colors.white,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Text(text, style: const TextStyle(fontSize: 16)),
    ),
  );
}
class AiScreen extends StatefulWidget {
  const AiScreen({super.key});
  @override
  State<AiScreen> createState() => _AiScreenState();
}
class _AiScreenState extends State<AiScreen> {
  final _msg = TextEditingController();
  final List<Map<String, dynamic>> _messages = [
    {'me': false, 'text': 'How far 👋 Na WAVIA AI be this.\nAsk me anything, or type: translate to Hausa'},
  ];
  void _send() {
    final text = _msg.text.trim();
    if (text.isEmpty) return;
    setState(() { _messages.add({'me': true, 'text': text}); _msg.clear(); });
    final lower = text.toLowerCase();
    String reply = 'I don hear you ✅ Real AI brain go connect for next phase.';
    if (lower.contains('hausa')) reply = 'Hausa: Sannu, yaya kake?';
    if (lower.contains('yoruba')) reply = 'Yoruba: Bawo ni?';
    if (lower.contains('igbo')) reply = 'Igbo: Ndewo, kedu ka ị mere?';
    if (lower.contains('pidgin')) reply = 'Pidgin: How far, how body?';
    Future.delayed(const Duration(seconds: 1), () {
      if (mounted) setState(() => _messages.add({'me': false, 'text': reply}));
    });
  }
  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: const Color(0xFFECE5DD),
    appBar: AppBar(
      backgroundColor: Colors.purple,
      foregroundColor: Colors.white,
      title: const Row(children: [
        Icon(Icons.auto_awesome),
        SizedBox(width: 10),
        Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text('WAVIA AI', style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold)),
          Text('Translate • Write • Business help', style: TextStyle(fontSize: 12)),
        ]),
      ]),
    ),
    body: Column(children: [
      Expanded(child: ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: _messages.length,
        itemBuilder: (_, i) => Bubble(me: _messages[i]['me'] as bool, text: _messages[i]['text'] as String),
      )),
      Padding(padding: const EdgeInsets.all(8), child: Row(children: [
        Expanded(child: TextField(controller: _msg,
          decoration: InputDecoration(hintText: 'Ask WAVIA AI...', filled: true, fillColor: Colors.white,
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(28), borderSide: BorderSide.none)),
          onSubmitted: (_) => _send())),
        const SizedBox(width: 6),
        CircleAvatar(backgroundColor: Colors.purple,
          child: IconButton(icon: const Icon(Icons.send, color: Colors.white), onPressed: _send)),
      ])),
    ]),
  );
}
class ChatScreen extends StatefulWidget {
  final String name;
  final String user;
  const ChatScreen({super.key, required this.name, required this.user});
  @override
  State<ChatScreen> createState() => _ChatScreenState();
}
class _ChatScreenState extends State<ChatScreen> {
  final _msg = TextEditingController();
  late List<Map<String, dynamic>> _messages;
  @override
  void initState() {
    super.initState();
    _messages = [
      {'me': false, 'text': 'How far? Na ${widget.name} be this 👋'},
      {'me': false, 'text': 'I see your ${UserProfile.username}, your number hidden 🔒'},
    ];
  }
  void _send() {
    if (_msg.text.trim().isEmpty) return;
    setState(() { _messages.add({'me': true, 'text': _msg.text.trim()}); _msg.clear(); });
    Future.delayed(const Duration(seconds: 1), () {
      if (mounted) setState(() => _messages.add({'me': false, 'text': 'I don see am ✅'}));
    });
  }
  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: const Color(0xFFECE5DD),
    appBar: AppBar(
      backgroundColor: const Color(0xFF075E54),
      foregroundColor: Colors.white,
      title: Row(children: [
        const CircleAvatar(child: Icon(Icons.person)),
        const SizedBox(width: 10),
        Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(widget.name, style: const TextStyle(fontSize: 17, fontWeight: FontWeight.bold)),
          Text('${widget.user} • online • 🔒 hidden', style: const TextStyle(fontSize: 12)),
        ]),
      ]),
      actions: [
        IconButton(icon: const Icon(Icons.videocam), onPressed: () {}),
        IconButton(icon: const Icon(Icons.call), onPressed: () {}),
        IconButton(icon: const Icon(Icons.more_vert), onPressed: () {}),
      ],
    ),
    body: Column(children: [
      Expanded(child: ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: _messages.length,
        itemBuilder: (_, i) => Bubble(me: _messages[i]['me'] as bool, text: _messages[i]['text'] as String),
      )),
      Padding(padding: const EdgeInsets.all(8), child: Row(children: [
        Expanded(child: TextField(controller: _msg,
          decoration: InputDecoration(hintText: 'Message',
            prefixIcon: const Icon(Icons.emoji_emotions_outlined),
            suffixIcon: const Icon(Icons.attach_file),
            filled: true, fillColor: Colors.white,
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(28), borderSide: BorderSide.none)),
          onSubmitted: (_) => _send())),
        const SizedBox(width: 6),
        CircleAvatar(backgroundColor: const Color(0xFF25D366),
          child: IconButton(icon: const Icon(Icons.send, color: Colors.white), onPressed: _send)),
      ])),
    ]),
  );
}
