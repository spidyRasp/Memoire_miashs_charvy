class TypeEv {
  final int id;
  final String label;

  TypeEv({
    required this.id,
    required this.label,
  });

  factory TypeEv.fromJson(Map<String, dynamic> json) {
    return TypeEv(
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