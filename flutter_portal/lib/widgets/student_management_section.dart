import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class StudentManagementSection extends StatelessWidget {
  const StudentManagementSection({super.key});

  final List<Map<String, dynamic>> _students = const [
    {
      'id': '23KT1A0596',
      'name': 'LANKE DURGA VENKATA KRISHNA VARMA',
      'course': 'B.Tech',
      'semester': 'VI',
      'branch': 'CSE',
      'email': 'student1@college.edu',
      'phone': '+91 98765 43210',
      'attendance': '92%',
      'sgpa': '8.44',
    },
    {
      'id': '23KT1A0597',
      'name': 'ANOTHER STUDENT',
      'course': 'B.Tech',
      'semester': 'VI',
      'branch': 'CSE',
      'email': 'student2@college.edu',
      'phone': '+91 98765 43211',
      'attendance': '85%',
      'sgpa': '7.89',
    },
    {
      'id': '23KT1A0598',
      'name': 'THIRD STUDENT',
      'course': 'B.Tech',
      'semester': 'VI',
      'branch': 'CSE',
      'email': 'student3@college.edu',
      'phone': '+91 98765 43212',
      'attendance': '78%',
      'sgpa': '7.23',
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
            'STUDENT MANAGEMENT',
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
        
        // Search and Filter Bar
        Container(
          padding: const EdgeInsets.all(20),
          margin: const EdgeInsets.only(bottom: 20),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.05),
                blurRadius: 2,
                offset: const Offset(0, 1),
              ),
            ],
          ),
          child: Row(
            children: [
              Expanded(
                flex: 3,
                child: TextFormField(
                  decoration: InputDecoration(
                    labelText: 'Search Students',
                    hintText: 'Enter name, ID, or email',
                    prefixIcon: const Icon(Icons.search, color: Color(0xFF667eea)),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  ),
                ),
              ),
              const SizedBox(width: 20),
              Expanded(
                child: DropdownButtonFormField<String>(
                  value: 'All',
                  decoration: InputDecoration(
                    labelText: 'Semester',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  ),
                  items: ['All', 'I', 'II', 'III', 'IV', 'V', 'VI'].map((semester) {
                    return DropdownMenuItem(
                      value: semester,
                      child: Text(semester),
                    );
                  }).toList(),
                  onChanged: (value) {
                    // Filter by semester
                  },
                ),
              ),
              const SizedBox(width: 20),
              Expanded(
                child: DropdownButtonFormField<String>(
                  value: 'All',
                  decoration: InputDecoration(
                    labelText: 'Branch',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  ),
                  items: ['All', 'CSE', 'ECE', 'EEE', 'MECH', 'CIVIL'].map((branch) {
                    return DropdownMenuItem(
                      value: branch,
                      child: Text(branch),
                    );
                  }).toList(),
                  onChanged: (value) {
                    // Filter by branch
                  },
                ),
              ),
              const SizedBox(width: 20),
              ElevatedButton(
                onPressed: () {
                  _addNewStudent();
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF51cf66),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                child: Text(
                  'Add Student',
                  style: GoogleFonts.inter(
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
        ),
        
        // Statistics Cards
        _buildStatisticsCards(),
        
        const SizedBox(height: 20),
        
        // Students Table
        Expanded(
          child: Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 2,
                  offset: const Offset(0, 1),
                ),
              ],
            ),
            child: Column(
              children: [
                // Table Header
                Container(
                  padding: const EdgeInsets.all(15),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [Color(0xFF667eea), Color(0xFF764ba2)],
                    ),
                    borderRadius: const BorderRadius.only(
                      topLeft: Radius.circular(12),
                      topRight: Radius.circular(12),
                    ),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: Text(
                          'Student ID',
                          style: GoogleFonts.inter(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: Colors.white,
                          ),
                        ),
                      ),
                      Expanded(
                        flex: 2,
                        child: Text(
                          'Name',
                          style: GoogleFonts.inter(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: Colors.white,
                          ),
                        ),
                      ),
                      Expanded(
                        child: Text(
                          'Branch',
                          style: GoogleFonts.inter(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: Colors.white,
                          ),
                        ),
                      ),
                      Expanded(
                        child: Text(
                          'Semester',
                          style: GoogleFonts.inter(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: Colors.white,
                          ),
                        ),
                      ),
                      Expanded(
                        child: Text(
                          'Attendance',
                          style: GoogleFonts.inter(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: Colors.white,
                          ),
                        ),
                      ),
                      Expanded(
                        child: Text(
                          'SGPA',
                          style: GoogleFonts.inter(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: Colors.white,
                          ),
                        ),
                      ),
                      Expanded(
                        child: Text(
                          'Actions',
                          style: GoogleFonts.inter(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                
                // Student List
                Expanded(
                  child: ListView.builder(
                    itemCount: _students.length,
                    itemBuilder: (context, index) {
                      final student = _students[index];
                      return Container(
                        padding: const EdgeInsets.all(15),
                        decoration: BoxDecoration(
                          color: index % 2 == 0 ? Colors.transparent : Colors.grey.withOpacity(0.05),
                          border: Border(
                            bottom: BorderSide(
                              color: Colors.grey.withOpacity(0.2),
                              width: 0.5,
                            ),
                          ),
                        ),
                        child: Row(
                          children: [
                            Expanded(
                              child: Text(
                                student['id'],
                                style: GoogleFonts.inter(
                                  fontSize: 12,
                                  color: Colors.black87,
                                ),
                              ),
                            ),
                            Expanded(
                              flex: 2,
                              child: Text(
                                student['name'],
                                style: GoogleFonts.inter(
                                  fontSize: 12,
                                  color: Colors.black87,
                                ),
                              ),
                            ),
                            Expanded(
                              child: Text(
                                student['branch'],
                                style: GoogleFonts.inter(
                                  fontSize: 12,
                                  color: Colors.black87,
                                ),
                              ),
                            ),
                            Expanded(
                              child: Text(
                                student['semester'],
                                style: GoogleFonts.inter(
                                  fontSize: 12,
                                  color: Colors.black87,
                                ),
                              ),
                            ),
                            Expanded(
                              child: Container(
                                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                decoration: BoxDecoration(
                                  color: _getAttendanceColor(student['attendance']).withOpacity(0.2),
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Text(
                                  student['attendance'],
                                  style: GoogleFonts.inter(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w600,
                                    color: _getAttendanceColor(student['attendance']),
                                  ),
                                  textAlign: TextAlign.center,
                                ),
                              ),
                            ),
                            Expanded(
                              child: Text(
                                student['sgpa'],
                                style: GoogleFonts.inter(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600,
                                  color: const Color(0xFF667eea),
                                ),
                              ),
                            ),
                            Expanded(
                              child: Row(
                                children: [
                                  IconButton(
                                    onPressed: () {
                                      _viewStudentDetails(student);
                                    },
                                    icon: const Icon(
                                      Icons.visibility,
                                      color: Color(0xFF667eea),
                                      size: 18,
                                    ),
                                    tooltip: 'View Details',
                                  ),
                                  IconButton(
                                    onPressed: () {
                                      _editStudent(student);
                                    },
                                    icon: const Icon(
                                      Icons.edit,
                                      color: Color(0xFFffa502),
                                      size: 18,
                                    ),
                                    tooltip: 'Edit',
                                  ),
                                  IconButton(
                                    onPressed: () {
                                      _sendMessage(student);
                                    },
                                    icon: const Icon(
                                      Icons.message,
                                      color: Color(0xFF51cf66),
                                      size: 18,
                                    ),
                                    tooltip: 'Send Message',
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildStatisticsCards() {
    final statistics = [
      {
        'title': 'Total Students',
        'value': _students.length.toString(),
        'icon': Icons.people,
        'color': const Color(0xFF667eea),
      },
      {
        'title': 'Average Attendance',
        'value': '85%',
        'icon': Icons.trending_up,
        'color': const Color(0xFF51cf66),
      },
      {
        'title': 'Average SGPA',
        'value': '7.89',
        'icon': Icons.grade,
        'color': const Color(0xFFffa502),
      },
      {
        'title': 'Low Performers',
        'value': '3',
        'icon': Icons.warning,
        'color': const Color(0xFFff4757),
      },
    ];

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 4,
        childAspectRatio: 1.5,
        crossAxisSpacing: 15,
        mainAxisSpacing: 15,
      ),
      itemCount: statistics.length,
      itemBuilder: (context, index) {
        final stat = statistics[index];
        return Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                stat['color']!.withOpacity(0.1),
                stat['color']!.withOpacity(0.05),
              ],
            ),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: stat['color']!.withOpacity(0.3),
              width: 1,
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(
                stat['icon'],
                color: stat['color'],
                size: 30,
              ),
              const Spacer(),
              Text(
                stat['value']!,
                style: GoogleFonts.inter(
                  fontSize: 24,
                  fontWeight: FontWeight.w700,
                  color: stat['color'],
                ),
              ),
              const SizedBox(height: 5),
              Text(
                stat['title']!,
                style: GoogleFonts.inter(
                  fontSize: 12,
                  color: Colors.black54,
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Color _getAttendanceColor(String attendance) {
    final value = double.tryParse(attendance.replaceAll('%', '')) ?? 0;
    if (value >= 75) {
      return const Color(0xFF51cf66);
    } else if (value >= 60) {
      return const Color(0xFFffa502);
    } else {
      return const Color(0xFFff4757);
    }
  }

  void _addNewStudent() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          'Add new student functionality',
          style: GoogleFonts.inter(),
        ),
        backgroundColor: const Color(0xFF51cf66),
      ),
    );
  }

  void _viewStudentDetails(Map<String, dynamic> student) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(
          'Student Details',
          style: GoogleFonts.inter(
            fontSize: 18,
            fontWeight: FontWeight.w600,
          ),
        ),
        content: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              _buildDetailRow('ID', student['id']),
              _buildDetailRow('Name', student['name']),
              _buildDetailRow('Course', student['course']),
              _buildDetailRow('Branch', student['branch']),
              _buildDetailRow('Semester', student['semester']),
              _buildDetailRow('Email', student['email']),
              _buildDetailRow('Phone', student['phone']),
              _buildDetailRow('Attendance', student['attendance']),
              _buildDetailRow('SGPA', student['sgpa']),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: Text(
              'Close',
              style: GoogleFonts.inter(),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDetailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 80,
            child: Text(
              '$label:',
              style: GoogleFonts.inter(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: Colors.black87,
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: GoogleFonts.inter(
                fontSize: 14,
                color: Colors.black54,
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _editStudent(Map<String, dynamic> student) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          'Edit student: ${student['name']}',
          style: GoogleFonts.inter(),
        ),
        backgroundColor: const Color(0xFFffa502),
      ),
    );
  }

  void _sendMessage(Map<String, dynamic> student) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          'Send message to: ${student['name']}',
          style: GoogleFonts.inter(),
        ),
        backgroundColor: const Color(0xFF51cf66),
      ),
    );
  }
}
