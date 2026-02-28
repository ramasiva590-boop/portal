import 'dart:io';
import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:path_provider/path_provider.dart';

class PDFService {
  static Future<void> generateStudentProfilePDF(Map<String, dynamic> studentData) async {
    final pdf = pw.Document();
    
    // Add a page
    pdf.addPage(
      pw.Page(
        pageFormat: PdfPageFormat.a4,
        margin: const pw.EdgeInsets.all(20),
        build: (pw.Context context) {
          return pw.Column(
            crossAxisAlignment: pw.CrossAxisAlignment.start,
            children: [
              // Header
              pw.Container(
                width: double.infinity,
                padding: const pw.EdgeInsets.all(10),
                decoration: pw.BoxDecoration(
                  gradient: pw.LinearGradient(
                    colors: [
                      PdfColor.fromHex('#667eea'),
                      PdfColor.fromHex('#764ba2'),
                    ],
                  ),
                ),
                child: pw.Center(
                  child: pw.Text(
                    'STUDENT PROFILE',
                    style: pw.TextStyle(
                      fontSize: 24,
                      fontWeight: pw.FontWeight.bold,
                      color: PdfColors.white,
                    ),
                  ),
                ),
              ),
              pw.SizedBox(height: 20),
              
              // Personal Details
              _buildSection('Personal Details'),
              _buildPersonalDetailsTable(studentData),
              pw.SizedBox(height: 20),
              
              // Education Details
              _buildSection('Education Details'),
              _buildEducationTable(studentData),
              pw.SizedBox(height: 20),
              
              // Parent Details
              _buildSection('Parent Details'),
              _buildParentsTable(studentData),
            ],
          );
        },
      ),
    );

    // Save and print
    await _saveAndPrintPDF(pdf, 'student_profile.pdf');
  }

  static Future<void> generateAttendancePDF(List<Map<String, dynamic>> attendanceData) async {
    final pdf = pw.Document();
    
    pdf.addPage(
      pw.Page(
        pageFormat: PdfPageFormat.a4,
        margin: const pw.EdgeInsets.all(20),
        build: (pw.Context context) {
          return pw.Column(
            crossAxisAlignment: pw.CrossAxisAlignment.start,
            children: [
              // Header
              pw.Container(
                width: double.infinity,
                padding: const pw.EdgeInsets.all(10),
                decoration: pw.BoxDecoration(
                  gradient: pw.LinearGradient(
                    colors: [
                      PdfColor.fromHex('#667eea'),
                      PdfColor.fromHex('#764ba2'),
                    ],
                  ),
                ),
                child: pw.Center(
                  child: pw.Text(
                    'ATTENDANCE REPORT',
                    style: pw.TextStyle(
                      fontSize: 24,
                      fontWeight: pw.FontWeight.bold,
                      color: PdfColors.white,
                    ),
                  ),
                ),
              ),
              pw.SizedBox(height: 20),
              
              // Attendance Table
              _buildAttendanceTable(attendanceData),
            ],
          );
        },
      ),
    );

    await _saveAndPrintPDF(pdf, 'attendance_report.pdf');
  }

  static Future<void> generateResultsPDF(List<Map<String, dynamic>> resultsData) async {
    final pdf = pw.Document();
    
    pdf.addPage(
      pw.Page(
        pageFormat: PdfPageFormat.a4,
        margin: const pw.EdgeInsets.all(20),
        build: (pw.Context context) {
          return pw.Column(
            crossAxisAlignment: pw.CrossAxisAlignment.start,
            children: [
              // Header
              pw.Container(
                width: double.infinity,
                padding: const pw.EdgeInsets.all(10),
                decoration: pw.BoxDecoration(
                  gradient: pw.LinearGradient(
                    colors: [
                      PdfColor.fromHex('#667eea'),
                      PdfColor.fromHex('#764ba2'),
                    ],
                  ),
                ),
                child: pw.Center(
                  child: pw.Text(
                    'ACADEMIC RESULTS',
                    style: pw.TextStyle(
                      fontSize: 24,
                      fontWeight: pw.FontWeight.bold,
                      color: PdfColors.white,
                    ),
                  ),
                ),
              ),
              pw.SizedBox(height: 20),
              
              // Results Tables
              ...resultsData.map((result) => _buildResultsTable(result)).toList(),
            ],
          );
        },
      ),
    );

    await _saveAndPrintPDF(pdf, 'academic_results.pdf');
  }

