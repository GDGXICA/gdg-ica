import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gdg_ica/core/config/app_config.dart';
import 'package:gdg_ica/core/constants/app_images.dart';
import 'package:gdg_ica/core/widgets/about_section.dart';
import 'package:gdg_ica/features/auth/data/gmail_service.dart';
import 'package:gdg_ica/features/auth/domain/gmail_message.dart';
import 'package:gdg_ica/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:gdg_ica/features/home/presentation/widgets/section_name.dart';
import 'package:gdg_ica/features/tickets/presentation/screens/pdf_screen.dart';
import 'package:url_launcher/url_launcher.dart';

class TicketsScreen extends StatelessWidget {
  const TicketsScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final authState = context.watch<AuthBloc>().state;
    final isDarkTheme = Theme.of(context).brightness == Brightness.dark;
    final user = authState.user;

    return Scaffold(
      body: SingleChildScrollView(
        physics: BouncingScrollPhysics(),
        child: Padding(
          padding: EdgeInsets.all(10.0),
          child: Column(
            spacing: 20,
            children: [
              AboutSection(
                title: 'Mis Tickets',
                description:
                    'Aquí encontrarás tu ticket activo para el evento al que te has registrado. Una vez validado, este ticket dejará de mostrarse.',
                colors: [Color(0xffEF4444), Color(0xff0C9D58)],
              ),

              if (user != null)
                CustomTicket(token: user.token)
              // Sí no hay tickets
              else
                Column(
                  children: [
                    Image.asset(
                      isDarkTheme
                          ? 'assets/images/ticket_no_found.png'
                          : 'assets/images/ticket_no_found_LIGHT.png',
                    ),
                    SectionName(title: 'Tranquilo no te asustes :) ...'),
                    Text.rich(
                      TextSpan(
                        text:
                            'No es tu internet, ni tu celular, solo que no te has registrado a ninguno de nuestros eventos. Te invitamos a que mires nuestros próximos eventos:  ',
                        children: [
                          TextSpan(
                            text: 'Haz Click aquí',
                            style: TextStyle(
                              color: Color(0xff005EFF),
                              fontWeight: FontWeight.w700,
                              decoration: TextDecoration.underline,
                            ),
                            recognizer: TapGestureRecognizer()
                              ..onTap = () {
                                launchUrl(
                                  Uri.parse(AppConfig.instance.eventsTicketUrl),
                                );
                              },
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 10),
                  ],
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class CustomTicket extends StatefulWidget {
  final String token;
  const CustomTicket({super.key, required this.token});

  @override
  State<CustomTicket> createState() => _CustomTicketState();
}

class _CustomTicketState extends State<CustomTicket> {
  List<GmailMessage> messages = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadMessages();
  }

  Future<void> _loadMessages() async {
    final gmailService = GmailService(widget.token);
    final result = await gmailService.fetchEventMessages();

    setState(() {
      messages = result;
      isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final isDarkTheme = Theme.of(context).brightness;
    final screenSize = MediaQuery.of(context).size;

    if (isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    if (messages.isEmpty) {
      return const Text("No se encontraron tickets");
    }

    return Column(
      children: messages.map((message) {
        return Container(
          margin: const EdgeInsets.only(bottom: 16),
          height: 180,
          width: double.infinity,
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: isDarkTheme == Brightness.dark
                ? const Color(0xff323232)
                : Colors.white,
            borderRadius: BorderRadius.circular(10),
            boxShadow: const [BoxShadow(color: Colors.black26, blurRadius: 4)],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 🔹 Título
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Text(
                      message.subject,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                      overflow: TextOverflow.ellipsis,
                      maxLines: 1,
                      softWrap: false,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Image.asset(AppImages.logoGDG, height: 29),
                ],
              ),
              const SizedBox(height: 8),

              // 🔹 Fecha
              Row(
                children: [
                  SvgPicture.asset(AppImages.calendar),
                  const SizedBox(width: 5),
                  Expanded(
                    child: Text(
                      message.fechaHora ?? 'Fecha y hora no disponible',
                      style: const TextStyle(fontWeight: FontWeight.w500),
                      overflow: TextOverflow.ellipsis,
                      maxLines: 1,
                      softWrap: false,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),

              // 🔹 Dirección
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SvgPicture.asset(AppImages.map),
                  const SizedBox(width: 5),
                  Expanded(
                    child: Text(
                      message.direccion ?? 'Dirección no disponible',
                      style: const TextStyle(fontWeight: FontWeight.w500),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),

              // 🔹 Botones
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // Ver Ticket
                  GestureDetector(
                    onTap: () async {
                      if (message.pdfAttachmentId != null) {
                        final gmailService = GmailService(widget.token);
                        final pdfFile = await gmailService.getPdfTempFile(
                          message.msgId,
                          message.pdfAttachmentId!,
                          message.pdfFilename ?? "ticket.pdf",
                        );

                        if (!context.mounted) return;

                        if (pdfFile != null) {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) =>
                                  PdfViewerAlternative(pdfFile: pdfFile),
                            ),
                          );
                        } else {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text("No se pudo abrir el PDF"),
                            ),
                          );
                        }
                      }
                    },
                    child: Container(
                      height: 40,
                      width: screenSize.width * 0.4,
                      decoration: BoxDecoration(
                        color: const Color(0xff005EFF),
                        borderRadius: BorderRadius.circular(5),
                      ),
                      child: const Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.remove_red_eye_outlined,
                            color: Colors.white,
                          ),
                          SizedBox(width: 8),
                          Text(
                            'Ver Ticket',
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  // Descargar
                  GestureDetector(
                    onTap: () async {
                      final gmailService = GmailService(widget.token);
                      await gmailService.downloadPdf(
                        message.msgId,
                        message.pdfAttachmentId!,
                        message.pdfFilename!,
                      );
                    },
                    child: Container(
                      height: 40,
                      width: screenSize.width * 0.4,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(5),
                        border: Border.all(color: Colors.grey),
                      ),
                      child: const Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.download, color: Color(0xff005EFF)),
                          SizedBox(width: 8),
                          Text(
                            'Descargar',
                            style: TextStyle(
                              color: Color(0xff005EFF),
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        );
      }).toList(),
    );
  }
}
