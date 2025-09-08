import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:gdg_ica/core/config/app_config.dart';
import 'package:gdg_ica/core/constants/app_images.dart';
import 'package:gdg_ica/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:url_launcher/url_launcher.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  Future<void> _launchUrl(url) async {
    final Uri urlParse = Uri.parse(url);

    if (!await launchUrl(urlParse)) {
      throw Exception('Could not launch $urlParse');
    }
  }

  @override
  Widget build(BuildContext context) {
    final sizeScreen = MediaQuery.of(context).size;
    final isDarkTheme = Theme.of(context).brightness == Brightness.dark;

    return BlocConsumer<AuthBloc, AuthState>(
      listener: (context, state) {
        if (state.authStatus == AuthStatus.authenticated) {
          context.go('/home');
        }
      },
      builder: (context, state) {
        return Stack(
          children: [
            Scaffold(
              body: Stack(
                children: [
                  // Fondo
                  Container(
                    height: double.infinity,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      image: DecorationImage(
                        image: AssetImage(AppImages.backgroundHuacachina),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  Container(
                    height: double.infinity,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: Colors.black.withAlpha(80),
                    ),
                  ),

                  // Container White
                  Positioned(
                    bottom: 0,
                    child: Container(
                      width: sizeScreen.width,
                      height: sizeScreen.height * 0.5,
                      decoration: BoxDecoration(
                        color: isDarkTheme ? Colors.black : Colors.white,
                        borderRadius: const BorderRadius.only(
                          topLeft: Radius.circular(30),
                          topRight: Radius.circular(30),
                        ),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Image.asset(AppImages.logoGDG, height: 80),
                              const SizedBox(width: 10),
                              const Text(
                                'GDG ICA',
                                style: TextStyle(
                                  fontSize: 30,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                          Column(
                            children: [
                              _CustomButton(
                                sizeScreen: sizeScreen,
                                icon: FontAwesomeIcons.google,
                                text: 'Ingresar con Google',
                                onTap: () {
                                  context.read<AuthBloc>().signInGoogle();
                                },
                              ),
                              _CustomButton(
                                sizeScreen: sizeScreen,
                                text: 'Ingresar como invitado',
                                icon: FontAwesomeIcons.person,
                                onTap: () =>  context.read<AuthBloc>().signInAsGuest(),
                              ),
                            ],
                          ),

                          // Social Media
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            spacing: 20,
                            children: [
                              IconButton(
                                onPressed: () {
                                  _launchUrl(AppConfig.instance.facebookUrl);
                                },
                                icon: const FaIcon(
                                  FontAwesomeIcons.facebook,
                                  color: Colors.blue,
                                ),
                              ),
                              IconButton(
                                onPressed: () {
                                  _launchUrl(AppConfig.instance.instagramUrl);
                                },
                                icon: const FaIcon(
                                  FontAwesomeIcons.instagram,
                                  color: Colors.red,
                                ),
                              ),
                              IconButton(
                                onPressed: () {
                                  _launchUrl(AppConfig.instance.linkedinUrl);
                                },
                                icon: const FaIcon(
                                  FontAwesomeIcons.linkedin,
                                  color: Colors.blueAccent,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // Loader Overlay cuando el estado es checking
            if (state.authStatus == AuthStatus.checking)
              Container(
                color: Colors.black.withAlpha(100),
                child: const Center(child: CircularProgressIndicator()),
              ),
          ],
        );
      },
    );
  }
}

class _CustomButton extends StatelessWidget {
  final String text;
  final IconData icon;
  final Function() onTap;

  const _CustomButton({
    required this.sizeScreen,
    required this.text,
    required this.icon,
    required this.onTap,
  });

  final Size sizeScreen;

  @override
  Widget build(BuildContext context) {
    final isDarkTheme = Theme.of(context).brightness == Brightness.dark;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 50,
        width: double.infinity,
        margin: const EdgeInsets.all(10),
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: isDarkTheme ? Colors.white : Colors.black,
            width: 2,
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            FaIcon(icon),
            SizedBox(width: sizeScreen.width * 0.2),
            Center(
              child: Text(
                text,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 15,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
