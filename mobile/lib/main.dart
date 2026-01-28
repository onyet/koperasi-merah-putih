import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'src/providers/user_provider.dart';
import 'src/providers/notification_provider.dart';
import 'src/screens/splash_screen.dart';
import 'src/screens/login_screen.dart';
import 'src/screens/register_screen.dart';
import 'src/screens/home_screen.dart';
import 'src/screens/tabungan_screen.dart';
import 'src/screens/history_transaction_screen.dart';
import 'src/screens/scan_screen.dart';
import 'src/screens/savings_detail_screen.dart';
import 'src/screens/change_pin_screen.dart';
import 'src/screens/rules_screen.dart';
import 'src/screens/contact_screen.dart';
import 'src/screens/help_screen.dart';
import 'src/screens/terms_screen.dart';
import 'src/screens/personal_data_screen.dart';
import 'src/screens/address_screen.dart';
import 'src/screens/dana_umum_screen.dart';
import 'src/screens/struk_screen.dart';
import 'src/screens/pinjaman_screen.dart';
import 'src/screens/lainnya_screen.dart';
import 'src/screens/notification_screen.dart';
import 'src/models/savings_model.dart';

void main() {
  runApp(const KDMPApp());
}

class KDMPApp extends StatelessWidget {
  const KDMPApp({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = ThemeData(
      primaryColor: const Color(0xFF059669),
      colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF059669)),
      fontFamily: 'PlusJakartaSans',
      useMaterial3: true,
    );

    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => UserProvider()),
        ChangeNotifierProvider(create: (_) => NotificationProvider()),
      ],
      child: MaterialApp(
        title: 'Koperasi Merah Putih',
        theme: theme,
        debugShowCheckedModeBanner: false,
        initialRoute: SplashScreen.routeName,
        onGenerateRoute: (settings) {
          if (settings.name == SavingsDetailScreen.routeName) {
            final savingsType = settings.arguments as SavingsType;
            return MaterialPageRoute(
              builder: (_) => SavingsDetailScreen(savingsType: savingsType),
            );
          }
          return null;
        },
        routes: {
          SplashScreen.routeName: (_) => const SplashScreen(),
          LoginScreen.routeName: (_) => const LoginScreen(),
          RegisterScreen.routeName: (_) => const RegisterScreen(),
          HomeScreen.routeName: (_) => const HomeScreen(),
          TabunganScreen.routeName: (_) => const TabunganScreen(),
          // History
          HistoryTransactionScreen.routeName: (_) => const HistoryTransactionScreen(),
          // Scan QR
          QrScanScreen.routeName: (_) => const QrScanScreen(),
          // Profile
          ChangePinScreen.routeName: (_) => const ChangePinScreen(),
          RulesScreen.routeName: (_) => const RulesScreen(),
          ContactScreen.routeName: (_) => const ContactScreen(),
          HelpScreen.routeName: (_) => const HelpScreen(),
          TermsScreen.routeName: (_) => const TermsScreen(),
          PersonalDataScreen.routeName: (_) => const PersonalDataScreen(),
          AddressScreen.routeName: (_) => const AddressScreen(),
          // Services
          DanaUmumScreen.routeName: (_) => const DanaUmumScreen(),
          StrukScreen.routeName: (_) => const StrukScreen(),
          PinjamanScreen.routeName: (_) => const PinjamanScreen(),
          LainnyaScreen.routeName: (_) => const LainnyaScreen(),
          NotificationScreen.routeName: (_) => const NotificationScreen(),
        },
      ),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  // This widget is the home page of your application. It is stateful, meaning
  // that it has a State object (defined below) that contains fields that affect
  // how it looks.

  // This class is the configuration for the state. It holds the values (in this
  // case the title) provided by the parent (in this case the App widget) and
  // used by the build method of the State. Fields in a Widget subclass are
  // always marked "final".

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int _counter = 0;

  void _incrementCounter() {
    setState(() {
      // This call to setState tells the Flutter framework that something has
      // changed in this State, which causes it to rerun the build method below
      // so that the display can reflect the updated values. If we changed
      // _counter without calling setState(), then the build method would not be
      // called again, and so nothing would appear to happen.
      _counter++;
    });
  }

  @override
  Widget build(BuildContext context) {
    // This method is rerun every time setState is called, for instance as done
    // by the _incrementCounter method above.
    //
    // The Flutter framework has been optimized to make rerunning build methods
    // fast, so that you can just rebuild anything that needs updating rather
    // than having to individually change instances of widgets.
    return Scaffold(
      appBar: AppBar(
        // TRY THIS: Try changing the color here to a specific color (to
        // Colors.amber, perhaps?) and trigger a hot reload to see the AppBar
        // change color while the other colors stay the same.
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        // Here we take the value from the MyHomePage object that was created by
        // the App.build method, and use it to set our appbar title.
        title: Text(widget.title),
      ),
      body: Center(
        // Center is a layout widget. It takes a single child and positions it
        // in the middle of the parent.
        child: Column(
          // Column is also a layout widget. It takes a list of children and
          // arranges them vertically. By default, it sizes itself to fit its
          // children horizontally, and tries to be as tall as its parent.
          //
          // Column has various properties to control how it sizes itself and
          // how it positions its children. Here we use mainAxisAlignment to
          // center the children vertically; the main axis here is the vertical
          // axis because Columns are vertical (the cross axis would be
          // horizontal).
          //
          // TRY THIS: Invoke "debug painting" (choose the "Toggle Debug Paint"
          // action in the IDE, or press "p" in the console), to see the
          // wireframe for each widget.
          mainAxisAlignment: .center,
          children: [
            const Text('You have pushed the button this many times:'),
            Text(
              '$_counter',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _incrementCounter,
        tooltip: 'Increment',
        child: const Icon(Icons.add),
      ),
    );
  }
}
