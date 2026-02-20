class ModelParsers {
  const ModelParsers._();

  static String asString(dynamic value, {String fallback = ''}) {
    if (value == null) {
      return fallback;
    }
    return value.toString();
  }

  static String? nullableString(dynamic value) {
    if (value == null) {
      return null;
    }
    final String text = value.toString();
    if (text.isEmpty) {
      return null;
    }
    return text;
  }

  static int asInt(dynamic value, {int fallback = 0}) {
    if (value is int) {
      return value;
    }
    if (value is num) {
      return value.toInt();
    }
    if (value is String) {
      return int.tryParse(value) ?? fallback;
    }
    return fallback;
  }

  static int? nullableInt(dynamic value) {
    if (value == null) {
      return null;
    }
    if (value is int) {
      return value;
    }
    if (value is num) {
      return value.toInt();
    }
    if (value is String) {
      return int.tryParse(value);
    }
    return null;
  }

  static double asDouble(dynamic value, {double fallback = 0}) {
    if (value is double) {
      return value;
    }
    if (value is num) {
      return value.toDouble();
    }
    if (value is String) {
      return double.tryParse(value) ?? fallback;
    }
    return fallback;
  }

  static double? nullableDouble(dynamic value) {
    if (value == null) {
      return null;
    }
    if (value is double) {
      return value;
    }
    if (value is num) {
      return value.toDouble();
    }
    if (value is String) {
      return double.tryParse(value);
    }
    return null;
  }

  static bool asBool(dynamic value, {bool fallback = false}) {
    if (value is bool) {
      return value;
    }
    if (value is num) {
      return value != 0;
    }
    if (value is String) {
      final String lowered = value.trim().toLowerCase();
      if (lowered == 'true' || lowered == '1') {
        return true;
      }
      if (lowered == 'false' || lowered == '0') {
        return false;
      }
    }
    return fallback;
  }

  static DateTime requiredDateTime(dynamic value, {DateTime? fallback}) {
    return nullableDateTime(value) ??
        fallback ??
        DateTime.fromMillisecondsSinceEpoch(0, isUtc: true);
  }

  static DateTime? nullableDateTime(dynamic value) {
    if (value == null) {
      return null;
    }
    if (value is DateTime) {
      return value;
    }
    if (value is String && value.isNotEmpty) {
      return DateTime.tryParse(value);
    }
    return null;
  }

  static String toIsoString(DateTime value) {
    return value.toIso8601String();
  }

  static String? nullableIsoString(DateTime? value) {
    if (value == null) {
      return null;
    }
    return value.toIso8601String();
  }

  static Map<String, dynamic> toRequestBody(
    Map<String, dynamic> source, {
    bool includeId = false,
    bool removeNullValues = true,
    List<String> extraExcludedKeys = const <String>[],
  }) {
    final Map<String, dynamic> body = Map<String, dynamic>.from(source);

    if (!includeId) {
      body.remove('id');
    }

    for (final String key in extraExcludedKeys) {
      body.remove(key);
    }

    if (removeNullValues) {
      body.removeWhere((String key, dynamic value) => value == null);
    }

    return body;
  }
}
