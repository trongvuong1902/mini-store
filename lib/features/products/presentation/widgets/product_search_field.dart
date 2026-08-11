import 'package:flutter/material.dart';

import '../../../../l10n/gen/app_localizations.dart';

/// Search field filtering the product list by name or barcode.
///
/// Filtering is realtime: every keystroke is reported through [onChanged], and
/// the cubit re-derives the visible products from the query. The field owns its
/// [TextEditingController] because the text is pure input state — the filtering
/// rule itself lives in the domain layer.
class ProductSearchField extends StatefulWidget {
  /// Creates the search field.
  const ProductSearchField({
    required this.query,
    required this.onChanged,
    super.key,
  });

  /// The query currently applied, used to keep the field and state in sync.
  final String query;

  /// Called on every change, including when the field is cleared.
  final ValueChanged<String> onChanged;

  @override
  State<ProductSearchField> createState() => _ProductSearchFieldState();
}

class _ProductSearchFieldState extends State<ProductSearchField> {
  late final TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: widget.query);
  }

  @override
  void didUpdateWidget(ProductSearchField oldWidget) {
    super.didUpdateWidget(oldWidget);
    // Only follow the state when it was changed from the outside, e.g. by the
    // clear action; never fight the user's own typing.
    if (widget.query != _controller.text) {
      _controller.text = widget.query;
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return TextField(
      controller: _controller,
      onChanged: widget.onChanged,
      textInputAction: TextInputAction.search,
      decoration: InputDecoration(
        hintText: l10n.searchHint,
        prefixIcon: const Icon(Icons.search),
        suffixIcon: _controller.text.isEmpty
            ? null
            : IconButton(
                tooltip: l10n.searchClear,
                icon: const Icon(Icons.close),
                onPressed: () {
                  _controller.clear();
                  widget.onChanged('');
                },
              ),
        isDense: true,
      ),
    );
  }
}
