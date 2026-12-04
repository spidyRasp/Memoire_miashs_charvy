class TypeLieu {
  final int id;
  final String label;

  TypeLieu({
    required this.id,
    required this.label,
  });

  factory TypeLieu.fromJson(Map<String, dynamic> json) {
    return TypeLieu(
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