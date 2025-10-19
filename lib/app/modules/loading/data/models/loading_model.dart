class Loading {
  final String? database;
  final String? status;
  final DateTime? timestamp;

  Loading({
    this.database,
    this.status,
    this.timestamp,
  });

  // Factory constructor for safely creating an object from JSON
  factory Loading.fromJson(Map<String, dynamic>? json) {
    if (json == null) {
      return Loading();
    }

    return Loading(
      database: json['database'] as String?,
      status: json['status'] as String?,
      timestamp: json['timestamp'] != null
          ? DateTime.tryParse(json['timestamp'] as String)
          : null,
    );
  }

  // Convert object back to JSON safely
  Map<String, dynamic> toJson() {
    return {
      if (database != null) 'database': database,
      if (status != null) 'status': status,
      if (timestamp != null) 'timestamp': timestamp!.toIso8601String(),
    };
  }

  @override
  String toString() {
    return 'DatabaseStatus(database: $database, status: $status, timestamp: $timestamp)';
  }
}
