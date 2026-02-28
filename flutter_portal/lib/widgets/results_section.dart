import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class ResultsSection extends StatelessWidget {
  const ResultsSection({super.key});

  final List<Map<String, dynamic>> semesters = const [
    {
      'semester': 'I Semester',
      'subjects': ['CE', 'IP', 'CHEM', 'BCME', 'LAC', 'CHEMLAB', 'EW', 'CELAB', 'CPLAB', 'HWYS'],
      'grades': ['B', 'C', 'B', 'C', 'S', 'A', 'A', 'S', 'S', 'S'],
      'credits': ['2.0', '3.0', '3.0', '3.0', '3.0', '1.0', '1.5', '1.0', '1.5', '0.5'],
      'sgpa': '8.44',
      'totalCredits': '19.5/19.5',
    },
    {
      'semester': 'II Semester',
      'subjects': ['BEEE', 'DEVC', 'EP', 'EG', 'NSS', 'DS', 'EEEW', 'EPL', 'ITW', 'DSL'],
      'grades': ['D', 'D', 'A', 'D', 'S', 'C', 'A', 'A', 'A', 'A'],
      'credits': ['3.0', '3.0', '3.0', '3.0', '0.5', '3.0', '1.5', '1.0', '1.0', '1.5'],
      'sgpa': '7.41',
      'totalCredits': '20.5/20.5',
    },
    {
      'semester': 'III Semester',
      'subjects': ['UHV', 'DMGT', 'DLCO', 'ADS', 'OOPJ', 'ADSLAB', 'OOPJLAB', 'PP', 'ES'],
      'grades': ['E', 'A', 'E', 'B', 'B', 'A', 'A', 'A', 'CO'],
      'credits': ['3.0', '3.0', '3.0', '3.0', '3.0', '1.5', '1.5', '2.0', '0.0'],
      'sgpa': '7.50',
      'totalCredits': '20/20',
    },
    {
      'semester': 'IV Semester',
      'subjects': ['MEFA', 'PS', 'OS', 'DBMS', 'SE', 'OSLAB', 'DBMSLAB', 'FSD-1', 'DTI'],
      'grades': ['D', 'A', 'C', 'C', 'D', 'S', 'A', 'S', 'S'],
      'credits': ['2.0', '3.0', '3.0', '3.0', '3.0', '1.5', '1.5', '2.0', '2.0'],
      'sgpa': '7.98',
      'totalCredits': '21/21',
    },
    {
      'semester': 'V Semester',
      'subjects': ['RES', 'MOOCS', 'DWDM', 'CN', 'FLAT', 'DMLAB', 'CNLAB', 'FSD-2', 'UIDLAB', 'CSP'],
      'grades': ['F', 'C', 'D', 'D', 'F', 'S', 'A', 'S', 'B', 'S'],
      'credits': ['-', '3.0', '3.0', '3.0', '-', '1.5', '1.5', '2.0', '1.0', '2.0'],
      'sgpa': '5.80',
      'totalCredits': '17/23',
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
            'EXTERNAL MARKS',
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
        
        // Semester Tables
        ...semesters.map((semester) => _buildSemesterTable(semester)),
        
        // Footer Summary
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(20),
          margin: const EdgeInsets.only(top: 20),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [Color(0xFF667eea), Color(0xFF764ba2)],
            ),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Text(
            'CGPA: 7.38   Credits: 98/104   66.30 %',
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

  Widget _buildSemesterTable(Map<String, dynamic> semester) {
    return Column(
      children: [
        // Semester Header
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
            semester['semester'],
            style: GoogleFonts.inter(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: Colors.white,
            ),
            textAlign: TextAlign.center,
          ),
        ),
        
        // Semester Table
        Container(
          margin: const EdgeInsets.only(bottom: 20),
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
                // Empty cell for alignment
                DataColumn(
                  label: Container(
                    width: 80,
                    padding: const EdgeInsets.all(12),
                    child: Text(
                      '',
                      style: GoogleFonts.inter(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
                
                // Subject columns
                ...semester['subjects'].map<String, DataColumn>((subject) {
                  return DataColumn(
                    label: Container(
                      width: 60,
                      padding: const EdgeInsets.all(12),
                      child: Text(
                        subject,
                        style: GoogleFonts.inter(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: Colors.white,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  );
                }),
                
                // SGPA column
                DataColumn(
                  label: Container(
                    width: 60,
                    padding: const EdgeInsets.all(12),
                    child: Text(
                      'SGPA',
                      style: GoogleFonts.inter(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
              ],
              rows: [
                // Grades row
                DataRow(
                  cells: [
                    DataCell(
                      Container(
                        width: 80,
                        padding: const EdgeInsets.all(12),
                        child: Text(
                          'Grade',
                          style: GoogleFonts.inter(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: Colors.black87,
                          ),
                        ),
                      ),
                    ),
                    ...semester['grades'].map<String, DataCell>((grade) {
                      return DataCell(
                        Container(
                          width: 60,
                          padding: const EdgeInsets.all(12),
                          child: Text(
                            grade,
                            style: GoogleFonts.inter(
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                              color: _getGradeColor(grade),
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ),
                      );
                    }),
                    DataCell(
                      Container(
                        width: 60,
                        padding: const EdgeInsets.all(12),
                        child: Text(
                          semester['sgpa'],
                          style: GoogleFonts.inter(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: const Color(0xFF667eea),
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ),
                  ],
                ),
                
                // Credits row
                DataRow(
                  cells: [
                    DataCell(
                      Container(
                        width: 80,
                        padding: const EdgeInsets.all(12),
                        child: Text(
                          'Credits',
                          style: GoogleFonts.inter(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: Colors.black87,
                          ),
                        ),
                      ),
                    ),
                    ...semester['credits'].map<String, DataCell>((credit) {
                      return DataCell(
                        Container(
                          width: 60,
                          padding: const EdgeInsets.all(12),
                          child: Text(
                            credit,
                            style: GoogleFonts.inter(
                              fontSize: 12,
                              color: Colors.black54,
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ),
                      );
                    }),
                    DataCell(
                      Container(
                        width: 60,
                        padding: const EdgeInsets.all(12),
                        child: Text(
                          semester['totalCredits'],
                          style: GoogleFonts.inter(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: const Color(0xFF667eea),
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Color _getGradeColor(String grade) {
    switch (grade) {
      case 'S':
        return const Color(0xFF51cf66); // Green
      case 'A':
        return const Color(0xFF51cf66); // Green
      case 'B':
        return const Color(0xFFffa502); // Orange
      case 'C':
        return const Color(0xFFff4757); // Red
      case 'D':
        return const Color(0xFFff4757); // Red
      case 'E':
        return const Color(0xFFff4757); // Red
      case 'F':
        return const Color(0xFFff4757); // Red
      case 'CO':
        return const Color(0xFFff4757); // Red
      default:
        return Colors.black54;
    }
  }
}
