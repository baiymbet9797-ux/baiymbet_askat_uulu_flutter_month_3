class NotEnoughSymbolsException implements Exception {
  final String message;

  NotEnoughSymbolsException([
    this.message = 'Название задачи должно содержать не менее 3 символов',
  ]);

  @override
  String toString() => message;
}
