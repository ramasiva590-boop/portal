import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AcademicRegisterSection extends StatelessWidget {
  const AcademicRegisterSection({super.key});

  final List<Map<String, dynamic>> attendanceData = const [
    {'slNo': '1', 'subject': 'CD', 'attendance': ['P', 'P', 'A', 'P', 'P', 'P', 'A', 'P', 'P', 'P', 'A', 'P', 'P', 'P', 'P', 'P']},
    {'slNo': '2', 'subject': 'CC', 'attendance': ['P', 'A', 'P', 'P', 'P', 'A', 'P', 'P', 'P', 'P', 'P', 'A', 'P', 'P', 'P', 'P']},
    {'slNo': '3', 'subject': 'CNS', 'attendance': ['P', 'P', 'P', 'A', 'P', 'P', 'P', 'A', 'P', 'P', 'P', 'P', 'A', 'P', 'P', 'P']},
    {'slNo': '4', 'subject': 'ML', 'attendance': ['A', 'P', 'P', 'P', 'P', 'P', 'P', 'P', 'A', 'P', 'P', 'P', 'P', 'A', 'P', 'P']},
    {'slNo': '5', 'subject': 'SPM', 'attendance': ['P', 'P', 'P', 'P', 'A', 'P', 'P', 'P', 'P', 'A', 'P', 'P', 'P', 'P', 'A', 'P']},
    {'slNo': '6', 'subject': 'LDIC', 'attendance': ['P', 'P', 'P', 'P', 'P', 'A', 'P', 'P', 'P', 'P', 'P', 'A', 'P', 'P', 'P', 'P']},
    {'slNo': '7', 'subject': 'CCLAB', 'attendance': ['P', 'A', 'P', 'P', 'P', 'P', 'A', 'P', 'P', 'P', 'P', 'P', 'A', 'P', 'P', 'P']},
    {'slNo': '8', 'subject': 'CNSLAB', 'attendance': ['P', 'P', 'P', 'A', 'P', 'P', 'P', 'P', 'A', 'P', 'P', 'P', 'P', 'P', 'A', 'P']},
    {'slNo': '9', 'subject': 'SS', 'attendance': ['A', 'P', 'P', 'P', 'A', 'P', 'P', 'P', 'P', 'A', 'P', 'P', 'P', 'P', 'P', 'A']},
    {'slNo': '10', 'subject': 'APT', 'attendance': ['P', 'P', 'P', 'P', 'P', 'P', 'P', 'P', 'P', 'P', 'P', 'P', 'P', 'P', 'P', 'P']},
    {'slNo': '11', 'subject': 'CRTTECH', 'attendance': ['P', 'P', 'A', 'P', 'P', 'P', 'P', 'A', 'P', 'P', 'P', 'P', 'A', 'P', 'P', 'P']},
  ];

  final List<String> dates = const [
    '08/12', '09/12', '10/12', '11/12', '12/12', '13/12', '14/12', '15/12',
    '16/12', '17/12', '18/12', '19/12', '20/12', '21/12', '22/12'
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
            'ACADEMIC REGISTER',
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
            'Attendance Register - December 2024',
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
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: DataTable(
              columnSpacing: 0,
              horizontalMargin: 0,
              headingRowColor: MaterialStateProperty.all(
                const LinearGradient(
                  colors: [Color(0xFF667eea), Color(0xFF764ba2)],
                ).createShader(Rect.zero),
              ),
              dataRowHeight: 50,
              columns: [
                // Sl.No Column
                DataColumn(
                  label: Container(
                    padding: const EdgeInsets.all(12),
                    child: Text(
                      'Sl.No',
                      style: GoogleFonts.inter(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
                
                // Subject Column
                DataColumn(
                  label: Container(
                    padding: const EdgeInsets.all(12),
                    child: Text(
                      'Subject',
                      style: GoogleFonts.inter(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
                
                // Date Columns
                ...dates.map((date) => DataColumn(
                  label: Container(
                    padding: const EdgeInsets.all(12),
                    child: Text(
                      date,
                      style: GoogleFonts.inter(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                      ),
                    ),
                  ),
                )),
              ],
              rows: attendanceData.map((data) {
                return DataRow(
                  color: MaterialStateProperty.all(Colors.transparent),
                  cells: [
                    // Sl.No Cell
                    DataCell(
                      Container(
                        padding: const EdgeInsets.all(12),
                        child: Text(
                          data['slNo'],
                          style: GoogleFonts.inter(
                            fontSize: 12,
                            color: Colors.black87,
                          ),
                        ),
                      ),
                    ),
                    
                    // Subject Cell
                    DataCell(
                      Container(
                        padding: const EdgeInsets.all(12),
                        child: Text(
                          data['subject'],
                          style: GoogleFonts.inter(
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                            color: Colors.black87,
                          ),
                        ),
                      ),
                    ),
                    
                    // Attendance Cells
                    ...data['attendance'].map<String, DataCell>((attendance) {
                      return DataCell(
                        Container(
                          padding: const EdgeInsets.all(12),
                          child: Text(
                            attendance,
                            style: GoogleFonts.inter(
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                              color: attendance == 'P' 
                                  ? const Color(0xFF51cf66) 
                                  : const Color(0xFFff4757),
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ),
                      );
                    }),
                  ],
                );
              }).toList(),
            ),
          ),
        ),
        
        const SizedBox(height: 20),
        
        // Footer Summary
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [Color(0xFF667eea), Color(0xFF764ba2)],
            ),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Text(
            'Total Attendance: 127/218 (58.26%)',
            style: GoogleFonts.inter(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: Colors.white,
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
}
