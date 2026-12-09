import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:google_sign_in/google_sign_in.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  // 1) Firebase (reads google-services.json on Android)
  await Firebase.initializeApp();
  // 2) Google Sign-In (v7+ must be initialized once)
  await GoogleSignIn.instance.initialize(
    // IMPORTANT: use your Web client ID if sign-in fails
    // serverClientId: 'YOUR_WEB_CLIENT_ID.apps.googleusercontent.com',
  );
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Lab 8 Google Sign-In',
      theme: ThemeData(colorSchemeSeed: Colors.deepPurple, useMaterial3: true),
      home: const SignInPage(),
    );
  }
}

class SignInPage extends StatefulWidget {
  const SignInPage({super.key});
  @override
  State<SignInPage> createState() => _SignInPageState();
}

class _SignInPageState extends State<SignInPage> {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  User? _user;
  @override
  void initState() {
    super.initState();
    // Equivalent of onStart(): check current user
    _user = _auth.currentUser;
    _auth.authStateChanges().listen((user) {
      if (mounted) setState(() => _user = user);
    });
  }

  void _toast(String msg) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg)));
  }

  // Sign-in flow
  Future<void> _signInWithGoogle() async {
    try {
      final GoogleSignInAccount account = await GoogleSignIn.instance
          .authenticate();
      final String? idToken = account.authentication.idToken;
      final credential = GoogleAuthProvider.credential(idToken: idToken);
      await _auth.signInWithCredential(credential);
      _toast('Signed in successfully!');
    } on GoogleSignInException catch (e) {
      _toast('Google sign-in failed: ${e.description ?? e.code.name}');
    } on FirebaseAuthException catch (e) {
      _toast('Firebase auth failed: ${e.message}');
    } catch (e) {
      _toast('Error: $e');
    }
  }

  // Sign-out flow
  Future<void> _signOut() async {
    await _auth.signOut();
    await GoogleSignIn.instance.signOut();
    // Google
    _toast('Signed out.');
  }

  @override
  Widget build(BuildContext context) {
    final status = _user == null
        ? 'Status: Not signed in'
        // Firebase
        : 'Status: Signed in\nName: ${_user!.displayName}\nEmail: ${_user!.email}';
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            FilledButton(
              onPressed: _signInWithGoogle,
              child: const Text('Sign in with Google'),
            ),
            const SizedBox(height: 12),
            FilledButton(onPressed: _signOut, child: const Text('Sign out')),
            const SizedBox(height: 20),
            Text(status, style: const TextStyle(fontSize: 16)),
          ],
        ),
      ),
    );
  }
}
