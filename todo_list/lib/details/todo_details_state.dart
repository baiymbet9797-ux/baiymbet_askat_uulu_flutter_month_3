class TodoDetailsState {
  final String selectedDate;
  final String? errorMessage;
  final bool isSuccess;

  TodoDetailsState({
    required this.selectedDate,
    this.errorMessage,
    this.isSuccess = false,
  });

  TodoDetailsState copyWith({
    String? selectedDate,
    String? errorMessage,
    bool? isSuccess,
  }) {
    return TodoDetailsState(
      selectedDate: selectedDate ?? this.selectedDate,
      errorMessage: errorMessage,
      isSuccess: isSuccess ?? this.isSuccess,
    );
  }
}
