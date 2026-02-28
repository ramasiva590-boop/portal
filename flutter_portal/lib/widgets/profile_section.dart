import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class ProfileSection extends StatefulWidget {
  const ProfileSection({super.key});

  @override
  State<ProfileSection> createState() => _ProfileSectionState();
}

class _ProfileSectionState extends State<ProfileSection> {
  final List<String> _expandedSections = [];

  void _toggleSection(String sectionId) {
    setState(() {
      if (_expandedSections.contains(sectionId)) {
        _expandedSections.remove(sectionId);
      } else {
        _expandedSections.add(sectionId);
      }
    });
  }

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
            'STUDENT PROFILE',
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
        
        // Bio Data Section
        _buildExpandableSection(
          'biodata',
          '▶ BIO-DATA',
          _buildBiodataContent(),
        ),
        
        // Performance Present Section
        _buildExpandableSection(
          'performance-present',
          '▶ PERFORMANCE (Present)',
          _buildPerformancePresentContent(),
        ),
        
        // Performance Past Section
        _buildExpandableSection(
          'performance-past',
          '▶ PERFORMANCE (Past)',
          _buildPerformancePastContent(),
        ),
        
        // Backlogs Section
        _buildExpandableSection(
          'backlogs',
          '▶ BACKLOGS',
          _buildBacklogsContent(),
        ),
        
        // Counseling and Disciplinary Sections
        _buildExpandableSection(
          'counseling',
          '▶ COUNSELING DETAILS',
          const Center(child: Text('No counseling details available')),
        ),
        
        _buildExpandableSection(
          'disciplinary',
          '▶ DISCIPLINARY ACTION',
          const Center(child: Text('No disciplinary actions')),
        ),
        
        // Action Buttons
        const SizedBox(height: 30),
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

