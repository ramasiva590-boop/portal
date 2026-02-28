import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class MarksSection extends StatelessWidget {
  const MarksSection({super.key});

  final List<Map<String, dynamic>> internalMarks = const [
    {
      'type': 'Unit-1',
      'CD': '-',
      'CC': '-',
      'CNS': '-',
      'ML': '6/10',
      'SPM': '-',
      'LDIC': '-',
      'total': '6/10',
    },
    {
      'type': 'Unit-2',
      'CD': '-',
      'CC': '-',
      'CNS': '-',
      'ML': '8/10',
      'SPM': '-',
      'LDIC': '-',
      'total': '8/10',
    },
    {
      'type': 'Assignment-1',
      'CD': '-',
      'CC': '-',
      'CNS': '-',
      'ML': '5/5',
      'SPM': '-',
      'LDIC': '-',
      'total': '5/5',
    },
    {
      'type': 'Internal-I total',
      'CD': '-',
      'CC': '-',
      'CNS': '-',
      'ML': '33/45',
      'SPM': '-',
      'LDIC': '-',
      'total': '33/45',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Title
        Container(
          width: double.infinity,
          margin: const EdgeInsets.only(bottom: 30),
          child: Text(
            'INTERNAL MARKS',
            style: GoogleFonts.inter(
              fontSize: 32,
              fontWeight: FontWeight.w700,
              foreground: Paint()
                ..shader = const LinearGradient(
                  colors: [Color(0xFF667eea), Color(0xFF764ba2)],
                ).createShader(const Rect.fromLTWH(0, 0, 200, 50)),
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
            gradient: const LinearGradient(
              colors: [Color(0xFF667eea), Color(0xFF764ba2)],
            ),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Text(
            'Internal-I',
            style: GoogleFonts.inter(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: Colors.white,
            ),
            textAlign: TextAlign.center,
          ),
        ),
        
        // Internal Marks Table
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
            columnSpacing: 10,
            horizontalMargin: 10,
            headingRowColor: MaterialStateProperty.all(
              const LinearGradient(
                colors: [Color(0xFF667eea), Color(0xFF764ba2)],
              ).createShader(Rect.zero),
            ),
            dataRowHeight: 50,
            columns: const [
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
                  'CD',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
                  ),
                ),
              ),
              DataColumn(
                label: Text(
                  'CC',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
                  ),
                ),
              ),
              DataColumn(
                label: Text(
                  'CNS',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
                  ),
                ),
              ),
              DataColumn(
                label: Text(
                  'ML',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
                  ),
                ),
              ),
              DataColumn(
                label: Text(
                  'SPM',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
                  ),
                ),
              ),
              DataColumn(
                label: Text(
                  'LDIC',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
                  ),
                ),
              ),
              DataColumn(
                label: Text(
                  'Total',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
                  ),
                ),
              ),
            ],
            rows: internalMarks.map((mark) {
              final isTotal = mark['type'].toString().contains('total');
              return DataRow(
                color: MaterialStateProperty.all(
                  isTotal
                      ? LinearGradient(
                          colors: [
                            const Color(0xFF667eea).withOpacity(0.1),
                            const Color(0xFF764ba2).withOpacity(0.1),
                          ],
                        ).createShader(Rect.zero)
                      : Colors.transparent,
                ),
                cells: [
                  DataCell(
                    Text(
                      mark['type'],
                      style: GoogleFonts.inter(
                        fontSize: 12,
                        fontWeight: isTotal ? FontWeight.w700 : FontWeight.normal,
                        color: Colors.black87,
                      ),
                    ),
                  ),
                  DataCell(
                    Text(
                      mark['CD'],
                      style: GoogleFonts.inter(
                        fontSize: 12,
                        fontWeight: isTotal ? FontWeight.w700 : FontWeight.normal,
                        color: Colors.black54,
                      ),
                    ),
                  ),
                  DataCell(
                    Text(
                      mark['CC'],
                      style: GoogleFonts.inter(
                        fontSize: 12,
                        fontWeight: isTotal ? FontWeight.w700 : FontWeight.normal,
                        color: Colors.black54,
                      ),
                    ),
                  ),
                  DataCell(
                    Text(
                      mark['CNS'],
                      style: GoogleFonts.inter(
                        fontSize: 12,
                        fontWeight: isTotal ? FontWeight.w700 : FontWeight.normal,
                        color: Colors.black54,
                      ),
                    ),
                  ),
                  DataCell(
                    Text(
                      mark['ML'],
                      style: GoogleFonts.inter(
                        fontSize: 12,
                        fontWeight: isTotal ? FontWeight.w700 : FontWeight.normal,
                        color: mark['ML'] != '-' ? const Color(0xFF667eea) : Colors.black54,
                      ),
                    ),
                  ),
                  DataCell(
                    Text(
                      mark['SPM'],
                      style: GoogleFonts.inter(
                        fontSize: 12,
                        fontWeight: isTotal ? FontWeight.w700 : FontWeight.normal,
                        color: Colors.black54,
                      ),
                    ),
                  ),
                  DataCell(
                    Text(
                      mark['LDIC'],
                      style: GoogleFonts.inter(
                        fontSize: 12,
                        fontWeight: isTotal ? FontWeight.w700 : FontWeight.normal,
                        color: Colors.black54,
                      ),
                    ),
                  ),
                  DataCell(
                    Text(
                      mark['total'],
                      style: GoogleFonts.inter(
                        fontSize: 12,
                        fontWeight: isTotal ? FontWeight.w700 : FontWeight.normal,
                        color: mark['total'] != '-' ? const Color(0xFF667eea) : Colors.black54,
                      ),
                    ),
                  ),
                ],
              );
            }).toList(),
          ),
        ),
        
        const SizedBox(height: 20),
        
        // Achievements Section
        _buildSectionTitle('ACHIEVEMENTS'),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(10),
          margin: const EdgeInsets.only(bottom: 20),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: Colors.grey.withOpacity(0.2)),
          ),
          child: Text(
            'No achievements...',
            style: GoogleFonts.inter(
              fontSize: 14,
              color: Colors.black54,
            ),
            textAlign: TextAlign.center,
          ),
        ),
        
        // Paper Presentations Section
        _buildSectionTitle('PAPER PRESENTATIONS'),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(10),
          margin: const EdgeInsets.only(bottom: 20),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: Colors.grey.withOpacity(0.2)),
          ),
          child: Text(
            'No paper presentations...',
            style: GoogleFonts.inter(
              fontSize: 14,
              color: Colors.black54,
            ),
            textAlign: TextAlign.center,
          ),
        ),
        
        const SizedBox(height: 30),
        
        // Action Buttons
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF667eea),
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              child: Text(
                'Print',
                style: GoogleFonts.inter(
                  fontWeight: FontWeight.w600,
                  letterSpacing: 0.5,
                ),
              ),
            ),
            const SizedBox(width: 15),
            ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF51cf66),
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              child: Text(
                'Export',
                style: GoogleFonts.inter(
                  fontWeight: FontWeight.w600,
                  letterSpacing: 0.5,
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildSectionTitle(String title) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(10),
      margin: const EdgeInsets.only(bottom: 15),
      decoration: BoxDecoration(
        color: const Color(0xFF667eea).withOpacity(0.1),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        title,
        style: GoogleFonts.inter(
          fontSize: 16,
          fontWeight: FontWeight.w600,
          color: const Color(0xFF667eea),
        ),
        textAlign: TextAlign.center,
      ),
    );
  }
}
