// lib/models/report_model.dart
import 'package:cloud_firestore/cloud_firestore.dart';

class ReportModel {
  final String reportId;
  final String userId;
  final String emergencyType;
  final double latitude;
  final double longitude;
  final DateTime timestamp;
  final String? imageUrl;
  final String? notes;
  final String status;
  final String? address;

  ReportModel({
    required this.reportId,
    required this.userId,
    required this.emergencyType,
    required this.latitude,
    required this.longitude,
    required this.timestamp,
    this.imageUrl,
    this.notes,
    this.status = 'Pending',
    this.address,
  });

  factory ReportModel.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return ReportModel(
      reportId: data['Report_ID'] ?? doc.id,
      userId: data['User_ID'] ?? '',
      emergencyType: data['Emergency_Type'] ?? '',
      latitude: (data['Latitude'] ?? 0.0).toDouble(),
      longitude: (data['Longitude'] ?? 0.0).toDouble(),
      timestamp: (data['Timestamp'] as Timestamp).toDate(),
      imageUrl: data['Image_URL'],
      notes: data['Notes'],
      status: data['Status'] ?? 'Pending',
      address: data['Address'],
    );
  }

  Map<String, dynamic> toFirestore() {
    return {
      'Report_ID': reportId,
      'User_ID': userId,
      'Emergency_Type': emergencyType,
      'Latitude': latitude,
      'Longitude': longitude,
      'Timestamp': Timestamp.fromDate(timestamp),
      'Image_URL': imageUrl,
      'Notes': notes,
      'Status': status,
      'Address': address,
    };
  }

  ReportModel copyWith({
    String? reportId,
    String? userId,
    String? emergencyType,
    double? latitude,
    double? longitude,
    DateTime? timestamp,
    String? imageUrl,
    String? notes,
    String? status,
    String? address,
  }) {
    return ReportModel(
      reportId: reportId ?? this.reportId,
      userId: userId ?? this.userId,
      emergencyType: emergencyType ?? this.emergencyType,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      timestamp: timestamp ?? this.timestamp,
      imageUrl: imageUrl ?? this.imageUrl,
      notes: notes ?? this.notes,
      status: status ?? this.status,
      address: address ?? this.address,
    );
  }
}
