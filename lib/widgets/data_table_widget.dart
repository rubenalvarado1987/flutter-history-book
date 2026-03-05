import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class TableColumn {
  final String id;
  final String label;
  final bool sortable;
  final double? flex;

  const TableColumn({
    required this.id,
    required this.label,
    this.sortable = true,
    this.flex,
  });
}

class DataTableWidget extends StatefulWidget {
  final List<TableColumn> columns;
  final List<Map<String, dynamic>> rows;

  const DataTableWidget({
    super.key,
    required this.columns,
    required this.rows,
  });

  @override
  State<DataTableWidget> createState() => _DataTableWidgetState();
}

class _DataTableWidgetState extends State<DataTableWidget> {
  String? _sortColumn;
  bool _sortAscending = true;
  late List<Map<String, dynamic>> _sortedRows;

  @override
  void initState() {
    super.initState();
    _sortedRows = List.from(widget.rows);
  }

  void _sort(String columnId) {
    setState(() {
      if (_sortColumn == columnId) {
        _sortAscending = !_sortAscending;
      } else {
        _sortColumn = columnId;
        _sortAscending = true;
      }
      _sortedRows.sort((a, b) {
        final aVal = a[columnId]?.toString() ?? '';
        final bVal = b[columnId]?.toString() ?? '';
        final cmp = aVal.compareTo(bVal);
        return _sortAscending ? cmp : -cmp;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.gray200),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: ConstrainedBox(
          constraints: BoxConstraints(minWidth: MediaQuery.of(context).size.width - 32),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Header
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                decoration: const BoxDecoration(
                  color: AppColors.gray50,
                  borderRadius: BorderRadius.vertical(top: Radius.circular(12)),
                  border: Border(bottom: BorderSide(color: AppColors.gray200)),
                ),
                child: Row(
                  children: widget.columns.map((col) {
                    return Expanded(
                      flex: (col.flex ?? 1).toInt(),
                      child: GestureDetector(
                        onTap: col.sortable ? () => _sort(col.id) : null,
                        child: Row(
                          children: [
                            Text(
                              col.label,
                              style: const TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.w600,
                                color: AppColors.gray600,
                              ),
                            ),
                            if (col.sortable) ...[
                              const SizedBox(width: 4),
                              Icon(
                                _sortColumn == col.id
                                    ? (_sortAscending
                                        ? Icons.arrow_upward
                                        : Icons.arrow_downward)
                                    : Icons.unfold_more,
                                size: 12,
                                color: _sortColumn == col.id
                                    ? AppColors.primary
                                    : AppColors.gray400,
                              ),
                            ],
                          ],
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ),
              // Rows
              ..._sortedRows.asMap().entries.map((entry) {
                final idx = entry.key;
                final row = entry.value;
                return Container(
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 11),
                  decoration: BoxDecoration(
                    color: idx.isOdd ? AppColors.gray50 : AppColors.white,
                    border: const Border(
                      bottom: BorderSide(color: AppColors.gray100),
                    ),
                  ),
                  child: Row(
                    children: widget.columns.map((col) {
                      final cellValue = row[col.id];
                      return Expanded(
                        flex: (col.flex ?? 1).toInt(),
                        child: _buildCell(col.id, cellValue),
                      );
                    }).toList(),
                  ),
                );
              }),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCell(String colId, dynamic value) {
    if (colId == 'status') {
      final statusColors = {
        'active': AppColors.success,
        'activo': AppColors.success,
        'inactive': AppColors.gray400,
        'inactivo': AppColors.gray400,
        'pending': AppColors.warning,
        'pendiente': AppColors.warning,
      };
      final color = statusColors[value?.toString().toLowerCase()] ?? AppColors.gray400;
      return Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
        decoration: BoxDecoration(
          color: color.withOpacity(0.1),
          borderRadius: BorderRadius.circular(20),
        ),
        constraints: const BoxConstraints(maxWidth: 90),
        child: Text(
          value?.toString() ?? '',
          style: TextStyle(
            fontSize: 11,
            fontWeight: FontWeight.w600,
            color: color,
          ),
          textAlign: TextAlign.center,
        ),
      );
    }

    return Text(
      value?.toString() ?? '-',
      style: const TextStyle(fontSize: 12, color: AppColors.gray700),
      overflow: TextOverflow.ellipsis,
    );
  }
}
