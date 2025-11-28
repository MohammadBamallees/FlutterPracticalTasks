import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'BottomNav Assignment',
      theme: ThemeData.light(),
      darkTheme: ThemeData.dark().copyWith(
        inputDecorationTheme: InputDecorationTheme(
          border: OutlineInputBorder(),
        ),
      ),
      themeMode: ThemeMode.dark, // FORCE dark mode
      home: BottomNavExample(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class BottomNavExample extends StatefulWidget {
  @override
  _BottomNavExampleState createState() => _BottomNavExampleState();
}

class _BottomNavExampleState extends State<BottomNavExample> {
  int _currentIndex = 0;

  final List<Widget> _pages = [
    HomePage(),
    SearchPage(),
    SettingsPage(),
    AccountPage(),
  ];

  final List<String> _titles = [
    'الرئيسية',
    'بحث',
    'الإعدادات',
    'الحساب',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_titles[_currentIndex]),
        centerTitle: true,
      ),
      body: _pages[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        currentIndex: _currentIndex,
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Theme.of(context).colorScheme.secondary,
        unselectedItemColor: Colors.grey[400],
        onTap: (i) => setState(() => _currentIndex = i),
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'الرئيسية'),
          BottomNavigationBarItem(icon: Icon(Icons.search), label: 'بحث'),
          BottomNavigationBarItem(icon: Icon(Icons.settings), label: 'إعدادات'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'حساب'),
        ],
      ),
    );
  }
}

/* ===== HomePage: حقلان نص وزر يطبع قيمة الحقل الأول في الحقل الثاني ===== */
class HomePage extends StatefulWidget {
  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final TextEditingController _firstController = TextEditingController();
  final TextEditingController _secondController = TextEditingController();

  @override
  void dispose() {
    _firstController.dispose();
    _secondController.dispose();
    super.dispose();
  }

  void _copyText() {
    setState(() {
      _secondController.text = _firstController.text;
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('تم نسخ النص إلى الحقل الثاني')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        children: [
          TextField(
            controller: _firstController,
            decoration: InputDecoration(
              labelText: 'الحقل الأول',
              hintText: 'اكتب هنا...',
            ),
          ),
          SizedBox(height: 16),
          TextField(
            controller: _secondController,
            decoration: InputDecoration(
              labelText: 'الحقل الثاني',
              hintText: 'الحقل الذي سيستقبل النص',
            ),
          ),
          SizedBox(height: 20),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: _copyText,
              icon: Icon(Icons.copy),
              label: Text('انسخ من الأول إلى الثاني'),
            ),
          ),
        ],
      ),
    );
  }
}

/* ===== SearchPage: ListView مع عدة ListTile ===== */
class SearchPage extends StatelessWidget {
  final List<String> items = List.generate(20, (i) => 'عنصر رقم ${i + 1}');

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      itemCount: items.length,
      separatorBuilder: (_, __) => Divider(height: 1),
      itemBuilder: (context, index) {
        return ListTile(
          leading: CircleAvatar(child: Text('${index + 1}')),
          title: Text(items[index]),
          subtitle: Text('معلومة إضافية للعنصر ${index + 1}'),
          trailing: Icon(Icons.arrow_forward_ios, size: 16),
          onTap: () {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text('ضغطت على ${items[index]}')),
            );
          },
        );
      },
    );
  }
}

/* ===== SettingsPage & AccountPage ===== */
class SettingsPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: EdgeInsets.all(16),
      children: [
        SwitchListTile(
          value: true,
          onChanged: (_) {},
          title: Text('مثال تفعيل'),
        ),
        ListTile(
          title: Text('عن التطبيق'),
          subtitle: Text('نسخة 1.0'),
        ),
      ],
    );
  }
}

class AccountPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          CircleAvatar(radius: 44, child: Icon(Icons.person, size: 44)),
          SizedBox(height: 12),
          Text(
            'اسم المستخدم',
            style: Theme.of(context).textTheme.titleLarge, // <-- محدث
          ),
          SizedBox(height: 6),
          Text('user@example.com'),
        ],
      ),
    );
  }
}
