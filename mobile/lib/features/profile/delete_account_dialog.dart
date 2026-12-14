import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../core/theme.dart';
import '../../data/repository.dart';
import '../../widgets/common.dart';
import '../../widgets/confirm_dialog.dart';

/// "Supprimer mon compte": explains what is erased, then asks the member to
/// type a word (SUPPRIMER / DELETE) so it cannot happen by accident.
Future<void> showDeleteAccountDialog(BuildContext context) async {
  final deleted = await showDialog<bool>(
    context: context,
    builder: (_) => const _DeleteAccountDialog(),
  );
  if (deleted == true && context.mounted) {
    context.toast(context.l10n.deleteDone);
  }
}

class _DeleteAccountDialog extends StatefulWidget {
  const _DeleteAccountDialog();

  @override
  State<_DeleteAccountDialog> createState() => _DeleteAccountDialogState();
}

class _DeleteAccountDialogState extends State<_DeleteAccountDialog> {
  final _word = TextEditingController();
  bool _busy = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    _word.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    _word.dispose();
    super.dispose();
  }

  Future<void> _delete() async {
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      await Repo.deleteMyAccount();
      // The account no longer exists: clear the session on this phone.
      try {
        await Supabase.instance.client.auth.signOut(scope: SignOutScope.local);
      } catch (_) {}
      if (mounted) Navigator.of(context).pop(true);
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _busy = false;
        _error = e is PostgrestException && e.message == 'last_admin'
            ? context.l10n.deleteErrLastAdmin
            : context.errorText(e);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final ready = _word.text.trim().toUpperCase() == l.deleteWord;
    return ConfirmDialog(
      icon: Icons.delete_outline_rounded,
      title: l.deleteTitle,
      message: l.deleteText,
      confirmLabel: l.deleteConfirm,
      cancelLabel: l.commonCancel,
      busy: _busy,
      error: _error,
      onConfirm: ready ? _delete : null,
      onCancel: () => Navigator.of(context).pop(false),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            l.deleteTypeToConfirm(l.deleteWord),
            textAlign: TextAlign.center,
            style: AppText.bodySmall.copyWith(color: AppColors.ink),
          ),
          const SizedBox(height: 8),
          TextField(
            controller: _word,
            enabled: !_busy,
            autocorrect: false,
            textAlign: TextAlign.center,
            textCapitalization: TextCapitalization.characters,
            decoration: InputDecoration(hintText: l.deleteWord),
          ),
        ],
      ),
    );
  }
}
