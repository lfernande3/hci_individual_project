import 'package:flutter/material.dart';
import '../../domain/entities/navbar_config.dart';

/// Navbar configuration data model for serialization/deserialization
class NavbarConfigModel extends NavbarConfig {
  const NavbarConfigModel({
    required super.items,
    super.maxItems = 5,
  });

  /// Create from domain entity
  factory NavbarConfigModel.fromEntity(NavbarConfig config) {
    return NavbarConfigModel(
      items: config.items,
      maxItems: config.maxItems,
    );
  }

  /// Create from JSON
  factory NavbarConfigModel.fromJson(Map<String, dynamic> json) {
    final itemsJson = json['items'] as List<dynamic>? ?? [];
    final items = itemsJson
        .map((itemJson) => NavbarItemModel.fromJson(itemJson as Map<String, dynamic>))
        .toList();

    return NavbarConfigModel(
      items: items,
      maxItems: json['maxItems'] ?? 5,
    );
  }

  /// Convert to JSON
  Map<String, dynamic> toJson() {
    return {
      'items': items.map((item) => NavbarItemModel.fromEntity(item).toJson()).toList(),
      'maxItems': maxItems,
    };
  }

  /// Convert to domain entity
  NavbarConfig toEntity() {
    return NavbarConfig(
      items: items,
      maxItems: maxItems,
    );
  }

  /// Create default configuration
  factory NavbarConfigModel.defaultConfig() {
    return const NavbarConfigModel(
      items: [
        NavbarItemModel(
          id: 'timetable',
          label: 'Timetable',
          iconCodePoint: 0xe192, // Icons.calendar_today
          route: '/timetable',
        ),
        NavbarItemModel(
          id: 'chatbot',
          label: 'Chatbot',
          iconCodePoint: 0xe0ca, // Icons.chat_bubble
          route: '/chatbot',
        ),
        NavbarItemModel(
          id: 'qr',
          label: 'CityU ID',
          iconCodePoint: 0xe0af, // Icons.qr_code
          route: '/qr',
        ),
        NavbarItemModel(
          id: 'account',
          label: 'Account',
          iconCodePoint: 0xe040, // Icons.account_circle
          route: '/account',
        ),
        NavbarItemModel(
          id: 'settings',
          label: 'Settings',
          iconCodePoint: 0xe57d, // Icons.settings
          route: '/settings',
        ),
      ],
    );
  }

  /// Copy with new values
  @override
  NavbarConfigModel copyWith({
    List<NavbarItem>? items,
    int? maxItems,
  }) {
    return NavbarConfigModel(
      items: items ?? this.items,
      maxItems: maxItems ?? this.maxItems,
    );
  }
}

/// Navbar item data model
class NavbarItemModel extends NavbarItem {
  final int iconCodePoint;

  const NavbarItemModel({
    required super.id,
    required super.label,
    required this.iconCodePoint,
    required super.route,
    super.isEnabled = true,
  }) : super(icon: const IconData(0x0)); // Placeholder, real icon from iconCodePoint

  @override
  IconData get icon => IconData(iconCodePoint, fontFamily: 'MaterialIcons');

  /// Create from domain entity
  factory NavbarItemModel.fromEntity(NavbarItem item) {
    return NavbarItemModel(
      id: item.id,
      label: item.label,
      iconCodePoint: item.icon.codePoint,
      route: item.route,
      isEnabled: item.isEnabled,
    );
  }

  /// Create from JSON
  factory NavbarItemModel.fromJson(Map<String, dynamic> json) {
    return NavbarItemModel(
      id: json['id'] ?? '',
      label: json['label'] ?? '',
      iconCodePoint: json['iconCodePoint'] ?? 0xe57d, // Default to settings icon
      route: json['route'] ?? '/',
      isEnabled: json['isEnabled'] ?? true,
    );
  }

  /// Convert to JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'label': label,
      'iconCodePoint': iconCodePoint,
      'route': route,
      'isEnabled': isEnabled,
    };
  }

  /// Convert to domain entity
  NavbarItem toEntity() {
    return NavbarItem(
      id: id,
      label: label,
      icon: icon,
      route: route,
      isEnabled: isEnabled,
    );
  }

  /// Copy with new values
  @override
  NavbarItemModel copyWith({
    String? id,
    String? label,
    IconData? icon,
    String? route,
    bool? isEnabled,
  }) {
    return NavbarItemModel(
      id: id ?? this.id,
      label: label ?? this.label,
      iconCodePoint: icon?.codePoint ?? iconCodePoint,
      route: route ?? this.route,
      isEnabled: isEnabled ?? this.isEnabled,
    );
  }
}
