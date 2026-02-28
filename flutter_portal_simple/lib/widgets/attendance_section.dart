import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AttendanceSection extends StatelessWidget {
  const AttendanceSection({super.key});

  final List<Map<String, dynamic>> attendanceData = const [
    {'subject': 'CD', 'held': 30, 'attend': 14, 'percentage': '46.67'},
    {'subject': 'CC', 'held': 25, 'attend': 14, 'percentage': '56.00'},
    {'subject': 'CNS', 'held': 24, 'attend': 14, 'percentage': '58.33'},
    {'subject': 'ML', 'held': 22, 'attend': 13, 'percentage': '59.09'},
    {'subject': 'SPM', 'held': 14, 'attend': 9, 'percentage': '64.29'},
    {'subject': 'LDIC', 'held': 40, 'attend': 29, 'percentage': '72.50'},
    {'subject': 'CCLAB', 'held': 20, 'attend': 11, 'percentage': '55.00'},
    {'subject': 'CNSLAB', 'held': 16, 'attend': 10, 'percentage': '62.50'},
    {'subject': 'SS', 'held': 11, 'attend': 3, 'percentage': '27.27'},
    {'subject': 'APT', 'held': 4, 'attend': 4, 'percentage': '100.00'},
    {'subject': 'CRTTECH', 'held': 12, 'attend': 6, 'percentage': '50.00'},
  ];

  @override
  Widget build(BuildContext context) {
    // Calculate totals
    final totalHeld = attendanceData.fold<int>(0, (sum, item) => sum + (item['held'] as int));
    final totalAttend = attendanceData.fold<int>(0, (sum, item) => sum + (item['attend'] as int));
    final totalPercentage = totalHeld > 0 ? ((totalAttend / totalHeld) * 100).toStringAsFixed(2) : '0.00';

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Title
        Container(
          width: double.infinity,
          margin: const EdgeInsets.only(bottom: 30),
          child: Text(
            'ATTENDANCE',
            style: GoogleFonts.inter(
              fontSize: 32,
              fontWeight: FontWeight.w700,
              color: const Color(0xFF667eea),
            ),
            textAlign: TextAlign.center,
          ),
        ),
        
        // Section Header
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(10),
          margin: const EdgeInsets.only(bottom: 15),
          decoration: BoxDecoration(
            color: const Color(0xFF667eea),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Text(
            'ATTENDANCE (Include other subjects)',
            style: GoogleFonts.inter(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: Colors.white,
            ),
            textAlign: TextAlign.center,
          ),
        ),
        
        // Attendance Table
        Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(8),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.05),
                blurRadius: 2,
                offset: const Offset(0, 1),
              ),
            ],
          ),
          child: DataTable(
            columnSpacing: 20,
            horizontalMargin: 20,
            headingRowColor: MaterialStateProperty.all(const Color(0xFF667eea)),
            dataRowHeight: 50,
            columns: const [
              DataColumn(
                label: Text(
                  'Sl.No.',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
                  ),
                ),
              ),
              DataColumn(
                label: Text(
                  'Subject',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
                  ),
                ),
              ),
              DataColumn(
                label: Text(
                  'Held',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
                  ),
                ),
              ),
              DataColumn(
                label: Text(
                  'Attend',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
                  ),
                ),
              ),
              DataColumn(
                label: Text(
                  '%',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
                  ),
                ),
              ),
            ],
            rows: [
              // Data rows
              ...attendanceData.asMap().entries.map((entry) {
                final index = entry.key;
                final data = entry.value;
                return DataRow(
                  color: MaterialStateProperty.all(
                    index % 2 == 0 ? Colors.transparent : Colors.grey.withOpacity(0.05),
                  ),
                  cells: [
                    DataCell(
                      Text(
                        (index + 1).toString(),
                        style: GoogleFonts.inter(
                          fontSize: 12,
                          color: Colors.black87,
                        ),
                      ),
                    ),
                    DataCell(
                      Text(
                        data['subject'],
                        style: GoogleFonts.inter(
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                          color: Colors.black87,
                        ),
                      ),
                    ),
                    DataCell(
                      Text(
                        data['held'].toString(),
                        style: GoogleFonts.inter(
                          fontSize: 12,
                          color: Colors.black54,
                        ),
                      ),
                    ),
                    DataCell(
                      Text(
                        data['attend'].toString(),
                        style: GoogleFonts.inter(
                          fontSize: 12,
                          color: Colors.black54,
                        ),
                      ),
                    ),
                    DataCell(
                      Text(
                        data['percentage'],
                        style: GoogleFonts.inter(
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                          color: _getPercentageColor(data['percentage']),
                        ),
                      ),
                    ),
                  ],
                );
              }).toList(),
              
              // Total row
              DataRow(
                color: MaterialStateProperty.all(
                  const Color(0xFF667eea).withOpacity(0.1),
                ),
                cells: [
                  DataCell(
                    Text(
                      '',
                      style: GoogleFonts.inter(
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        color: Colors.black87,
                      ),
                    ),
                  ),
                  DataCell(
                    Text(
                      'TOTAL',
                      style: GoogleFonts.inter(
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        color: Colors.black87,
                      ),
                    ),
                  ),
                  DataCell(
                    Text(
                      totalHeld.toString(),
                      style: GoogleFonts.inter(
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        color: Colors.black87,
                      ),
                    ),
                  ),
                  DataCell(
                    Text(
                      totalAttend.toString(),
                      style: GoogleFonts.inter(
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        color: Colors.black87,
                      ),
                    ),
                  ),
                  DataCell(
                    Text(
                      totalPercentage,
                      style: GoogleFonts.inter(
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        color: Colors.black87,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }

  Color _getPercentageColor(String percentage) {
    final value = double.tryParse(percentage) ?? 0;
    if (value >= 75) {
      return const Color(0xFF51cf66); // Green
    } else if (value >= 60) {
      return const Color(0xFFffa502); // Orange
    } else {
      return const Color(0xFFff4757); // Red
    }
  }
}