  Widget _buildExpandableSection(String sectionId, String title, Widget content) {
    final isExpanded = _expandedSections.contains(sectionId);
    
    return Column(
      children: [
        // Section Header
        GestureDetector(
          onTap: () => _toggleSection(sectionId),
          child: Container(
            width: double.infinity,
            padding: const EdgeInsets.all(20),
            margin: const EdgeInsets.only(bottom: 15),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  const Color(0xFF667eea).withOpacity(0.1),
                  const Color(0xFF764ba2).withOpacity(0.1),
                ],
              ),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: const Color(0xFF667eea).withOpacity(0.2),
                width: 1,
              ),
            ),
            child: Row(
              children: [
                AnimatedRotation(
                  turns: isExpanded ? 0.25 : 0,
                  duration: const Duration(milliseconds: 300),
                  child: const Icon(
                    Icons.arrow_right,
                    color: Color(0xFF667eea),
                    size: 20,
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    title,
                    style: GoogleFonts.inter(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: Colors.black87,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        
        // Section Content
        if (isExpanded)
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(20),
            margin: const EdgeInsets.only(bottom: 20),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.8),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: const Color(0xFF667eea).withOpacity(0.1),
                width: 1,
              ),
            ),
            child: content,
          ),
      ],
    );
  }

  Widget _buildBiodataContent() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Personal Details
        _buildSectionHeader('Personal Details'),
        _buildPersonalDetailsTable(),
        
        const SizedBox(height: 20),
        
        // Education Details
        _buildSectionHeader('Education Details'),
        _buildEducationTable(),
        
        const SizedBox(height: 20),
        
        // Parent's Details
        _buildSectionHeader('Parent\'s Details'),
        _buildParentsTable(),
      ],
    );
  }

  Widget _buildSectionHeader(String title) {
    return Container(
      padding: const EdgeInsets.all(10),
      margin: const EdgeInsets.only(bottom: 15),
      decoration: BoxDecoration(
        color: const Color(0xFFddd),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        title,
        style: GoogleFonts.inter(
          fontSize: 12,
          fontWeight: FontWeight.w600,
          color: Colors.black87,
        ),
      ),
    );
  }

  Widget _buildPersonalDetailsTable() {
    return Container(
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
      child: Column(
        children: [
          _buildTableRow(['Admission No', '23KT1A0596', 'Roll No', '23KT1A0596'], isHeader: true),
          _buildTableRow(['Name', 'LANKE DURGA VENKATA KRISHNA VARMA', '', ''], spanSecond: true),
          _buildTableRow(['Course', 'B.Tech', 'Semester', 'VI Semester']),
          _buildTableRow(['Branch', 'CSE', 'DOB', '15/10/2005']),
          _buildTableRow(['Gender', 'Male', 'Religion', 'Hindu']),
          _buildTableRow(['Nationality', 'Indian', 'EAMCET Rank', '96']),
        ],
      ),
    );
  }

  Widget _buildTableRow(List<String> cells, {bool isHeader = false, bool spanSecond = false}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 12),
      decoration: BoxDecoration(
        color: isHeader ? const Color(0xFF667eea) : Colors.transparent,
        border: Border.all(
          color: const Color(0xFFeee),
          width: 0.5,
        ),
      ),
      child: Row(
        children: [
          // Admission No / Label
          Expanded(
            flex: spanSecond ? 1 : 2,
            child: Text(
              cells[0],
              style: GoogleFonts.inter(
                fontSize: 12,
                fontWeight: isHeader ? FontWeight.w600 : FontWeight.w600,
                color: isHeader ? Colors.white : Colors.black87,
              ),
            ),
          ),
          
          // Value 1
          Expanded(
            flex: spanSecond ? 3 : 2,
            child: Text(
              cells[1],
              style: GoogleFonts.inter(
                fontSize: 12,
                fontWeight: FontWeight.normal,
                color: isHeader ? Colors.white : Colors.black54,
              ),
            ),
          ),
          
          if (!spanSecond) ...[
            // Roll No / Label 2
            Expanded(
              flex: 2,
              child: Text(
                cells[2],
                style: GoogleFonts.inter(
                  fontSize: 12,
                  fontWeight: isHeader ? FontWeight.w600 : FontWeight.w600,
                  color: isHeader ? Colors.white : Colors.black87,
                ),
              ),
            ),
            
            // Value 2
            Expanded(
              flex: 2,
              child: Text(
                cells[3],
                style: GoogleFonts.inter(
                  fontSize: 12,
                  fontWeight: FontWeight.normal,
                  color: isHeader ? Colors.white : Colors.black54,
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildEducationTable() {
    return Container(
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
      child: Column(
        children: [
          // Header
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 12),
            decoration: BoxDecoration(
              color: const Color(0xFFf2f2f2),
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(8),
                topRight: Radius.circular(8),
              ),
            ),
            child: Row(
              children: [
                Expanded(child: _buildHeaderCell('Qualification')),
                Expanded(child: _buildHeaderCell('Board')),
                Expanded(child: _buildHeaderCell('H.T.No')),
                Expanded(child: _buildHeaderCell('Year of Pass')),
                Expanded(child: _buildHeaderCell('Institute')),
                Expanded(child: _buildHeaderCell('Max Marks')),
                Expanded(child: _buildHeaderCell('Obtained')),
              ],
            ),
          ),
          
          // SSC Row
          _buildEducationRow(['S.S.C', '', '2115120318', '', '', '', '']),
          
          // Inter Row
          _buildEducationRow(['Inter', '', '', '', '', '', '']),
        ],
      ),
    );
  }

  Widget _buildHeaderCell(String text) {
    return Text(
      text,
      style: GoogleFonts.inter(
        fontSize: 12,
        fontWeight: FontWeight.bold,
        color: Colors.black87,
      ),
      textAlign: TextAlign.center,
    );
  }

  Widget _buildEducationRow(List<String> cells) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 12),
      decoration: BoxDecoration(
        border: Border.all(
          color: const Color(0xFFeee),
          width: 0.5,
        ),
      ),
      child: Row(
        children: cells.map((cell) => Expanded(
          child: Text(
            cell,
            style: GoogleFonts.inter(
              fontSize: 12,
              color: Colors.black54,
            ),
            textAlign: TextAlign.center,
          ),
        )).toList(),
      ),
    );
  }

  Widget _buildParentsTable() {
    return Container(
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
      child: Column(
        children: [
          _buildTableRow(['Father Name', 'LANKE SURENDRA', 'Occupation', '']),
          _buildTableRow(['Mother Name', 'LANKE GOWRI', 'Occupation', '']),
        ],
      ),
    );
  }

  Widget _buildPerformancePresentContent() {
    return const Center(
      child: Text('Performance (Present) content will be displayed here'),
    );
  }

  Widget _buildPerformancePastContent() {
    return const Center(
      child: Text('Performance (Past) content will be displayed here'),
    );
  }

  Widget _buildBacklogsContent() {
    return const Center(
      child: Text('Backlogs content will be displayed here'),
    );
  }
}
