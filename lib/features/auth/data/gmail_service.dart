import 'dart:convert';
import 'dart:io';
import 'package:gdg_ica/features/auth/domain/gmail_message.dart';
import 'package:http/http.dart' as http;
import 'package:path_provider/path_provider.dart';
import 'package:flutter_file_dialog/flutter_file_dialog.dart';

class GmailService {
  final String accessToken;

  GmailService(this.accessToken);

  Future<List<GmailMessage>> fetchEventMessages() async {
  final query = Uri.encodeQueryComponent(
    'subject:"[CONFIRMACIÓN DE LA ENTRADA]"',
  );

  final res = await http.get(
    Uri.parse(
      'https://gmail.googleapis.com/gmail/v1/users/me/messages?q=$query&maxResults=5',
    ),
    headers: {'Authorization': 'Bearer $accessToken'},
  );

  if (res.statusCode != 200) {
    throw Exception('Gmail API error: ${res.body}');
  }

  final data = json.decode(res.body);
  final List messages = data['messages'] ?? [];

  if (messages.isEmpty) return [];

  // Obtener detalles de cada mensaje
  final List<GmailMessage> results = [];
  for (var msg in messages) {
    final msgId = msg['id'];
    final details = await _getMessageDetails(msgId);
    results.add(details);
  }

  return results;
}

  String _extraerEventoDesdeSubject(String subject) {
    // Busca la última ocurrencia de ' a ' (con espacios) en minúscula o mayúscula
    final lastIndex = subject.toLowerCase().lastIndexOf(' a ');

    if (lastIndex != -1 && lastIndex + 3 < subject.length) {
      return subject.substring(lastIndex + 3).trim();
    }

    return subject.trim(); // fallback si no encuentra " a "
  }

  Future<GmailMessage> _getMessageDetails(String msgId) async {
    final res = await http.get(
      Uri.parse(
        'https://gmail.googleapis.com/gmail/v1/users/me/messages/$msgId?format=full',
      ),
      headers: {'Authorization': 'Bearer $accessToken'},
    );

    if (res.statusCode != 200) {
      throw Exception('Error getting message: ${res.body}');
    }

    final data = json.decode(res.body);
    final headers = data['payload']['headers'] as List;
    final subjectRaw = headers.firstWhere(
      (h) => h['name'] == 'Subject',
      orElse: () => {'value': '(Sin asunto)'},
    )['value'];

    final subject = _extraerEventoDesdeSubject(subjectRaw);
    final snippet = data['snippet'] ?? '';

    String? attachmentId;
    String? filename;
    String? plainTextBody;

    void searchParts(List parts) {
      for (var p in parts) {
        // Buscar PDF
        if (p['filename']?.toLowerCase().endsWith('.pdf') ?? false) {
          attachmentId = p['body']?['attachmentId'];
          filename = p['filename'];
        }

        // Extraer cuerpo en texto plano
        if (p['mimeType'] == 'text/plain' &&
            p['body'] != null &&
            p['body']['data'] != null) {
          final data = p['body']['data'];
          final decoded = utf8.decode(
            base64.decode(data.replaceAll('-', '+').replaceAll('_', '/')),
          );
          plainTextBody = decoded;
        }

        // Buscar en subpartes recursivamente
        if (p['parts'] != null && p['parts'] is List) {
          searchParts(p['parts']);
        }
      }
    }

    if (data['payload']['parts'] is List) {
      searchParts(data['payload']['parts']);
    }

    // Extraer Dirección y Fecha y hora del cuerpo de texto
    String? fechaHora;
    String? direccion;

    if (plainTextBody != null) {
      final fechaRegex = RegExp(r'Fecha y hora:\s*(.+)', caseSensitive: false);
      final direccionRegex = RegExp(r'Dirección:\s*(.+)', caseSensitive: false);

      final fechaMatch = fechaRegex.firstMatch(plainTextBody!);
      if (fechaMatch != null) {
        fechaHora = fechaMatch.group(1)?.trim();
      }

      final direccionMatch = direccionRegex.firstMatch(plainTextBody!);
      if (direccionMatch != null) {
        direccion = direccionMatch.group(1)?.trim();
      }
    }

    return GmailMessage(
      msgId: msgId,
      subject: subject,
      snippet: snippet,
      pdfAttachmentId: attachmentId,
      pdfFilename: filename,
      fechaHora: fechaHora,
      direccion: direccion,
    );
  }

  Future<File?> downloadPdf(
    String msgId,
    String attachmentId,
    String filename,
  ) async {
    final url =
        'https://gmail.googleapis.com/gmail/v1/users/me/messages/$msgId/attachments/$attachmentId';
    final res = await http.get(
      Uri.parse(url),
      headers: {'Authorization': 'Bearer $accessToken'},
    );

    if (res.statusCode != 200) return null;

    final data = json.decode(res.body);
    final base64Data = data['data'];
    final bytes = base64.decode(
      base64Data.replaceAll('-', '+').replaceAll('_', '/'),
    );

    final tempDir = await getTemporaryDirectory();
    final tempPath = "${tempDir.path}/$filename";
    final tempFile = File(tempPath);
    await tempFile.writeAsBytes(bytes);

    if (Platform.isAndroid) {
      final params = SaveFileDialogParams(
        sourceFilePath: tempPath,
        fileName: filename,
      );
      await FlutterFileDialog.saveFile(params: params);
    }

    return tempFile;
  }


Future<File?> getPdfTempFile(
  String msgId,
  String attachmentId,
  String filename,
) async {
  final url =
      'https://gmail.googleapis.com/gmail/v1/users/me/messages/$msgId/attachments/$attachmentId';
  final res = await http.get(
    Uri.parse(url),
    headers: {'Authorization': 'Bearer $accessToken'},
  );

  if (res.statusCode != 200) return null;

  final data = json.decode(res.body);
  final base64Data = data['data'];
  final bytes = base64.decode(
    base64Data.replaceAll('-', '+').replaceAll('_', '/'),
  );

  final tempDir = await getTemporaryDirectory();
  final tempPath = "${tempDir.path}/$filename";
  final tempFile = File(tempPath);
  await tempFile.writeAsBytes(bytes);

  return tempFile;
}








}
