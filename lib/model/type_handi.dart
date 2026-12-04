class TypeHandi {
  final int id;
  final String label;

  TypeHandi({
    required this.id,
    required this.label,
  });

  factory TypeHandi.fromJson(Map<String, dynamic> json) {
    return TypeHandi(
      id: json['id'],
      label: json['label'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'label': label,
    };
  }
}