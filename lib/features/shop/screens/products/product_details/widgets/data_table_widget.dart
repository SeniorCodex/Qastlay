import 'package:flutter/material.dart';

class DataTableWidget extends StatelessWidget {
  final List<String> columnHeaders;
  final List<List<String>> rowData;

  const DataTableWidget({
    super.key,
    required this.columnHeaders,
    required this.rowData,
  });

  @override
  Widget build(BuildContext context) {
    return DataTable(
      columns: columnHeaders.map(
              (header) => DataColumn(label: Text(header))
      ).toList(),
      rows: rowData.map(
              (row) => DataRow(cells: row.map((cell) => DataCell(Text(cell))).toList())
      ).toList(),
    );
  }
}