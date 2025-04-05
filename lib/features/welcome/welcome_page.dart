import 'package:descope/descope.dart';
import 'package:flutter/material.dart';
import 'package:flutter_avatar_connex/features/template/template_page.dart';

class WelcomeScreen extends StatefulWidget {
  const WelcomeScreen({super.key});

  @override
  State<WelcomeScreen> createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends State<WelcomeScreen> {
  Future<void> _startFlow() async {
    try {
      final options = DescopeFlowOptions(
          mobile: DescopeMobileFlowOptions(
            flowUrl:
                'https://auth.descope.io/login/P2uwMzPpOM1sK2VTPyaTPeWg3vom',
            deepLinkUrl: 'flutteravatarconnex://auth',
          ),
          web: DescopeWebFlowOptions(
            flowId: 'passwords-with-explicit-sign-up',
            flowContainerCss: {
              'background-color': 'antiquewhite',
              'width': '500px',
              'min-height': '300px',
              'margin': 'auto',
              'position': 'relative',
              'top': '50%',
              'transform': 'translateY(-50%)',
              'display': 'flex',
              'flex-direction': 'column',
              'align-items': 'center',
              'justify-content': 'center',
              'box-shadow': '0px 0px 10px gray',
            },
          ));

      final authResponse =
          await Descope.flow.start(options); // <-- Start the flow
      final session = DescopeSession.fromAuthenticationResponse(authResponse);
      Descope.sessionManager.manageSession(session);

      if (!mounted) return;
      Navigator.of(context).push(
        MaterialPageRoute(
          builder: (context) => const TemplatePage(),
        ),
      );
    } catch (e) {
      print('Error: $e');
      return;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              '欢迎使用 Flutter Avatar Connex',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: _startFlow,
              child: const Text('登录/注册'),
            ),
          ],
        ),
      ),
    );
  }
}
