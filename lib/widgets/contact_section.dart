import 'dart:convert';
import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:my_portfolio/constants/size.dart';
import 'package:my_portfolio/constants/sns_links.dart';
import 'package:http/http.dart' as http;
import '../constants/colors.dart';
import 'dart:js' as js;

import 'custom_text_field.dart';

class ContactSection extends StatefulWidget {
  const ContactSection({super.key});

  @override
  State<ContactSection> createState() => _ContactSectionState();
}

class _ContactSectionState extends State<ContactSection> {
  final _formKey = GlobalKey<FormState>();

  String _Name = '';
  String _message = '';
  String _email = '';

  Future<void> sendEmailUsingEmailJS(
      String name, String email, String message) async {
    const serviceId = 'service_a4ttznd';
    const publicKey = 'xrdHHdqMvWb5qOuao';
    const templateId = 'template_1ci3mcj';

    final url = Uri.parse('https://api.emailjs.com/api/v1.0/email/send');

    final response = await http.post(
      url,
      headers: {
        'origin': 'https://abdallahmohsen.netlify.app', // or your website URL
        'Content-Type': 'application/json',
      },
      body: json.encode({
        'service_id': serviceId,
        'user_id': publicKey,
        'template_id': templateId,
        'template_params': {
          'user_name': name,
          'user_email': email,
          'user_message': message,
        },
      }),
    );

    if (response.statusCode == 200) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Email sent successfully!')),
        );
      }
    }else {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Failed to send email: ${response.body}')),
        );
        log('Failed to send email: ${response.body}');
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(25, 20, 25, 60),
      color: AppColors.bgLight1,
      child: Form(
        key: _formKey,
        child: Column(
          children: [
            // title
            const Text(
              "Get in touch",
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 24,
                color: AppColors.whitePrimary,
              ),
            ),

            const SizedBox(height: 50),
            ConstrainedBox(
              constraints: const BoxConstraints(
                maxWidth: 700,
                maxHeight: 100,
              ),
              child: LayoutBuilder(
                builder: (context, constraints) {
                  if (constraints.maxWidth >= kMinDesktopWidth) {
                    return buildNameEmailFieldDesktop();
                  }

                  // else
                  return buildNameEmailFieldMobile();
                },
              ),
            ),
            const SizedBox(height: 15),
            // message
            ConstrainedBox(
              constraints: const BoxConstraints(
                maxWidth: 700,
              ),
              child: CustomTextField(
                hintText: "Your message",
                validator: (value) =>
                    value!.isEmpty ? 'Enter Your Message first' : null,
                onSaved: (value) => _message = value!,
                maxLines: 16,
              ),
            ),
            const SizedBox(height: 20),
            // send button
            ConstrainedBox(
              constraints: const BoxConstraints(
                maxWidth: 700,
              ),
              child: SizedBox(
                width: double.maxFinite,
                child: ElevatedButton(
                  onPressed: () async {
                    if (_formKey.currentState!.validate()) {
                      _formKey.currentState!.save(); // Save the form fields

                      // Prevent calling UI methods if widget is disposed
                      if (!mounted) return;

                      await sendEmailUsingEmailJS(_Name, _email, _message);
                    }
                  },

                  child: const Text(
                    "Get in touch",
                    style: TextStyle(color: AppColors.whitePrimary),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 30),

            ConstrainedBox(
              constraints: const BoxConstraints(
                maxWidth: 300,
              ),
              child: const Divider(),
            ),
            const SizedBox(height: 15),

            // SNS icon button links
            Wrap(
              spacing: 12,
              runSpacing: 12,
              alignment: WrapAlignment.center,
              children: [
                InkWell(
                  onTap: () {
                    js.context.callMethod('open', [SnsLinks.github]);
                  },
                  child: Image.asset(
                    "assets/images/github.png",
                    width: 28,
                  ),
                ),
                InkWell(
                  onTap: () {
                    js.context.callMethod('open', [SnsLinks.linkedIn]);
                  },
                  child: Image.asset(
                    "assets/images/linkedin.png",
                    width: 28,
                  ),
                ),
                InkWell(
                  onTap: () {
                    js.context.callMethod('open', [SnsLinks.facebook]);
                  },
                  child: Image.asset(
                    "assets/images/facebook.png",
                    width: 28,
                  ),
                ),
                InkWell(
                  onTap: () {
                    js.context.callMethod('open', [SnsLinks.instagram]);
                  },
                  child: Image.asset(
                    "assets/images/instagram.png",
                    width: 28,
                  ),
                ),
                InkWell(
                  onTap: () {
                    js.context.callMethod('open', [SnsLinks.telegram]);
                  },
                  child: Image.asset(
                    "assets/images/telegram.png",
                    width: 28,
                  ),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }

  Row buildNameEmailFieldDesktop() {
    return Row(
      children: [
        // name
        Flexible(
          child: CustomTextField(
            hintText: "Your name",
            validator: (value) => value!.isEmpty ? 'Enter your name' : null,
            onSaved: (value) => _Name = value!,
          ),
        ),
        const SizedBox(width: 15),
        // email
        Flexible(
          child: CustomTextField(
            validator: (value) => value!.isEmpty ? 'Enter your email' : null,
            onSaved: (value) => _email = value!,
            hintText: "Your email",
          ),
        ),
      ],
    );
  }

  Column buildNameEmailFieldMobile() {
    return Column(
      children: [
        // name
        Flexible(
          child: CustomTextField(
            hintText: "Your name",
            validator: (value) => value!.isEmpty ? 'Enter your name' : null,
            onSaved: (value) => _Name = value!,
          ),
        ),
        const SizedBox(height: 15),
        // email
        Flexible(
          child: CustomTextField(
            hintText: "Your email",
            validator: (value) => value!.isEmpty ? 'Enter your email' : null,
            onSaved: (value) => _email = value!,
          ),
        ),
      ],
    );
  }
}
