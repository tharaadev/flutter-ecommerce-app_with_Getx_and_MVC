class StatusClasses {
  final String type;
  final String? message;

  const StatusClasses._({required this.type, this.message});
  static const isLoading = StatusClasses._(type: "isLoading");
  static const noInternet = StatusClasses._(type: "noInternet");
  static const noData = StatusClasses._(type: "noData");
  static const serverError = StatusClasses._(type: "serverError");
  static const success = StatusClasses._(type: "success");
  static const intial = StatusClasses._(type: "intial");
  static const anotherError = StatusClasses._(type: "anotherError");
  static StatusClasses getAnotherError({String? message}) {
    return StatusClasses._(type: "serverError", message: message);
  }
}
