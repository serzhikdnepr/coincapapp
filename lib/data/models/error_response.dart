class ErrorResponse {
  final String message;
  final Map<String, List<String>> errors;

  ErrorResponse({required this.message, required this.errors});

  factory ErrorResponse.fromJson(Map<String, dynamic> json) {
    return ErrorResponse(
      message: json['message'],
      errors: Map<String, List<String>>.from(json['errors']),
    );
  }
}

class ErrorModel {
  ErrorModel(
      {String? error, String? message, Map<String, List<String>>? errors}) {
    _error = error;
    _message = message;
    _errors = errors;
  }

  ErrorModel.fromJson(dynamic json) {
    _message = json['message'];
    _error = json['error'];
    Map<String, List<String>> errorsMap = {};
    if (json['errors'] != null) {
      json['errors'].forEach((key, value) {
        errorsMap[key] = List<String>.from(value);
      });
      _errors = errorsMap;
    } else {
      _errors = null;
    }
  }

  String? _message;
  String? _error;
  Map<String, List<String>>? _errors;

  String? get message => _message;

  String? get error => _error;

  Map<String, List<String>>? get errors => _errors;

  String? getErrorsString() {
    return _errors?.values.expand((errorList) => errorList).join(', ');
  }
  String getErrorsText() {
    if (error != null) {
      return error??"error";
    } else {
      return getErrorsString()??"error";
    }
  }
}