  static pw.Widget _buildSection(String title) {
    return pw.Container(
      width: double.infinity,
      padding: const pw.EdgeInsets.all(10),
      decoration: pw.BoxDecoration(
        color: PdfColor.fromHex('#ddd'),
      ),
      child: pw.Text(
        title,
        style: pw.TextStyle(
          fontSize: 12,
          fontWeight: pw.FontWeight.bold,
        ),
      ),
    );
  }

  static pw.Widget _buildPersonalDetailsTable(Map<String, dynamic> data) {
    return pw.Container(
      decoration: pw.BoxDecoration(
        border: pw.Border.all(color: PdfColors.grey300),
      ),
      child: pw.Table(
        border: pw.TableBorder.all(color: PdfColors.grey300),
        columnWidths: {
          0: const pw.FlexColumnWidth(2),
          1: const pw.FlexColumnWidth(3),
          2: const pw.FlexColumnWidth(2),
          3: const pw.FlexColumnWidth(3),
        },
        children: [
          pw.TableRow(
            children: [
              _buildTableCell('Admission No', isHeader: true),
              _buildTableCell(data['admissionNo'] ?? ''),
              _buildTableCell('Roll No', isHeader: true),
              _buildTableCell(data['rollNo'] ?? ''),
            ],
          ),
          pw.TableRow(
            children: [
              _buildTableCell('Name', isHeader: true),
              _buildTableCell(data['name'] ?? '', span: 3),
              _buildTableCell(''),
              _buildTableCell(''),
            ],
          ),
          pw.TableRow(
            children: [
              _buildTableCell('Course', isHeader: true),
              _buildTableCell(data['course'] ?? ''),
              _buildTableCell('Semester', isHeader: true),
              _buildTableCell(data['semester'] ?? ''),
            ],
          ),
          pw.TableRow(
            children: [
              _buildTableCell('Branch', isHeader: true),
              _buildTableCell(data['branch'] ?? ''),
              _buildTableCell('DOB', isHeader: true),
              _buildTableCell(data['dob'] ?? ''),
            ],
          ),
          pw.TableRow(
            children: [
              _buildTableCell('Gender', isHeader: true),
              _buildTableCell(data['gender'] ?? ''),
              _buildTableCell('Religion', isHeader: true),
              _buildTableCell(data['religion'] ?? ''),
            ],
          ),
          pw.TableRow(
            children: [
              _buildTableCell('Nationality', isHeader: true),
              _buildTableCell(data['nationality'] ?? ''),
              _buildTableCell('EAMCET Rank', isHeader: true),
              _buildTableCell(data['eamcetRank'] ?? ''),
            ],
          ),
        ],
      ),
    );
  }

  static pw.Widget _buildEducationTable(Map<String, dynamic> data) {
    return pw.Container(
      decoration: pw.BoxDecoration(
        border: pw.Border.all(color: PdfColors.grey300),
      ),
      child: pw.Table(
        border: pw.TableBorder.all(color: PdfColors.grey300),
        columnWidths: {
          0: const pw.FlexColumnWidth(2),
          1: const pw.FlexColumnWidth(1),
          2: const pw.FlexColumnWidth(2),
          3: const pw.FlexColumnWidth(2),
          4: const pw.FlexColumnWidth(2),
          5: const pw.FlexColumnWidth(1),
          6: const pw.FlexColumnWidth(1),
        },
        children: [
          pw.TableRow(
            children: [
              _buildTableCell('Qualification', isHeader: true),
              _buildTableCell('Board', isHeader: true),
              _buildTableCell('H.T.No', isHeader: true),
              _buildTableCell('Year of Pass', isHeader: true),
              _buildTableCell('Institute', isHeader: true),
              _buildTableCell('Max Marks', isHeader: true),
              _buildTableCell('Obtained', isHeader: true),
            ],
          ),
          pw.TableRow(
            children: [
              _buildTableCell('S.S.C'),
              _buildTableCell(''),
              _buildTableCell('2115120318'),
              _buildTableCell(''),
              _buildTableCell(''),
              _buildTableCell(''),
              _buildTableCell(''),
            ],
          ),
          pw.TableRow(
            children: [
              _buildTableCell('Inter'),
              _buildTableCell(''),
              _buildTableCell(''),
              _buildTableCell(''),
              _buildTableCell(''),
              _buildTableCell(''),
              _buildTableCell(''),
            ],
          ),
        ],
      ),
    );
  }

