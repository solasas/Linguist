import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/errors.dart';
import '../../design/design.dart';
import 'auth_repository.dart';
import 'widgets/clippings.dart';
import 'widgets/google_sign_in_button.dart';

enum _Mode { welcome, signIn, create }

/// Welcome masthead with "Create free account", "Continue with Google" and "I have an account · Sign in".
/// The email options open a small form on the same screen.
class SignInScreen extends ConsumerStatefulWidget {
  const SignInScreen({super.key});

  @override
  ConsumerState<SignInScreen> createState() => _SignInScreenState();
}

class _SignInScreenState extends ConsumerState<SignInScreen> {
  final _email = TextEditingController();
  final _password = TextEditingController();
  _Mode _mode = _Mode.welcome;
  bool _busy = false;
  String? _message;

  @override
  void dispose() {
    _email.dispose();
    _password.dispose();
    super.dispose();
  }

  void _setMode(_Mode mode) => setState(() {
        _mode = mode;
        _message = null;
      });

  Future<void> _submit() async {
    final email = _email.text.trim();
    if (!email.contains('@') || _password.text.length < 6) {
      setState(() => _message = 'Enter a valid email and a password of at least 6 characters.');
      return;
    }
    setState(() {
      _busy = true;
      _message = null;
    });
    final auth = ref.read(authRepositoryProvider);
    try {
      if (_mode == _Mode.create) {
        final ready = await auth.signUp(email, _password.text);
        if (!ready && mounted) setState(() => _message = 'Check your email to confirm your account, then sign in.');
      } else {
        await auth.signIn(email, _password.text);
      }
    } catch (e) {
      if (mounted) setState(() => _message = friendlyMessage(e, fallback: 'Sign-in failed. Please try again.'));
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _signInWithGoogle() async {
    setState(() {
      _busy = true;
      _message = null;
    });
    try {
      await ref.read(authRepositoryProvider).signInWithGoogle();
    } catch (e) {
      if (mounted) {
        setState(() => _message = friendlyMessage(e, fallback: "Google sign-in couldn't start. Please try again."));
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(Space.screenX, 24, Space.screenX, 24),
          children: [
            const _Masthead(),
            const SizedBox(height: 24),
            Center(
              child: Text.rich(
                TextSpan(children: [
                  const TextSpan(text: 'Linguist'),
                  TextSpan(text: '.', style: Typo.wordmark.copyWith(color: Palette.vermilion)),
                ]),
                style: Typo.wordmark,
                semanticsLabel: 'Linguist',
              ),
            ),
            const SizedBox(height: 28),
            AnimatedSwitcher(
              duration: const Duration(milliseconds: 200),
              child: _mode == _Mode.welcome ? _welcome() : _form(),
            ),
            if (_message != null) ...[
              const SizedBox(height: 14),
              Text(_message!, key: const Key('sign-in-message'), textAlign: TextAlign.center,
                  style: Typo.body.copyWith(color: Palette.vermilionText)),
            ],
          ],
        ),
      ),
    );
  }

  Widget _welcome() {
    return Column(key: const ValueKey('welcome'), crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      const Clippings(),
      const SizedBox(height: 28),
      Text.rich(
        TextSpan(children: [
          const TextSpan(text: 'Read the real news.\n'),
          TextSpan(text: 'Speak', style: Typo.headlineL.copyWith(fontStyle: FontStyle.italic)),
          const TextSpan(text: ' the language.'),
        ]),
        textAlign: TextAlign.center,
        style: Typo.headlineL.copyWith(fontSize: 40),
      ),
      const SizedBox(height: 10),
      Text('Every word explained in English or Telugu, at your level.',
          textAlign: TextAlign.center, style: Typo.body.copyWith(color: Palette.inkMuted)),
      const SizedBox(height: 32),
      FilledButton(
        key: const Key('open-create-account'),
        onPressed: _busy ? null : () => _setMode(_Mode.create),
        child: const Text('Create free account'),
      ),
      const SizedBox(height: 12),
      GoogleSignInButton(onPressed: _busy ? null : _signInWithGoogle),
      const SizedBox(height: 12),
      TextButton(
        key: const Key('open-sign-in'),
        onPressed: _busy ? null : () => _setMode(_Mode.signIn),
        child: Text.rich(TextSpan(children: [
          TextSpan(text: 'I have an account · ', style: Typo.body.copyWith(color: Palette.inkBody, decoration: TextDecoration.underline)),
          TextSpan(text: 'Sign in', style: Typo.body.copyWith(color: Palette.ink, fontWeight: FontWeight.w700, decoration: TextDecoration.underline)),
        ])),
      ),
    ]);
  }

  Widget _form() {
    final creating = _mode == _Mode.create;
    return Column(key: ValueKey(_mode), crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      Text(creating ? 'Create your account' : 'Welcome back', style: Typo.headlineM, textAlign: TextAlign.center),
      const SizedBox(height: 20),
      TextField(
        key: const Key('email'),
        controller: _email,
        keyboardType: TextInputType.emailAddress,
        autofillHints: const [AutofillHints.email],
        decoration: const InputDecoration(labelText: 'Email'),
      ),
      const SizedBox(height: 12),
      TextField(
        key: const Key('password'),
        controller: _password,
        obscureText: true,
        autofillHints: const [AutofillHints.password],
        decoration: const InputDecoration(labelText: 'Password'),
        onSubmitted: (_) => _submit(),
      ),
      const SizedBox(height: 20),
      FilledButton(
        key: const Key('email-submit'),
        onPressed: _busy ? null : _submit,
        child: Text(_busy ? 'Please wait…' : (creating ? 'Create account' : 'Sign in')),
      ),
      const SizedBox(height: 12),
      GoogleSignInButton(onPressed: _busy ? null : _signInWithGoogle),
      TextButton(
        key: const Key('switch-mode'),
        onPressed: _busy ? null : () => _setMode(creating ? _Mode.signIn : _Mode.create),
        child: Text(creating ? 'I already have an account' : 'Create a free account instead'),
      ),
      TextButton(onPressed: _busy ? null : () => _setMode(_Mode.welcome), child: const Text('Back')),
    ]);
  }
}

class _Masthead extends StatelessWidget {
  const _Masthead();

  @override
  Widget build(BuildContext context) {
    return Column(children: [
      Row(children: [
        Text('Nº 001', style: Typo.kicker),
        const Spacer(),
        Text('YOUR DAILY EDITION', style: Typo.kicker),
        const Spacer(),
        Text('DE · FR', style: Typo.kicker),
      ]),
      const SizedBox(height: 10),
      const DoubleRule(),
    ]);
  }
}
