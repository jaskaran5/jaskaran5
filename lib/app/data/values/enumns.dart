enum ErrorType {
  /// It occurs when url is opened timeout.
  connectTimeout,

  /// It occurs when url is noConnection.
  noConnection,

  /// When the server response, but with a incorrect status, such as 404, 503...
  response,

  /// When the request is cancelled, dio will throw a error with this type.
  cancel,

  /// When the request is unAuthorize.
  unAuthorize,

  /// Default error type, Some other Error. In this case, you can
  /// use the ApiError.error if it is not null.
  unknownError,
  badRequest,
}
