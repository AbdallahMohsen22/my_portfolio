import 'dart:convert';
import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

import '../constants/sns_links.dart';
import '../theme/app_theme.dart';
import '../utils/open_url.dart';
import 'common/app_button.dart';
import 'common/reveal.dart';
import 'common/section_shell.dart';

enum _SendState { idle, sending, sent, failed }

class ContactSection extends StatefulWidget {
  const ContactSection({super.key});

  @override
  State<ContactSection> createState() => _ContactSectionState();
}

class _ContactSectionState extends State<ContactSection> {
  final _formKey = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _email = TextEditingController();
  final _message = TextEditingController();
  _SendState _state = _SendState.idle;

  @override
  void dispose() {
    _name.dispose();
    _email.dispose();
    _message.dispose();
    super.dispose();
  }

  Future<void> _send() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _state = _SendState.sending);
    try {
      final ok = await sendEmailUsingEmailJS(
        _name.text.trim(),
        _email.text.trim(),
        _message.text.trim(),
      );
      if (!mounted) return;
      setState(() => _state = ok ? _SendState.sent : _SendState.failed);
      if (ok) {
        _formKey.currentState!.reset();
        _name.clear();
        _email.clear();
        _message.clear();
      }
    } catch (e) {
      log('Failed to send email: $e');
      if (mounted) setState(() => _state = _SendState.failed);
    }
  }

  Future<bool> sendEmailUsingEmailJS(
      String name, String email, String message) async {
    const serviceId = 'service_a4ttznd';
    const publicKey = 'xrdHHdqMvWb5qOuao';
    const templateId = 'template_1ci3mcj';

    final response = await http.post(
      Uri.parse('https://api.emailjs.com/api/v1.0/email/send'),
      headers: {'Content-Type': 'application/json'},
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
    if (response.statusCode != 200) {
      log('Failed to send email: ${response.body}');
    }
    return response.statusCode == 200;
  }

  @override
  Widget build(BuildContext context) {
    final desktop = Breakpoints.isDesktop(context);
    final mobile = Breakpoints.isMobile(context);

    final intro = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Let's build your next app.",
          style: AppText.display.copyWith(fontSize: mobile ? 38 : 56),
        ),
        const SizedBox(height: 18),
        Text(
          'Have a product idea, an app that needs a rescue, or a role to fill? '
          "Send a message and I'll get back to you soon.",
          style: AppText.body,
        ),
        const SizedBox(height: 36),
        _ChannelTile(
          icon: 'assets/images/telegram.png',
          title: 'Telegram',
          value: '@AbdallahMohsen22',
          url: SnsLinks.telegram,
        ),
        _ChannelTile(
          icon: 'assets/images/linkedin.png',
          title: 'LinkedIn',
          value: 'Abdallah Mohsen',
          url: SnsLinks.linkedIn,
        ),
        _ChannelTile(
          icon: 'assets/images/github.png',
          title: 'GitHub',
          value: 'AbdallahMohsen22',
          url: SnsLinks.github,
        ),
      ],
    );

    final form = Container(
      padding: EdgeInsets.all(mobile ? 22 : 36),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppRadius.card),
        border: Border.all(color: AppColors.line),
      ),
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (mobile) ...[
              _nameField(),
              const SizedBox(height: 20),
              _emailField(),
            ] else
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(child: _nameField()),
                  const SizedBox(width: 16),
                  Expanded(child: _emailField()),
                ],
              ),
            const SizedBox(height: 20),
            _LabeledField(
              label: 'Message',
              controller: _message,
              hint: 'Tell me about your project',
              maxLines: 6,
              validator: (v) => (v == null || v.trim().length < 10)
                  ? 'Please write at least a few words'
                  : null,
            ),
            const SizedBox(height: 28),
            AppButton(
              label: _state == _SendState.sent ? 'Message sent' : 'Send message',
              icon: _state == _SendState.sent
                  ? Icons.check_rounded
                  : Icons.send_rounded,
              loading: _state == _SendState.sending,
              expand: true,
              onPressed: _send,
            ),
            AnimatedSize(
              duration: const Duration(milliseconds: 250),
              child: switch (_state) {
                _SendState.sent => const _StatusLine(
                    'Thanks! Your message is on its way.',
                    AppColors.accent,
                  ),
                _SendState.failed => const _StatusLine(
                    "Couldn't send right now. Please try again or reach me on Telegram.",
                    AppColors.error,
                  ),
                _ => const SizedBox(width: double.infinity),
              },
            ),
          ],
        ),
      ),
    );

    return SectionShell(
      child: desktop
          ? Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(flex: 5, child: Reveal(child: intro)),
                const SizedBox(width: 72),
                Expanded(
                  flex: 6,
                  child: Reveal(
                    delay: const Duration(milliseconds: 120),
                    child: form,
                  ),
                ),
              ],
            )
          : Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Reveal(child: intro),
                const SizedBox(height: 40),
                Reveal(child: form),
              ],
            ),
    );
  }

  Widget _nameField() => _LabeledField(
        label: 'Name',
        controller: _name,
        hint: 'Your name',
        validator: (v) =>
            (v == null || v.trim().isEmpty) ? 'Please enter your name' : null,
      );

  Widget _emailField() => _LabeledField(
        label: 'Email',
        controller: _email,
        hint: 'you@example.com',
        keyboardType: TextInputType.emailAddress,
        validator: (v) {
          final value = v?.trim() ?? '';
          if (value.isEmpty) return 'Please enter your email';
          final valid = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(value);
          return valid ? null : 'That email doesn\'t look right';
        },
      );
}