  static pw.Widget _buildParentsTable(Map<String, dynamic> data) {
    return pw.Container(
      decoration: pw.BoxDecoration(
        border: pw.Border.all(color: PdfColors.grey300),
      ),
      child: pw.Table(
        border: pw.TableBorder.all(color: PdfColors.grey300),
        columnWidths: {
          0: const pw.FlexColumnWidth(2),
          1: const pw.FlexColumnWidth(3),
          2: const pw.FlexColumnWidth(2),
          3: const pw.FlexColumnWidth(3),
        },
        children: [
          pw.TableRow(
            children: [
              _buildTableCell('Father Name', isHeader: true),
              _buildTableCell(data['fatherName'] ?? ''),
              _buildTableCell('Occupation', isHeader: true),
              _buildTableCell(data['fatherOccupation'] ?? ''),
            ],
          ),
          pw.TableRow(
            children: [
              _buildTableCell('Mother Name', isHeader: true),
              _buildTableCell(data['motherName'] ?? ''),
              _buildTableCell('Occupation', isHeader: true),
              _buildTableCell(data['motherOccupation'] ?? ''),
            ],
          ),
        ],
      ),
    );
  }

  static pw.Widget _buildAttendanceTable(List<Map<String, dynamic>> data) {
    return pw.Container(
      decoration: pw.BoxDecoration(
        border: pw.Border.all(color: PdfColors.grey300),
      ),
      child: pw.Table(
        border: pw.TableBorder.all(color: PdfColors.grey300),
        columnWidths: {
          0: const pw.FlexColumnWidth(1),
          1: const pw.FlexColumnWidth(2),
          2: const pw.FlexColumnWidth(1),
          3: const pw.FlexColumnWidth(1),
          4: const pw.FlexColumnWidth(1),
          5: const pw.FlexColumnWidth(1),
        },
        children: [
          pw.TableRow(
            decoration: pw.BoxDecoration(color: PdfColor.fromHex('#667eea')),
            children: [
              _buildTableCell('Sl.No', isHeader: true),
              _buildTableCell('Subject', isHeader: true),
              _buildTableCell('Held', isHeader: true),
              _buildTableCell('Attend', isHeader: true),
              _buildTableCell('%', isHeader: true),
              _buildTableCell('Status', isHeader: true),
            ],
          ),
          ...data.map((attendance) => pw.TableRow(
            children: [
              _buildTableCell(attendance['slNo'].toString()),
              _buildTableCell(attendance['subject']),
              _buildTableCell(attendance['held'].toString()),
              _buildTableCell(attendance['attend'].toString()),
              _buildTableCell(attendance['percentage']),
              _buildTableCell(
                double.parse(attendance['percentage']) >= 75 ? 'Good' : 'Need Improvement',
                textColor: double.parse(attendance['percentage']) >= 75 
                    ? PdfColors.green 
                    : PdfColors.red,
              ),
            ],
          )).toList(),
        ],
      ),
    );
  }

  static pw.Widget _buildResultsTable(Map<String, dynamic> result) {
    return pw.Column(
      children: [
        pw.Container(
          width: double.infinity,
          padding: const pw.EdgeInsets.all(10),
          margin: const pw.EdgeInsets.only(bottom: 10),
          decoration: pw.BoxDecoration(
            gradient: pw.LinearGradient(
              colors: [
                PdfColor.fromHex('#667eea'),
                PdfColor.fromHex('#764ba2'),
              ],
            ),
          ),
          child: pw.Text(
            result['semester'],
            style: pw.TextStyle(
              fontSize: 16,
              fontWeight: pw.FontWeight.bold,
              color: PdfColors.white,
            ),
          ),
        ),
        pw.Container(
          decoration: pw.BoxDecoration(
            border: pw.Border.all(color: PdfColors.grey300),
          ),
          child: pw.Table(
            border: pw.TableBorder.all(color: PdfColors.grey300),
            children: [
              pw.TableRow(
                decoration: pw.BoxDecoration(color: PdfColor.fromHex('#667eea')),
                children: [
                  _buildTableCell('Subject', isHeader: true),
                  _buildTableCell('Grade', isHeader: true),
                  _buildTableCell('Credits', isHeader: true),
                ],
              ),
              ...result['subjects'].map<String, pw.TableRow>((subject) {
                final index = result['subjects'].indexOf(subject);
                return pw.TableRow(
                  children: [
                    _buildTableCell(subject),
                    _buildTableCell(result['grades'][index]),
                    _buildTableCell(result['credits'][index]),
                  ],
                );
              }).toList(),
              pw.TableRow(
                decoration: pw.BoxDecoration(color: PdfColor.fromHex('#667eea').withOpacity(0.1)),
                children: [
                  _buildTableCell('SGPA', isHeader: true),
                  _buildTableCell(result['sgpa'], span: 2),
                  _buildTableCell(''),
                  _buildTableCell(''),
                ],
              ),
            ],
          ),
        ),
        pw.SizedBox(height: 20),
      ],
    );
  }

