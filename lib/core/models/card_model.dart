import 'dart:convert';

class CardModel {
  final String id;
  final String name;
  final String title;
  final String? company;
  final String? phone;
  final String? email;
  final String? website;
  final String? avatar;
  final CardColors colors;
  final List<SocialLink> socialLinks;
  final List<CustomField> customFields;
  final bool isActive;
  final int views;
  final int shares;
  final int clicks;
  final DateTime createdAt;
  final DateTime updatedAt;

  const CardModel({
    required this.id,
    required this.name,
    required this.title,
    this.company,
    this.phone,
    this.email,
    this.website,
    this.avatar,
    required this.colors,
    this.socialLinks = const [],
    this.customFields = const [],
    this.isActive = true,
    this.views = 0,
    this.shares = 0,
    this.clicks = 0,
    required this.createdAt,
    required this.updatedAt,
  });

  factory CardModel.fromJson(Map<String, dynamic> json) {
    return CardModel(
      id: json['id'],
      name: json['name'],
      title: json['title'],
      company: json['company'],
      phone: json['phone'],
      email: json['email'],
      website: json['website'],
      avatar: json['avatar'],
      colors: CardColors.fromJson(json['colors']),
      socialLinks: (json['socialLinks'] as List? ?? [])
          .map((link) => SocialLink.fromJson(link))
          .toList(),
      customFields: (json['customFields'] as List? ?? [])
          .map((field) => CustomField.fromJson(field))
          .toList(),
      isActive: json['isActive'] ?? true,
      views: json['views'] ?? 0,
      shares: json['shares'] ?? 0,
      clicks: json['clicks'] ?? 0,
      createdAt: DateTime.parse(json['createdAt']),
      updatedAt: DateTime.parse(json['updatedAt']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'title': title,
      'company': company,
      'phone': phone,
      'email': email,
      'website': website,
      'avatar': avatar,
      'colors': colors.toJson(),
      'socialLinks': socialLinks.map((link) => link.toJson()).toList(),
      'customFields': customFields.map((field) => field.toJson()).toList(),
      'isActive': isActive,
      'views': views,
      'shares': shares,
      'clicks': clicks,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
    };
  }

  CardModel copyWith({
    String? name,
    String? title,
    String? company,
    String? phone,
    String? email,
    String? website,
    String? avatar,
    CardColors? colors,
    List<SocialLink>? socialLinks,
    List<CustomField>? customFields,
    bool? isActive,
    int? views,
    int? shares,
    int? clicks,
  }) {
    return CardModel(
      id: id,
      name: name ?? this.name,
      title: title ?? this.title,
      company: company ?? this.company,
      phone: phone ?? this.phone,
      email: email ?? this.email,
      website: website ?? this.website,
      avatar: avatar ?? this.avatar,
      colors: colors ?? this.colors,
      socialLinks: socialLinks ?? this.socialLinks,
      customFields: customFields ?? this.customFields,
      isActive: isActive ?? this.isActive,
      views: views ?? this.views,
      shares: shares ?? this.shares,
      clicks: clicks ?? this.clicks,
      createdAt: createdAt,
      updatedAt: DateTime.now(),
    );
  }
}

class CardColors {
  final String primary;
  final String secondary;
  final String accent;
  final String background;
  final String text;

  const CardColors({
    this.primary = '#006BE3',
    this.secondary = '#7EDDB9',
    this.accent = '#FACC15',
    this.background = '#FFFFFF',
    this.text = '#2D2D2D',
  });

  factory CardColors.fromJson(Map<String, dynamic> json) {
    return CardColors(
      primary: json['primary'] ?? '#006BE3',
      secondary: json['secondary'] ?? '#7EDDB9',
      accent: json['accent'] ?? '#FACC15',
      background: json['background'] ?? '#FFFFFF',
      text: json['text'] ?? '#2D2D2D',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'primary': primary,
      'secondary': secondary,
      'accent': accent,
      'background': background,
      'text': text,
    };
  }
}

class SocialLink {
  final String id;
  final String platform;
  final String url;
  final String? icon;

  const SocialLink({
    required this.id,
    required this.platform,
    required this.url,
    this.icon,
  });

  factory SocialLink.fromJson(Map<String, dynamic> json) {
    return SocialLink(
      id: json['id'],
      platform: json['platform'],
      url: json['url'],
      icon: json['icon'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'platform': platform,
      'url': url,
      'icon': icon,
    };
  }
}

class CustomField {
  final String id;
  final String label;
  final String value;
  final String type;

  const CustomField({
    required this.id,
    required this.label,
    required this.value,
    this.type = 'text',
  });

  factory CustomField.fromJson(Map<String, dynamic> json) {
    return CustomField(
      id: json['id'],
      label: json['label'],
      value: json['value'],
      type: json['type'] ?? 'text',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'label': label,
      'value': value,
      'type': type,
    };
  }
}
