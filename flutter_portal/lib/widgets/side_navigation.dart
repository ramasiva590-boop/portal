import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class SideNavigation extends StatelessWidget {
  final String selectedSection;
  final Function(String) onSectionSelected;

  const SideNavigation({
    super.key,
    required this.selectedSection,
    required this.onSectionSelected,
  });

  final List<Map<String, String>> menuItems = const [
    {'id': 'profile', 'title': 'Profile'},
    {'id': 'academic-register', 'title': 'Academic Register'},
    {'id': 'academic-calendar', 'title': 'Academic Calendar'},
    {'id': 'assignments-report', 'title': 'Assignments Report'},
    {'id': 'attendance', 'title': 'Attendance'},
    {'id': 'backlogs', 'title': 'Backlogs'},
    {'id': 'exam-schedule', 'title': 'Exam Schedule'},
    {'id': 'marks', 'title': 'Marks'},
    {'id': 'results', 'title': 'Results'},
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 250,
      margin: const EdgeInsets.all(20),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.95),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
        border: Border.all(
          color: Colors.white.withOpacity(0.2),
          width: 1,
        ),
      ),
      child: Column(
        children: [
          // Header
          Container(
            margin: const EdgeInsets.only(bottom: 15),
            child: Text(
              'MENU',
              style: GoogleFonts.inter(
                fontSize: 18,
                fontWeight: FontWeight.w700,
                color: Colors.black87,
                letterSpacing: 1,
              ),
              textAlign: TextAlign.center,
            ),
          ),
          
          // Menu Items
          Expanded(
            child: ListView.builder(
              itemCount: menuItems.length,
              itemBuilder: (context, index) {
                final item = menuItems[index];
                final isSelected = selectedSection == item['id'];
                
                return Container(
                  margin: const EdgeInsets.only(bottom: 8),
                  child: Material(
                    color: Colors.transparent,
                    child: InkWell(
                      onTap: () => onSectionSelected(item['id']!),
                      borderRadius: BorderRadius.circular(12),
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 300),
                        padding: const EdgeInsets.all(15),
                        decoration: BoxDecoration(
                          color: isSelected
                              ? const LinearGradient(
                                  colors: [Color(0xFF667eea), Color(0xFF764ba2)],
                                ).createShader(Rect.zero)
                              : const Color(0xFF667eea).withOpacity(0.1),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: isSelected
                                ? Colors.transparent
                                : const Color(0xFF667eea).withOpacity(0.2),
                            width: 1,
                          ),
                        ),
                        child: Row(
                          children: [
                            AnimatedContainer(
                              duration: const Duration(milliseconds: 300),
                              margin: const EdgeInsets.only(right: 10),
                              child: Icon(
                                isSelected ? Icons.arrow_drop_down : Icons.arrow_right,
                                color: isSelected ? Colors.white : Colors.black87,
                                size: 20,
                              ),
                            ),
                            Expanded(
                              child: Text(
                                item['title']!,
                                style: GoogleFonts.inter(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w500,
                                  color: isSelected ? Colors.white : Colors.black87,
                                ),
                              ),
                            ),
                          ],
                        ),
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
