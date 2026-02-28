import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class TeacherNavigation extends StatelessWidget {
  final String selectedSection;
  final Function(String) onSectionSelected;

  const TeacherNavigation({
    super.key,
    required this.selectedSection,
    required this.onSectionSelected,
  });

  final List<Map<String, String>> menuItems = const [
    {'id': 'profile', 'title': 'Profile', 'icon': 'person'},
    {'id': 'attendance', 'title': 'Attendance', 'icon': 'event_available'},
    {'id': 'marks', 'title': 'Marks', 'icon': 'grade'},
    {'id': 'students', 'title': 'Students', 'icon': 'people'},
    {'id': 'schedule', 'title': 'Class Schedule', 'icon': 'schedule'},
    {'id': 'assignments', 'title': 'Assignments', 'icon': 'assignment'},
    {'id': 'exams', 'title': 'Exams', 'icon': 'quiz'},
    {'id': 'reports', 'title': 'Reports', 'icon': 'assessment'},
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
              'TEACHER MENU',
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
                            Icon(
                              _getIconData(item['icon']!),
                              color: isSelected ? Colors.white : Colors.black87,
                              size: 20,
                            ),
                            const SizedBox(width: 10),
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
          
          // Quick Actions
          Container(
            padding: const EdgeInsets.only(top: 10),
            child: Column(
              children: [
                const Divider(color: Colors.grey300),
                const SizedBox(height: 10),
                Text(
                  'Quick Actions',
                  style: GoogleFonts.inter(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: Colors.black54,
                  ),
                ),
                const SizedBox(height: 10),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    IconButton(
                      onPressed: () {
                        // Quick mark attendance
                      },
                      icon: const Icon(
                        Icons.check_circle,
                        color: Color(0xFF51cf66),
                        size: 20,
                      ),
                      tooltip: 'Quick Attendance',
                    ),
                    IconButton(
                      onPressed: () {
                        // Quick marks entry
                      },
                      icon: const Icon(
                        Icons.edit_note,
                        color: Color(0xFF667eea),
                        size: 20,
                      ),
                      tooltip: 'Quick Marks',
                    ),
                    IconButton(
                      onPressed: () {
                        // Send notification
                      },
                      icon: const Icon(
                        Icons.send,
                        color: Color(0xFFffa502),
                        size: 20,
                      ),
                      tooltip: 'Send Notice',
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  IconData _getIconData(String iconName) {
    switch (iconName) {
      case 'person':
        return Icons.person;
      case 'event_available':
        return Icons.event_available;
      case 'grade':
        return Icons.grade;
      case 'people':
        return Icons.people;
      case 'schedule':
        return Icons.schedule;
      case 'assignment':
        return Icons.assignment;
      case 'quiz':
        return Icons.quiz;
      case 'assessment':
        return Icons.assessment;
      default:
        return Icons.circle;
    }
  }
}
