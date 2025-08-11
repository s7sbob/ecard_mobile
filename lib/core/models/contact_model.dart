class ContactModel {
  final String id;
  final String name;
  final String? email;
  final String? phone;
  final String? company;
  final String? position;
  final String? avatar;
  final String source; // 'card', 'qr', 'nfc', 'manual', 'import', 'scan'
  final List<String> tags;
  final String? notes;
  final Map<String, String>? customFields;
  final DateTime createdAt;
  final DateTime updatedAt;
  final int interactionCount;
  final DateTime? lastInteraction;

  const ContactModel({
    required this.id,
    required this.name,
    this.email,
    this.phone,
    this.company,
    this.position,
    this.avatar,
    required this.source,
    this.tags = const [],
    this.notes,
    this.customFields,
    required this.createdAt,
    required this.updatedAt,
    this.interactionCount = 0,
    this.lastInteraction,
  });

  factory ContactModel.fromJson(Map<String, dynamic> json) {
    return ContactModel(
      id: json['id'],
      name: json['name'],
      email: json['email'],
      phone: json['phone'],
      company: json['company'],
      position: json['position'],
      avatar: json['avatar'],
      source: json['source'],
      tags: List<String>.from(json['tags'] ?? []),
      notes: json['notes'],
      customFields: json['customFields'] != null 
          ? Map<String, String>.from(json['customFields'])
          : null,
      createdAt: DateTime.parse(json['createdAt']),
      updatedAt: DateTime.parse(json['updatedAt']),
      interactionCount: json['interactionCount'] ?? 0,
      lastInteraction: json['lastInteraction'] != null 
          ? DateTime.parse(json['lastInteraction'])
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'email': email,
      'phone': phone,
      'company': company,
      'position': position,
      'avatar': avatar,
      'source': source,
      'tags': tags,
      'notes': notes,
      'customFields': customFields,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
      'interactionCount': interactionCount,
      'lastInteraction': lastInteraction?.toIso8601String(),
    };
  }

  ContactModel copyWith({
    String? name,
    String? email,
    String? phone,
    String? company,
    String? position,
    String? avatar,
    String? source,
    List<String>? tags,
    String? notes,
    Map<String, String>? customFields,
    int? interactionCount,
    DateTime? lastInteraction,
  }) {
    return ContactModel(
      id: id,
      name: name ?? this.name,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      company: company ?? this.company,
      position: position ?? this.position,
      avatar: avatar ?? this.avatar,
      source: source ?? this.source,
      tags: tags ?? this.tags,
      notes: notes ?? this.notes,
      customFields: customFields ?? this.customFields,
      createdAt: createdAt,
      updatedAt: DateTime.now(),
      interactionCount: interactionCount ?? this.interactionCount,
      lastInteraction: lastInteraction ?? this.lastInteraction,
    );
  }

  // Utility methods
  String get displayName => name.isNotEmpty ? name : 'جهة اتصال';
  
  String get primaryContact {
    if (email != null && email!.isNotEmpty) return email!;
    if (phone != null && phone!.isNotEmpty) return phone!;
    return 'لا توجد معلومات اتصال';
  }

  bool get hasContactInfo => 
      (email != null && email!.isNotEmpty) || 
      (phone != null && phone!.isNotEmpty);

  // ✨ Missing method - sourceDisplayName
  String get sourceDisplayName {
    switch (source) {
      case 'card': return 'من البطاقة';
      case 'qr': return 'من QR';
      case 'nfc': return 'من NFC';
      case 'manual': return 'يدوي';
      case 'import': return 'مستورد';
      case 'scan': return 'مسح ضوئي';
      default: return source;
    }
  }

  // ✨ Missing method - matchesSearch
  bool matchesSearch(String searchTerm) {
    final term = searchTerm.toLowerCase();
    return name.toLowerCase().contains(term) ||
           (email?.toLowerCase().contains(term) ?? false) ||
           (phone?.contains(searchTerm) ?? false) ||
           (company?.toLowerCase().contains(term) ?? false) ||
           (position?.toLowerCase().contains(term) ?? false) ||
           tags.any((tag) => tag.toLowerCase().contains(term));
  }
}
