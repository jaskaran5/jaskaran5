class LanguageModel {
  final String flag;
  final String code;
  final String label;
  final bool isSelected;

  LanguageModel({
    required this.flag,
    required this.label,
    required this.code,
    this.isSelected = false,
  });
}