  static pw.Widget _buildTableCell(String text, {bool isHeader = false, int span = 1, PdfColor? textColor}) {
    return pw.Container(
      padding: const pw.EdgeInsets.all(8),
      child: pw.Text(
        text,
        style: pw.TextStyle(
          fontSize: 10,
          fontWeight: isHeader ? pw.FontWeight.bold : pw.FontWeight.normal,
          color: textColor ?? (isHeader ? PdfColors.white : PdfColors.black),
        ),
      ),
    );
  }

  static Future<void> _saveAndPrintPDF(pw.Document pdf, String fileName) async {
    try {
      // Get temporary directory
      final directory = await getTemporaryDirectory();
      final file = File('${directory.path}/$fileName');
      
      // Save PDF
      await file.writeAsBytes(await pdf.save());
      
      // Show print dialog
      await Printing.layoutPdf(
        onLayout: (PdfPageFormat format) => pdf.save(),
        name: fileName,
      );
      
      // Or share the file
      // await Share.shareXFiles([XFile(file.path)], text: 'Share $fileName');
      
    } catch (e) {
      debugPrint('Error generating PDF: $e');
    }
  }

  static Future<void> generateAcademicRegisterPDF(List<Map<String, dynamic>> attendanceData) async {
    final pdf = pw.Document();
    
    pdf.addPage(
      pw.Page(
        pageFormat: PdfPageFormat.a4.landscape,
        margin: const pw.EdgeInsets.all(20),
        build: (pw.Context context) {
          return pw.Column(
            crossAxisAlignment: pw.CrossAxisAlignment.start,
            children: [
              // Header
              pw.Container(
                width: double.infinity,
                padding: const pw.EdgeInsets.all(10),
                decoration: pw.BoxDecoration(
                  gradient: pw.LinearGradient(
                    colors: [
                      PdfColor.fromHex('#667eea'),
                      PdfColor.fromHex('#764ba2'),
                    ],
                  ),
                ),
                child: pw.Center(
                  child: pw.Text(
                    'ACADEMIC REGISTER - DECEMBER 2024',
                    style: pw.TextStyle(
                      fontSize: 20,
                      fontWeight: pw.FontWeight.bold,
                      color: PdfColors.white,
                    ),
                  ),
                ),
              ),
              pw.SizedBox(height: 20),
              
              // Academic Register Table
              _buildAcademicRegisterTable(attendanceData),
            ],
          );
        },
      ),
    );

    await _saveAndPrintPDF(pdf, 'academic_register.pdf');
  }

  static pw.Widget _buildAcademicRegisterTable(List<Map<String, dynamic>> data) {
    return pw.Container(
      decoration: pw.BoxDecoration(
        border: pw.Border.all(color: PdfColors.grey300),
      ),
      child: pw.Table(
        border: pw.TableBorder.all(color: PdfColors.grey300),
        children: [
          // Header row with dates
          pw.TableRow(
            decoration: pw.BoxDecoration(color: PdfColor.fromHex('#667eea')),
            children: [
              _buildTableCell('Sl.No', isHeader: true),
              _buildTableCell('Subject', isHeader: true),
              ...['08/12', '09/12', '10/12', '11/12', '12/12', '13/12', '14/12', '15/12', '16/12', '17/12', '18/12', '19/12', '20/12', '21/12', '22/12']
                  .map((date) => _buildTableCell(date, isHeader: true))
                  .toList(),
            ],
          ),
          // Data rows
          ...data.map((record) => pw.TableRow(
            children: [
              _buildTableCell(record['slNo'].toString()),
              _buildTableCell(record['subject']),
              ...record['attendance'].map<String, pw.Widget>((status) => 
                _buildTableCell(
                  status,
                  textColor: status == 'P' ? PdfColors.green : PdfColors.red,
                )
              ).toList(),
            ],
          )).toList(),
        ],
      ),
    );
  }
}
