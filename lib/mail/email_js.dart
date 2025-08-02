import 'dart:convert';
import 'dart:developer';
import 'dart:io';
import 'package:http/http.dart' as http;
import 'package:file_picker/file_picker.dart';

class EmailJS {
  static EmailJS instance = EmailJS();

  // Existing method for sending email without attachments
  Future<bool> sendMail({
    required String subject,
    required String fromName,
    required String toMail,
    required String message,
  }) async {
    bool isSend = false;
    Map<String, String> headers = {
      'Content-Type': 'application/json',
      'Origin': 'http://localhost',
    };
    final body = jsonEncode({
      'service_id': "service_p6efmei",
      'template_id': "template_endprbw",
      'user_id': "GpPA-xdSpiLISYLHR",
      'template_params': {
        'subject': subject,
        'from_name': fromName,
        'to_mail': toMail,
        'message': message,
      },
    });
    final response = await http.post(
      Uri.parse("https://api.emailjs.com/api/v1.0/email/send"),
      headers: headers,
      body: body,
    );
    print(response.body);
    print(response.statusCode);

    if (response.statusCode == 200 || response.statusCode == 201) {
      isSend = true;
    }
    return isSend;
  }

  // New method for sending email with attachments
  Future<bool> sendMailWithAttachment({
    required String subject,
    required String fromName,
    required String toMail,
    required String message,
    required String filePath,
  }) async {
    bool isSend = false;

    // Pick file for attachment
    FilePickerResult? result = await FilePicker.platform.pickFiles();
    if (result == null || result.files.isEmpty) {
      print('No file selected.');
      return isSend;
    }

    // Get the file path
    String? filePath = result.files.single.path;
    if (filePath == null) {
      print('File path is null.');
      return isSend;
    }

    // Ensure the file is available and open
    File file = File(filePath);

    if (!await file.exists()) {
      print('File does not exist at the provided path.');
      return isSend;
    }

    // Create the multipart request for file attachment
    var uri = Uri.parse('https://api.emailjs.com/api/v1.0/email/send-form');
    var request = http.MultipartRequest('POST', uri);

    // Append form fields
    request.fields['service_id'] = "service_0b1093m";
    request.fields['template_id'] = "template_endprbw";
    request.fields['user_id'] = "1O9Q1W5_QbLA4waVw";
    request.fields['subject'] = subject;
    request.fields['from_name'] = fromName;
    request.fields['to_mail'] = toMail;
    request.fields['message'] = message;

    // Attach the file (ensure the file is properly read and open)
    request.files.add(await http.MultipartFile.fromPath('file', file.path));

    // Send the request
    try {
      var response = await request.send();
      if (response.statusCode == 200) {
        log(jsonEncode(response.stream));
        isSend = true;
        print('Email with attachment sent successfully!');
      } else {
        print(
            'Failed to send email with attachment. Status: ${response.statusCode}');
      }
    } catch (error) {
      print('Error occurred while sending email: $error');
    }

    return isSend;
  }
}
