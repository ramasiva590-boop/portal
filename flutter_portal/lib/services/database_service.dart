import 'dart:async';
import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

class DatabaseService {
  static const String _studentsKey = 'students';
  static const String _teachersKey = 'teachers';
  static const String _attendanceKey = 'attendance';
  static const String _marksKey = 'marks';
  static const String _resultsKey = 'results';
  static const String _backlogsKey = 'backlogs';

  // Initialize database (using SharedPreferences for web compatibility)
  static Future<void> initialize() async {
    // Insert sample data if empty
    final prefs = await SharedPreferences.getInstance();
    if (!prefs.containsKey(_studentsKey)) {
      await _insertSampleData();
    }
  }

  static Future<void> _insertSampleData() async {
    final prefs = await SharedPreferences.getInstance();
    
    // Insert sample student
    await prefs.setString(_studentsKey, jsonEncode([
      {
        'admissionNo': '23KT1A0596',
        'rollNo': '23KT1A0596',
        'name': 'LANKE DURGA VENKATA KRISHNA VARMA',
        'course': 'B.Tech',
        'semester': 'VI',
        'branch': 'CSE',
        'dob': '15/10/2005',
        'gender': 'Male',
        'religion': 'Hindu',
        'nationality': 'Indian',
        'eamcetRank': '96',
        'fatherName': 'LANKE SURENDRA',
        'fatherOccupation': '',
        'motherName': 'LANKE GOWRI',
        'motherOccupation': '',
        'createdAt': DateTime.now().toIso8601String(),
        'updatedAt': DateTime.now().toIso8601String(),
      }
    ]));

    // Insert sample attendance data
    await prefs.setString(_attendanceKey, jsonEncode([
      {'studentId': '23KT1A0596', 'subject': 'CD', 'date': '2024-12-08', 'status': 'P', 'semester': 'VI'},
      {'studentId': '23KT1A0596', 'subject': 'CD', 'date': '2024-12-09', 'status': 'P', 'semester': 'VI'},
      {'studentId': '23KT1A0596', 'subject': 'CD', 'date': '2024-12-10', 'status': 'A', 'semester': 'VI'},
    ]));

    // Insert sample results
    await prefs.setString(_resultsKey, jsonEncode([
      {
        'studentId': '23KT1A0596',
        'semester': 'I',
        'subjects': ['CE', 'IP', 'CHEM', 'BCME', 'LAC', 'CHEMLAB', 'EW', 'CELAB', 'CPLAB', 'HWYS'],
        'grades': ['B', 'C', 'B', 'C', 'S', 'A', 'A', 'S', 'S', 'S'],
        'credits': ['2.0', '3.0', '3.0', '3.0', '3.0', '1.0', '1.5', '1.0', '1.5', '0.5'],
        'sgpa': '8.44',
        'totalCredits': '19.5/19.5',
        'createdAt': DateTime.now().toIso8601String(),
      }
    ]));
  }

  // Student operations
  static Future<Map<String, dynamic>?> getStudent(String admissionNo) async {
    final prefs = await SharedPreferences.getInstance();
    final studentsJson = prefs.getString(_studentsKey) ?? '[]';
    final students = jsonDecode(studentsJson) as List;
    
    try {
      return students.firstWhere((student) => student['admissionNo'] == admissionNo);
    } catch (e) {
      return null;
    }
  }

  static Future<List<Map<String, dynamic>>> getAttendance(String studentId) async {
    final prefs = await SharedPreferences.getInstance();
    final attendanceJson = prefs.getString(_attendanceKey) ?? '[]';
    final attendance = jsonDecode(attendanceJson) as List;
    
    return attendance
        .where((record) => record['studentId'] == studentId)
        .cast<Map<String, dynamic>>()
        .toList();
  }

  static Future<List<Map<String, dynamic>>> getResults(String studentId) async {
    final prefs = await SharedPreferences.getInstance();
    final resultsJson = prefs.getString(_resultsKey) ?? '[]';
    final results = jsonDecode(resultsJson) as List;
    
    return results
        .where((result) => result['studentId'] == studentId)
        .cast<Map<String, dynamic>>()
        .toList();
  }

  static Future<List<Map<String, dynamic>>> getBacklogs(String studentId) async {
    final prefs = await SharedPreferences.getInstance();
    final backlogsJson = prefs.getString(_backlogsKey) ?? '[]';
    final backlogs = jsonDecode(backlogsJson) as List;
    
    return backlogs
        .where((backlog) => backlog['studentId'] == studentId)
        .cast<Map<String, dynamic>>()
        .toList();
  }

  // Teacher operations
  static Future<Map<String, dynamic>?> getTeacher(String employeeId) async {
    final prefs = await SharedPreferences.getInstance();
    final teachersJson = prefs.getString(_teachersKey) ?? '[]';
    final teachers = jsonDecode(teachersJson) as List;
    
    try {
      return teachers.firstWhere((teacher) => teacher['employeeId'] == employeeId);
    } catch (e) {
      return null;
    }
  }

  // Sync operations
  static Future<void> syncData(Map<String, dynamic> data) async {
    // Sync logic here - update local data with server data
    // This would typically involve comparing timestamps and updating accordingly
    debugPrint('Syncing data: ${data.keys}');
  }

  // Clear all data
  static Future<void> clearAllData() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_studentsKey);
    await prefs.remove(_teachersKey);
    await prefs.remove(_attendanceKey);
    await prefs.remove(_marksKey);
    await prefs.remove(_resultsKey);
    await prefs.remove(_backlogsKey);
  }
}
