class GmailMessage {
  final String msgId;
  final String subject;
  final String snippet;
  final String? pdfAttachmentId;
  final String? pdfFilename;
  final String? fechaHora;
  final String? direccion;

  GmailMessage({
    required this.msgId,
    required this.subject,
    required this.snippet,
    this.pdfAttachmentId,
    this.pdfFilename,
    this.fechaHora,
    this.direccion,
  });
}
