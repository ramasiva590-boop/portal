import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class ClassScheduleSection extends StatelessWidget {
  const ClassScheduleSection({super.key});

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
            'CLASS SCHEDULE',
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
        
        // Week View Toggle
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
                child: ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF667eea),
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: Text(
                    'Week View',
                    style: GoogleFonts.inter(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: const Color(0xFF667eea),
                    side: const BorderSide(color: Color(0xFF667eea)),
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: Text(
                    'Month View',
                    style: GoogleFonts.inter(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
        
        // Schedule Table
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
            child: SingleChildScrollView(
              child: _buildWeeklySchedule(),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildWeeklySchedule() {
    final timeSlots = [
      '9:00-10:00',
      '10:00-11:00',
      '11:00-12:00',
      '12:00-1:00',
      '1:00-2:00',
      '2:00-3:00',
      '3:00-4:00',
      '4:00-5:00',
    ];

    final days = ['Monday', 'Tuesday', 'Wednesday', 'Thursday', 'Friday', 'Saturday'];

    final schedule = {
      'Monday': {
        '9:00-10:00': {'subject': 'CD', 'room': 'Lab 301', 'type': 'Theory'},
        '10:00-11:00': {'subject': 'CC', 'room': 'Class 201', 'type': 'Theory'},
        '11:00-12:00': {'subject': 'CNS', 'room': 'Lab 302', 'type': 'Lab'},
        '2:00-3:00': {'subject': 'ML', 'room': 'Class 203', 'type': 'Theory'},
        '3:00-4:00': {'subject': 'SPM', 'room': 'Lab 301', 'type': 'Lab'},
      },
      'Tuesday': {
        '9:00-10:00': {'subject': 'CC', 'room': 'Class 201', 'type': 'Theory'},
        '10:00-11:00': {'subject': 'CNS', 'room': 'Lab 302', 'type': 'Lab'},
        '11:00-12:00': {'subject': 'LDIC', 'room': 'Class 205', 'type': 'Theory'},
        '2:00-3:00': {'subject': 'CD', 'room': 'Class 201', 'type': 'Theory'},
        '3:00-5:00': {'subject': 'CCLAB', 'room': 'Lab 301', 'type': 'Lab'},
      },
      'Wednesday': {
        '9:00-10:00': {'subject': 'ML', 'room': 'Class 203', 'type': 'Theory'},
        '10:00-11:00': {'subject': 'SPM', 'room': 'Class 205', 'type': 'Theory'},
        '11:00-12:00': {'subject': 'CD', 'room': 'Lab 301', 'type': 'Lab'},
        '2:00-4:00': {'subject': 'CNSLAB', 'room': 'Lab 302', 'type': 'Lab'},
      },
      'Thursday': {
        '9:00-10:00': {'subject': 'LDIC', 'room': 'Class 205', 'type': 'Theory'},
        '10:00-11:00': {'subject': 'CD', 'room': 'Class 201', 'type': 'Theory'},
        '11:00-12:00': {'subject': 'CC', 'room': 'Lab 301', 'type': 'Lab'},
        '2:00-3:00': {'subject': 'ML', 'room': 'Class 203', 'type': 'Theory'},
        '3:00-4:00': {'subject': 'SPM', 'room': 'Class 205', 'type': 'Theory'},
      },
      'Friday': {
        '9:00-10:00': {'subject': 'CNS', 'room': 'Lab 302', 'type': 'Lab'},
        '10:00-11:00': {'subject': 'LDIC', 'room': 'Class 205', 'type': 'Theory'},
        '11:00-12:00': {'subject': 'CC', 'room': 'Class 201', 'type': 'Theory'},
        '2:00-3:00': {'subject': 'CD', 'room': 'Lab 301', 'type': 'Lab'},
        '3:00-5:00': {'subject': 'CCLAB', 'room': 'Lab 301', 'type': 'Lab'},
      },
      'Saturday': {
        '9:00-11:00': {'subject': 'CNSLAB', 'room': 'Lab 302', 'type': 'Lab'},
        '11:00-12:00': {'subject': 'ML', 'room': 'Class 203', 'type': 'Theory'},
      },
    };

    return Table(
      border: TableBorder.all(color: Colors.grey.withOpacity(0.3)),
      columnWidths: {
        0: const FixedColumnWidth(120),
        ...List.generate(6, (index) => const FixedColumnWidth(150)),
      },
      children: [
        // Header row
        TableRow(
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [Color(0xFF667eea), Color(0xFF764ba2)],
            ),
          ),
          children: [
            _buildHeaderCell('Time'),
            ...days.map((day) => _buildHeaderCell(day)).toList(),
          ],
        ),
        
        // Time slot rows
        ...timeSlots.map((timeSlot) {
          return TableRow(
            children: [
              _buildTimeCell(timeSlot),
              ...days.map((day) {
                final classInfo = schedule[day]?[timeSlot];
                return _buildClassCell(classInfo);
              }).toList(),
            ],
          );
        }).toList(),
      ],
    );
  }

  Widget _buildHeaderCell(String text) {
    return Container(
      padding: const EdgeInsets.all(12),
      child: Text(
        text,
        style: GoogleFonts.inter(
          fontSize: 12,
          fontWeight: FontWeight.w600,
          color: Colors.white,
        ),
        textAlign: TextAlign.center,
      ),
    );
  }

  Widget _buildTimeCell(String time) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFF667eea).withOpacity(0.1),
        border: Border(
          right: BorderSide(color: Colors.grey.withOpacity(0.3)),
        ),
      ),
      child: Text(
        time,
        style: GoogleFonts.inter(
          fontSize: 11,
          fontWeight: FontWeight.w600,
          color: const Color(0xFF667eea),
        ),
        textAlign: TextAlign.center,
      ),
    );
  }

  Widget _buildClassCell(Map<String, dynamic>? classInfo) {
    if (classInfo == null) {
      return Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.grey.withOpacity(0.05),
          border: Border(
            right: BorderSide(color: Colors.grey.withOpacity(0.3)),
          ),
        ),
        child: const SizedBox(),
      );
    }

    Color cellColor;
    switch (classInfo['type']) {
      case 'Theory':
        cellColor = const Color(0xFF667eea).withOpacity(0.1);
        break;
      case 'Lab':
        cellColor = const Color(0xFF51cf66).withOpacity(0.1);
        break;
      default:
        cellColor = Colors.grey.withOpacity(0.05);
    }

    return Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: cellColor,
        border: Border(
          right: BorderSide(color: Colors.grey.withOpacity(0.3)),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            classInfo['subject'],
            style: GoogleFonts.inter(
              fontSize: 11,
              fontWeight: FontWeight.w600,
              color: classInfo['type'] == 'Theory' 
                  ? const Color(0xFF667eea)
                  : const Color(0xFF51cf66),
            ),
          ),
          const SizedBox(height: 2),
          Text(
            classInfo['room'],
            style: GoogleFonts.inter(
              fontSize: 10,
              color: Colors.black54,
            ),
          ),
          Text(
            classInfo['type'],
            style: GoogleFonts.inter(
              fontSize: 9,
              color: Colors.black38,
            ),
          ),
        ],
      ),
    );
  }
}
