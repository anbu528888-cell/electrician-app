class ServiceModel {
  final String id;
  final String nameEn;
  final String nameTa;
  final String icon; // icon key
  final bool isCustom; // admin add பண்ணதா?

  ServiceModel({
    required this.id,
    required this.nameEn,
    required this.nameTa,
    required this.icon,
    this.isCustom = false,
  });

  Map<String, dynamic> toMap() => {
        'id': id,
        'nameEn': nameEn,
        'nameTa': nameTa,
        'icon': icon,
        'isCustom': isCustom,
      };

  factory ServiceModel.fromMap(Map<String, dynamic> m) => ServiceModel(
        id: m['id'],
        nameEn: m['nameEn'],
        nameTa: m['nameTa'],
        icon: m['icon'],
        isCustom: m['isCustom'] ?? false,
      );
}
