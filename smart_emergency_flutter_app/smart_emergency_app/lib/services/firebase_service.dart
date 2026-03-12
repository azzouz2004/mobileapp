// lib/services/firebase_service.dart
import 'dart:io';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:uuid/uuid.dart';
import '../models/report_model.dart';
import '../config/app_config.dart';

class FirebaseService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseStorage _storage = FirebaseStorage.instance;
  final _uuid = const Uuid();

  // Submit a new emergency report
  Future<String> submitReport({
    required String userId,
    required String emergencyType,
    required double latitude,
    required double longitude,
    String? notes,
    File? imageFile,
    String? address,
  }) async {
    try {
      final reportId = _uuid.v4();
      String? imageUrl;

      // Upload image if provided
      if (imageFile != null) {
        imageUrl = await _uploadImage(imageFile, reportId);
      }

      final report = ReportModel(
        reportId: reportId,
        userId: userId,
        emergencyType: emergencyType,
        latitude: latitude,
        longitude: longitude,
        timestamp: DateTime.now(),
        imageUrl: imageUrl,
        notes: notes,
        status: 'Pending',
        address: address,
      );

      await _firestore
          .collection(AppConfig.reportsCollection)
          .doc(reportId)
          .set(report.toFirestore());

      return reportId;
    } catch (e) {
      throw Exception('Failed to submit report: $e');
    }
  }

  // Upload image to Firebase Storage
  Future<String> _uploadImage(File imageFile, String reportId) async {
    final ref = _storage.ref().child('report_images/$reportId.jpg');
    final uploadTask = await ref.putFile(imageFile);
    return await uploadTask.ref.getDownloadURL();
  }

  // Get all reports for a user
  Stream<List<ReportModel>> getUserReports(String userId) {
    return _firestore
        .collection(AppConfig.reportsCollection)
        .where('User_ID', isEqualTo: userId)
        .orderBy('Timestamp', descending: true)
        .snapshots()
        .map((snapshot) =>
            snapshot.docs.map((doc) => ReportModel.fromFirestore(doc)).toList());
  }

  // Get a single report
  Future<ReportModel?> getReport(String reportId) async {
    final doc = await _firestore
        .collection(AppConfig.reportsCollection)
        .doc(reportId)
        .get();
    if (doc.exists) {
      return ReportModel.fromFirestore(doc);
    }
    return null;
  }

  // Update report status
  Future<void> updateReportStatus(String reportId, String status) async {
    await _firestore
        .collection(AppConfig.reportsCollection)
        .doc(reportId)
        .update({'Status': status});
  }

  // Get all reports (admin)
  Stream<List<ReportModel>> getAllReports() {
    return _firestore
        .collection(AppConfig.reportsCollection)
        .orderBy('Timestamp', descending: true)
        .snapshots()
        .map((snapshot) =>
            snapshot.docs.map((doc) => ReportModel.fromFirestore(doc)).toList());
  }
}