class _LabeledField extends StatelessWidget {
  const _LabeledField({
    required this.label,
    required this.controller,
    required this.hint,
    this.validator,
    this.maxLines = 1,
    this.keyboardType,
  });

  final String label;
  final TextEditingController controller;
  final String hint;
  final String? Function(String?)? validator;
  final int maxLines;
  final TextInputType? keyboardType;

  @override
  Widget build(BuildContext context) {
    OutlineInputBorder border(Color c, [double w = 1]) => OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppRadius.input),
          borderSide: BorderSide(color: c, width: w),
        );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            color: AppColors.text,
            fontSize: 14.5,
            fontWeight: FontWeight.w500,
          ),
        ),
        const SizedBox(height: 8),
        TextFormField(
          controller: controller,
          validator: validator,
          maxLines: maxLines,
          keyboardType: keyboardType,
          autovalidateMode: AutovalidateMode.onUserInteraction,
          style: const TextStyle(color: AppColors.text, fontSize: 16),
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: const TextStyle(color: AppColors.faint),
            filled: true,
            fillColor: AppColors.bg,
            contentPadding:
                const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
            enabledBorder: border(AppColors.lineStrong),
            focusedBorder: border(AppColors.accent, 1.5),
            errorBorder: border(AppColors.error),
            focusedErrorBorder: border(AppColors.error, 1.5),
            errorStyle: const TextStyle(color: AppColors.error, fontSize: 13),
          ),
        ),
      ],
    );
  }
}

class _StatusLine extends StatelessWidget {
  const _StatusLine(this.text, this.color);

  final String text;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 14),
      child: Text(
        text,
        textAlign: TextAlign.center,
        style: TextStyle(color: color, fontSize: 14.5),
      ),
    );
  }
}

class _ChannelTile extends StatefulWidget {
  const _ChannelTile({
    required this.icon,
    required this.title,
    required this.value,
    required this.url,
  });

  final String icon;
  final String title;
  final String value;
  final String url;

  @override
  State<_ChannelTile> createState() => _ChannelTileState();
}

class _ChannelTileState extends State<_ChannelTile> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: InkWell(
        onTap: () => openUrl(widget.url),
        onHover: (v) => setState(() => _hovered = v),
        borderRadius: BorderRadius.circular(16),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 250),
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            color: _hovered ? AppColors.surface : Colors.transparent,
            border: Border.all(
              color: _hovered ? AppColors.line : Colors.transparent,
            ),
          ),
          child: Row(
            children: [
              Container(
                width: 46,
                height: 46,
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: AppColors.surfaceHi,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Image.asset(widget.icon),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      widget.title,
                      style: const TextStyle(
                        color: AppColors.muted,
                        fontSize: 13.5,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      widget.value,
                      style: const TextStyle(
                        color: AppColors.text,
                        fontSize: 16.5,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
              AnimatedSlide(
                duration: const Duration(milliseconds: 250),
                offset: Offset(_hovered ? 0.15 : 0, _hovered ? -0.15 : 0),
                child: Icon(
                  Icons.arrow_outward_rounded,
                  color: _hovered ? AppColors.accent : AppColors.faint,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
