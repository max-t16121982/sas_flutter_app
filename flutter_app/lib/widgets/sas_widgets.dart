import 'package:flutter/material.dart';
import 'app_shell_scope.dart';

/// Reusable professional screen shell for all CRUD/list screens in SAS App.
/// Provides consistent AppBar, gradient header, search bar, FAB, and responsive layout.
class SasScreenShell extends StatelessWidget {
  final String title;
  final IconData icon;
  final Widget body;
  final VoidCallback? onAdd;
  final String? addButtonLabel;
  final List<Widget>? actions;

  const SasScreenShell({
    super.key,
    required this.title,
    required this.icon,
    required this.body,
    this.onAdd,
    this.addButtonLabel,
    this.actions,
  });

  @override
  Widget build(BuildContext context) {
    final shell = AppShellScope.maybeOf(context);

    return Scaffold(
      backgroundColor: const Color(0xFFF3F4F6),
      appBar: AppBar(
        automaticallyImplyLeading: shell == null,
        leading: shell != null && shell.hasDrawer
            ? IconButton(
                icon: const Icon(Icons.menu),
                tooltip: 'Open menu',
                onPressed: shell.openDrawer,
              )
            : null,
        title: LayoutBuilder(
          builder: (context, constraints) {
            return SizedBox(
              width: constraints.maxWidth,
              child: Row(
                children: [
                  Icon(icon, color: Colors.white, size: 22),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      title,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 18,
                        color: Colors.white,
                        letterSpacing: 0.5,
                      ),
                      overflow: TextOverflow.ellipsis,
                      maxLines: 1,
                    ),
                  ),
                ],
              ),
            );
          },
        ),
        elevation: 3,
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFF1e3c72), Color(0xFF2a5298)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
        foregroundColor: Colors.white,
        actions: actions,
      ),
      body: body,
      floatingActionButton: onAdd != null
          ? FloatingActionButton.extended(
              onPressed: onAdd,
              backgroundColor: const Color(0xFF1e3c72),
              foregroundColor: Colors.white,
              icon: const Icon(Icons.add),
              label: Text(addButtonLabel ?? 'Add New'),
            )
          : null,
    );
  }
}

/// Reusable CRUD data table card with search, used across all master screens.
class SasDataCard extends StatelessWidget {
  final String searchHint;
  final String searchText;
  final ValueChanged<String> onSearchChanged;
  final List<DataColumn> columns;
  final List<DataRow> rows;
  final bool isLoading;
  final String? emptyMessage;

  const SasDataCard({
    super.key,
    this.searchHint = 'Search...',
    required this.searchText,
    required this.onSearchChanged,
    required this.columns,
    required this.rows,
    this.isLoading = false,
    this.emptyMessage,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      margin: const EdgeInsets.all(16),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Column(
        children: [
          // Search bar
          Padding(
            padding: const EdgeInsets.all(16),
            child: TextField(
              onChanged: onSearchChanged,
              decoration: InputDecoration(
                hintText: searchHint,
                prefixIcon: const Icon(Icons.search, color: Color(0xFF1e3c72)),
                filled: true,
                fillColor: const Color(0xFFF3F4F6),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide.none,
                ),
                contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              ),
            ),
          ),
          const Divider(height: 1),
          // Table content
          Expanded(
            child: isLoading
                ? const Center(
                    child: CircularProgressIndicator(
                      valueColor: AlwaysStoppedAnimation<Color>(Color(0xFF1e3c72)),
                    ),
                  )
                : rows.isEmpty
                    ? Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.inbox_outlined, size: 64, color: Colors.grey[400]),
                            const SizedBox(height: 12),
                            Text(
                              emptyMessage ?? 'No records found',
                              style: TextStyle(color: Colors.grey[600], fontSize: 16),
                            ),
                          ],
                        ),
                      )
                    : LayoutBuilder(
                        builder: (context, constraints) {
                          final tableWidth = constraints.maxWidth < 720
                              ? 720.0
                              : constraints.maxWidth;
                          return SingleChildScrollView(
                            scrollDirection: Axis.vertical,
                            child: SingleChildScrollView(
                              scrollDirection: Axis.horizontal,
                              child: ConstrainedBox(
                                constraints: BoxConstraints(minWidth: tableWidth),
                                child: DataTable(
                                  columnSpacing: 20,
                                  headingRowColor: WidgetStateProperty.all(
                                    const Color(0xFF1e3c72).withValues(alpha: 0.05),
                                  ),
                                  headingTextStyle: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: Color(0xFF1e3c72),
                                    fontSize: 13,
                                  ),
                                  dataTextStyle: const TextStyle(fontSize: 13, color: Colors.black87),
                                  columns: columns,
                                  rows: rows,
                                ),
                              ),
                            ),
                          );
                        },
                      ),
          ),
        ],
      ),
    );
  }
}

/// Reusable dialog for creating/editing master records.
class SasFormDialog extends StatelessWidget {
  final String title;
  final GlobalKey<FormState> formKey;
  final List<Widget> fields;
  final VoidCallback onSave;
  final bool isLoading;

  const SasFormDialog({
    super.key,
    required this.title,
    required this.formKey,
    required this.fields,
    required this.onSave,
    this.isLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF1e3c72))),
      content: SizedBox(
        width: 500,
        child: Form(
          key: formKey,
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: fields,
            ),
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancel'),
        ),
        ElevatedButton(
          onPressed: isLoading ? null : onSave,
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF1e3c72),
            foregroundColor: Colors.white,
          ),
          child: isLoading
              ? const SizedBox(width: 20, height: 20, child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white))
              : const Text('Save'),
        ),
      ],
    );
  }
}

/// Reusable styled text form field for forms.
Widget sasTextField({
  required String label,
  required TextEditingController controller,
  String? Function(String?)? validator,
  TextInputType keyboardType = TextInputType.text,
  int maxLines = 1,
  bool readOnly = false,
}) {
  return Padding(
    padding: const EdgeInsets.only(bottom: 14),
    child: TextFormField(
      controller: controller,
      validator: validator,
      keyboardType: keyboardType,
      maxLines: maxLines,
      readOnly: readOnly,
      decoration: InputDecoration(
        labelText: label,
        labelStyle: const TextStyle(color: Color(0xFF1e3c72), fontSize: 13),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: Color(0xFF1e3c72), width: 1.5),
        ),
        contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      ),
    ),
  );
}
