import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/errors.dart';
import '../../design/design.dart';
import 'auth_repository.dart';
import 'widgets/google_sign_in_button.dart';

enum _Mode { welcome, signIn, create }

/// "Lesson zero": the welcome hero glosses German word by word, then "Start reading" (create an account) or
/// "I already have an account". The email form opens on the same screen.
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
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(Space.screen, 20, Space.screen, 24),
          child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
            Row(children: [
              const Wordmark(),
              const SizedBox(width: 12),
              const Expanded(child: Label('German · French · Hindi', textAlign: TextAlign.end)),
            ]),
            const SizedBox(height: 56),
            if (_mode == _Mode.welcome) ..._welcome() else ..._form(),
            if (_message != null) ...[
              const SizedBox(height: 16),
              Text(_message!, key: const Key('sign-in-message'), style: Typo.body(14, color: Signal.error)),
            ],
          ]),
        ),
      ),
    );
  }

  List<Widget> _welcome() {
    final glossStyle = Typo.body(16, color: Signal.textMuted);
    return [
      const Label('Lesson zero'),
      const SizedBox(height: 14),
      GlossWord(word: 'Lies', gloss: 'read', style: Typo.heroGloss, glossStyle: glossStyle),
      const SizedBox(height: 10),
      Wrap(spacing: 18, runSpacing: 10, children: [
        GlossWord(word: 'die', gloss: 'the', style: Typo.heroGloss, glossStyle: glossStyle),
        GlossWord(word: 'Welt.', gloss: 'world', style: Typo.heroGloss.copyWith(color: Signal.signal), glossStyle: glossStyle),
      ]),
      const SizedBox(height: 34),
      Text.rich(
        TextSpan(children: [
          const TextSpan(text: "You just read German. That's how the app works: "),
          TextSpan(text: 'real news at your level', style: Typo.body(18, weight: 700, height: 1.45)),
          const TextSpan(text: ', with every new word explained in English or Telugu.'),
        ]),
        style: Typo.body(18, height: 1.45),
      ),
      const SizedBox(height: 40),
      Wrap(spacing: 22, runSpacing: 8, children: [
        _fact('3 min', 'a story'),
        _fact('6 levels', 'A1 to C2'),
        _fact('Free', 'to start'),
      ]),
      const SizedBox(height: 18),
      const Hairline(),
      const SizedBox(height: 18),
      KeyedSubtree(
        key: const Key('open-create-account'),
        child: PrimaryButton(label: 'Start reading', onPressed: _busy ? null : () => _setMode(_Mode.create)),
      ),
      const SizedBox(height: 12),
      OutlinedButton(
        key: const Key('open-sign-in'),
        onPressed: _busy ? null : () => _setMode(_Mode.signIn),
        child: const Text('I already have an account'),
      ),
      const SizedBox(height: 12),
      GoogleSignInButton(onPressed: _busy ? null : _signInWithGoogle),
    ];
  }

  Widget _fact(String strong, String rest) => Text.rich(
        TextSpan(children: [
          TextSpan(text: strong, style: Typo.body(15, weight: 700)),
          TextSpan(text: ' $rest', style: Typo.body(15, color: Signal.textSoft)),
        ]),
      );

  List<Widget> _form() {
    final creating = _mode == _Mode.create;
    return [
      Label(creating ? 'Create your account' : 'Welcome back'),
      const SizedBox(height: 12),
      Text(creating ? 'Start reading.' : 'Sign in.', style: Typo.greeting),
      const SizedBox(height: 24),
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
      KeyedSubtree(
        key: const Key('email-submit'),
        child: PrimaryButton(
          label: _busy ? 'Please wait…' : (creating ? 'Create account' : 'Sign in'),
          onPressed: _busy ? null : _submit,
        ),
      ),
      const SizedBox(height: 12),
      GoogleSignInButton(onPressed: _busy ? null : _signInWithGoogle),
      const SizedBox(height: 8),
      TextButton(
        key: const Key('switch-mode'),
        onPressed: _busy ? null : () => _setMode(creating ? _Mode.signIn : _Mode.create),
        child: Text(creating ? 'I already have an account' : 'Create a free account instead'),
      ),
      TextButton(onPressed: _busy ? null : () => _setMode(_Mode.welcome), child: const Text('Back')),
    ];
  }
}
