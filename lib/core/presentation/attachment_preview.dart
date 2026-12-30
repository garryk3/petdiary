import 'dart:typed_data';

import 'package:glfuikit/glfuikit.dart';
import 'package:flutter/widgets.dart';
import 'package:petdiary/core/media/attachment_service.dart';
import 'package:shadcn_flutter/shadcn_flutter.dart' as shadcn;

/// Превью вложения по пути: изображение через `AppImage.memory`, иначе иконка.
class AttachmentPreview extends StatelessWidget {
  const AttachmentPreview({
    super.key,
    required this.gateway,
    required this.path,
    this.width = 64,
    this.height = 64,
    this.fallback,
  });

  final AttachmentGateway gateway;
  final String? path;
  final double width;
  final double height;
  final Widget? fallback;

  Future<({Uint8List? bytes, String? name})> _load(String source) async {
    final bytes = await gateway.readBytes(source);
    final name = await gateway.displayName(source);
    return (bytes: bytes, name: name);
  }

  @override
  Widget build(BuildContext context) {
    final source = path;
    if (source == null || source.isEmpty) {
      return SizedBox(width: width, height: height, child: fallback);
    }
    return FutureBuilder<({Uint8List? bytes, String? name})>(
      future: _load(source),
      builder: (context, snapshot) {
        final data = snapshot.data;
        final bytes = data?.bytes;
        if (bytes != null && bytes.isNotEmpty) {
          return ClipRRect(
            borderRadius: BorderRadius.circular(AppRadii.sm),
            child: AppImage.memory(
              bytes,
              width: width,
              height: height,
              fit: BoxFit.cover,
              semanticLabel: data?.name ?? '',
            ),
          );
        }
        return SizedBox(
          width: width,
          height: height,
          child: Center(
            child:
                fallback ??
                AppIcon(
                  shadcn.LucideIcons.fileText,
                  color: AppTheme.of(context).colorScheme.onSurfaceVariant,
                ),
          ),
        );
      },
    );
  }
}

/// Аватар питомца: фото из профиля или эмодзи-заглушка.
class PetAvatar extends StatelessWidget {
  const PetAvatar({
    super.key,
    required this.gateway,
    required this.photoPath,
    required this.emoji,
    this.size = 48,
  });

  final AttachmentGateway gateway;
  final String? photoPath;
  final String emoji;
  final double size;

  @override
  Widget build(BuildContext context) {
    return AttachmentPreview(
      gateway: gateway,
      path: photoPath,
      width: size,
      height: size,
      fallback: Center(
        child: AppText(
          emoji,
          style: AppTheme.of(context).textTheme.headlineSmall,
        ),
      ),
    );
  }
}

/// Поле выбора/замены/удаления вложения в форме.
class AttachmentField extends StatelessWidget {
  const AttachmentField({
    super.key,
    required this.label,
    required this.path,
    required this.gateway,
    required this.onChanged,
    required this.pickLabel,
    required this.replaceLabel,
    required this.removeLabel,
    required this.emptyLabel,
    this.imageOnly = false,
  });

  final String label;
  final String? path;
  final AttachmentGateway gateway;
  final ValueChanged<String?> onChanged;
  final String pickLabel;
  final String replaceLabel;
  final String removeLabel;
  final String emptyLabel;
  final bool imageOnly;

  Future<void> _pick() async {
    final picked = imageOnly
        ? await gateway.pickImage()
        : await gateway.pickFile();
    if (picked != null) onChanged(picked);
  }

  Future<void> _remove() async {
    await gateway.delete(path);
    onChanged(null);
  }

  @override
  Widget build(BuildContext context) {
    final theme = AppTheme.of(context);
    final hasFile = path != null && path!.isNotEmpty;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        AppText(label, style: theme.textTheme.bodyMedium),
        const SizedBox(height: AppSpacing.xs),
        AppCard(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              AttachmentPreview(
                gateway: gateway,
                path: path,
                width: 56,
                height: 56,
              ),
              const SizedBox(width: AppSpacing.sm),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    FutureBuilder<String?>(
                      future: hasFile ? gateway.displayName(path) : null,
                      builder: (context, snapshot) {
                        final waiting =
                            snapshot.connectionState == ConnectionState.waiting;
                        final name = snapshot.data;
                        return AppText(
                          hasFile ? (waiting ? '…' : (name ?? '')) : emptyLabel,
                          style: theme.textTheme.bodyMedium,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        );
                      },
                    ),
                    const SizedBox(height: AppSpacing.xxs),
                    Wrap(
                      spacing: AppSpacing.xs,
                      runSpacing: AppSpacing.xxs,
                      children: [
                        AppButton(
                          label: hasFile ? replaceLabel : pickLabel,
                          variant: AppButtonVariant.tonal,
                          icon: shadcn.LucideIcons.upload,
                          onPressed: _pick,
                        ),
                        if (hasFile)
                          AppButton(
                            label: removeLabel,
                            variant: AppButtonVariant.text,
                            icon: shadcn.LucideIcons.trash2,
                            onPressed: _remove,
                          ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
