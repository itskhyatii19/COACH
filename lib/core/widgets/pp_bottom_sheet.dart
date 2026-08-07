// Copyright 2024 PosePilot AI. All rights reserved.

import 'package:flutter/material.dart';

import 'package:posepilot_ai/core/constants/app_colors.dart';
import 'package:posepilot_ai/core/constants/app_dimensions.dart';

/// Shows a PosePilot modal bottom sheet.
///
/// Wraps [showModalBottomSheet] with design-system defaults:
/// drag handle, rounded top corners, safe-area insets, and
/// optional header/footer.
///
/// Returns the value passed to [Navigator.pop] when the sheet
/// is dismissed.
///
/// Usage:
/// ```dart
/// final result = await PPBottomSheet.show<String>(
///   context: context,
///   title: 'Select Pose',
///   builder: (context) => ListView(
///     shrinkWrap: true,
///     children: poses.map((p) => ListTile(
///       title: Text(p.name),
///       onTap: () => Navigator.pop(context, p.id),
///     )).toList(),
///   ),
/// );
/// ```
abstract final class PPBottomSheet {
  /// Shows a modal bottom sheet with PosePilot design-system defaults.
  ///
  /// - [title]: Optional header title text.
  /// - [subtitle]: Optional subtitle below the title.
  /// - [builder]: Builds the sheet body content.
  /// - [footerBuilder]: Builds action buttons pinned at the bottom.
  /// - [showDragHandle]: Whether to show the drag handle indicator.
  /// - [isScrollControlled]: Whether the sheet can expand to full height.
  /// - [isDismissible]: Whether tapping the scrim dismisses the sheet.
  /// - [enableDrag]: Whether the sheet can be dragged.
  /// - [useSafeArea]: Whether to respect device safe area insets.
  /// - [maxHeightFraction]: Maximum sheet height as a fraction of
  ///   screen height (0.0–1.0). Defaults to 0.9.
  /// - [initialChildSize]: Initial height fraction for a draggable
  ///   sheet. When provided, the sheet uses [DraggableScrollableSheet].
  /// - [minChildSize]: Minimum height fraction for the draggable sheet.
  /// - [backgroundColor]: Custom sheet background color.
  static Future<T?> show<T>({
    required BuildContext context,
    required WidgetBuilder builder,
    String? title,
    String? subtitle,
    WidgetBuilder? footerBuilder,
    bool showDragHandle = true,
    bool isScrollControlled = true,
    bool isDismissible = true,
    bool enableDrag = true,
    bool useSafeArea = true,
    double maxHeightFraction = 0.9,
    double? initialChildSize,
    double? minChildSize,
    Color? backgroundColor,
  }) {
    final theme = Theme.of(context);

    return showModalBottomSheet<T>(
      context: context,
      isScrollControlled: isScrollControlled,
      isDismissible: isDismissible,
      enableDrag: enableDrag,
      useSafeArea: useSafeArea,
      backgroundColor: backgroundColor ?? theme.colorScheme.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(AppDimensions.radiusXLarge),
        ),
      ),
      constraints: BoxConstraints(
        maxHeight:
            MediaQuery.sizeOf(context).height * maxHeightFraction,
      ),
      builder: (sheetContext) {
        Widget content;

        if (initialChildSize != null) {
          content = _buildDraggableSheet(
            context: sheetContext,
            bodyBuilder: builder,
            title: title,
            subtitle: subtitle,
            footerBuilder: footerBuilder,
            showDragHandle: showDragHandle,
            initialChildSize: initialChildSize,
            minChildSize: minChildSize ?? 0.25,
          );
        } else {
          content = _buildStandardSheet(
            context: sheetContext,
            bodyBuilder: builder,
            title: title,
            subtitle: subtitle,
            footerBuilder: footerBuilder,
            showDragHandle: showDragHandle,
          );
        }

        return content;
      },
    );
  }

  /// Builds a standard (non-draggable) sheet layout.
  static Widget _buildStandardSheet({
    required BuildContext context,
    required WidgetBuilder bodyBuilder,
    String? title,
    String? subtitle,
    WidgetBuilder? footerBuilder,
    bool showDragHandle = true,
  }) {
    return SafeArea(
      top: false,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (showDragHandle) _buildDragHandle(),
          if (title != null)
            _buildHeader(context, title, subtitle),
          Flexible(child: bodyBuilder(context)),
          if (footerBuilder != null)
            _buildFooter(context, footerBuilder),
        ],
      ),
    );
  }

  /// Builds a draggable scrollable sheet layout.
  static Widget _buildDraggableSheet({
    required BuildContext context,
    required WidgetBuilder bodyBuilder,
    required double initialChildSize,
    required double minChildSize,
    String? title,
    String? subtitle,
    WidgetBuilder? footerBuilder,
    bool showDragHandle = true,
  }) {
    return DraggableScrollableSheet(
      initialChildSize: initialChildSize,
      minChildSize: minChildSize,
      expand: false,
      builder: (dragContext, scrollController) {
        return SafeArea(
          top: false,
          child: Column(
            children: [
              if (showDragHandle) _buildDragHandle(),
              if (title != null)
                _buildHeader(dragContext, title, subtitle),
              Expanded(
                child: SingleChildScrollView(
                  controller: scrollController,
                  child: bodyBuilder(dragContext),
                ),
              ),
              if (footerBuilder != null)
                _buildFooter(dragContext, footerBuilder),
            ],
          ),
        );
      },
    );
  }

  /// Builds the drag handle indicator.
  static Widget _buildDragHandle() {
    return Padding(
      padding: const EdgeInsets.only(
        top: AppDimensions.spacing12,
        bottom: AppDimensions.spacing8,
      ),
      child: Center(
        child: Container(
          width: 32,
          height: 4,
          decoration: const BoxDecoration(
            color: AppColors.outlineVariant,
            borderRadius: AppDimensions.borderRadiusRound,
          ),
        ),
      ),
    );
  }

  /// Builds the header section with title and optional subtitle.
  static Widget _buildHeader(
    BuildContext context,
    String title,
    String? subtitle,
  ) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: AppDimensions.spacing24,
        vertical: AppDimensions.spacing8,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  title,
                  style: theme.textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              IconButton(
                icon: const Icon(Icons.close, size: AppDimensions.iconMedium),
                onPressed: () => Navigator.pop(context),
                tooltip: 'Close',
                padding: EdgeInsets.zero,
                constraints: const BoxConstraints(
                  minWidth: AppDimensions.touchTargetMin,
                  minHeight: AppDimensions.touchTargetMin,
                ),
              ),
            ],
          ),
          if (subtitle != null) ...[
            const SizedBox(height: AppDimensions.spacing4),
            Text(
              subtitle,
              style: theme.textTheme.bodySmall?.copyWith(
                color: AppColors.onSurfaceVariant,
              ),
            ),
          ],
          const SizedBox(height: AppDimensions.spacing8),
          const Divider(height: 1),
        ],
      ),
    );
  }

  /// Builds the pinned footer section with action buttons.
  static Widget _buildFooter(
    BuildContext context,
    WidgetBuilder footerBuilder,
  ) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        const Divider(height: 1),
        Padding(
          padding: const EdgeInsets.all(AppDimensions.spacing16),
          child: footerBuilder(context),
        ),
      ],
    );
  }
}
