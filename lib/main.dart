import 'package:material_ui/material_ui.dart';
import 'package:google_fonts/google_fonts.dart';
import 'views/home_ui.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const FlutterSauWelcomeApp());
}

class FlutterSauWelcomeApp extends StatelessWidget {
  const FlutterSauWelcomeApp({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = GoogleFonts.urbanistTextTheme();

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'SAU Developer',
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: Colors.white,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF1E232C),
          surface: Colors.white,
        ),
        textTheme: textTheme,
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: const Color(0xFFF7F8F9),
          hintStyle: GoogleFonts.urbanist(
            color: const Color(0xFF8391A1),
            fontSize: 14,
          ),
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 18,
            vertical: 16,
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: const BorderSide(color: Color(0xFFE8ECF4)),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: const BorderSide(color: Color(0xFF1E232C), width: 1.4),
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: const BorderSide(color: Color(0xFFE8ECF4)),
          ),
        ),
      ),
      home: const HomeUi(),
    );
  }
}