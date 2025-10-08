import 'package:flutter/material.dart';
import '../models/navbar_config_model.dart';

/// Mock data source specifically for navbar configuration
class MockNavbarDataSource {
  /// Default navbar configuration
  static final List<NavbarItemModel> defaultNavbarItems = [
    NavbarItemModel(
      id: 'timetable',
      label: 'Timetable',
      iconCodePoint: 0xe192, // Icons.calendar_today
      route: '/',
      isEnabled: true,
    ),
    NavbarItemModel(
      id: 'chatbot',
      label: 'Chatbot',
      iconCodePoint: 0xe0ca, // Icons.chat_bubble
      route: '/chatbot',
      isEnabled: true,
    ),
    NavbarItemModel(
      id: 'qr',
      label: 'CityU ID',
      iconCodePoint: Icons.qr_code_2.codePoint, // Icons.qr_code_2
      route: '/qr',
      isEnabled: true,
    ),
    NavbarItemModel(
      id: 'account',
      label: 'Account',
      iconCodePoint: 0xe040, // Icons.account_circle
      route: '/account',
      isEnabled: true,
    ),
    NavbarItemModel(
      id: 'settings',
      label: 'Settings',
      iconCodePoint: 0xe57d, // Icons.settings
      route: '/settings',
      isEnabled: true,
    ),
  ];

  /// Available navbar items that can be added
  static final List<NavbarItemModel> availableNavbarItems = [
    NavbarItemModel(
      id: 'timetable',
      label: 'Timetable',
      iconCodePoint: 0xe192, // Icons.calendar_today
      route: '/',
      isEnabled: false,
    ),
    NavbarItemModel(
      id: 'chatbot',
      label: 'Chatbot',
      iconCodePoint: 0xe0ca, // Icons.chat_bubble
      route: '/chatbot',
      isEnabled: false,
    ),
    NavbarItemModel(
      id: 'qr',
      label: 'CityU ID',
      iconCodePoint: Icons.qr_code_2.codePoint, // Icons.qr_code_2
      route: '/qr',
      isEnabled: false,
    ),
    NavbarItemModel(
      id: 'account',
      label: 'Account',
      iconCodePoint: 0xe040, // Icons.account_circle
      route: '/account',
      isEnabled: false,
    ),
    NavbarItemModel(
      id: 'settings',
      label: 'Settings',
      iconCodePoint: 0xe57d, // Icons.settings
      route: '/settings',
      isEnabled: false,
    ),
    NavbarItemModel(
      id: 'campus_map',
      label: 'Campus Map',
      iconCodePoint: 0xe55b, // Icons.map
      route: '/campus-map',
      isEnabled: false,
    ),
    NavbarItemModel(
      id: 'room_availability',
      label: 'Room Availability',
      iconCodePoint: 0xe0d4, // Icons.meeting_room
      route: '/rooms',
      isEnabled: false,
    ),
    NavbarItemModel(
      id: 'academic_calendar',
      label: 'Academic Calendar',
      iconCodePoint: 0xe616, // Icons.event
      route: '/calendar',
      isEnabled: false,
    ),
    NavbarItemModel(
      id: 'authenticator',
      label: 'Authenticator',
      iconCodePoint: 0xe32a, // Icons.security
      route: '/auth',
      isEnabled: false,
    ),
    NavbarItemModel(
      id: 'sports_facilities',
      label: 'Sports Facilities',
      iconCodePoint: 0xe4c5, // Icons.sports_tennis
      route: '/sports',
      isEnabled: false,
    ),
    NavbarItemModel(
      id: 'contacts',
      label: 'Contacts',
      iconCodePoint: 0xe0b0, // Icons.contacts
      route: '/contacts',
      isEnabled: false,
    ),
    NavbarItemModel(
      id: 'emergency',
      label: 'Emergency',
      iconCodePoint: 0xe1eb, // Icons.emergency
      route: '/emergency',
      isEnabled: false,
    ),
    NavbarItemModel(
      id: 'news',
      label: 'News',
      iconCodePoint: 0xe0b6, // Icons.article
      route: '/news',
      isEnabled: false,
    ),
    NavbarItemModel(
      id: 'cap',
      label: 'CAP',
      iconCodePoint: 0xe80c, // Icons.school
      route: '/cap',
      isEnabled: false,
    ),
  ];

  /// Get default navbar configuration
  Future<NavbarConfigModel> getDefaultNavbarConfig() async {
    await Future.delayed(const Duration(milliseconds: 100)); // Simulate loading delay
    
    return NavbarConfigModel(
      items: defaultNavbarItems,
      maxItems: 5,
    );
  }

  /// Get all available navbar items
  Future<List<NavbarItemModel>> getAvailableNavbarItems() async {
    await Future.delayed(const Duration(milliseconds: 50)); // Simulate loading delay
    return availableNavbarItems;
  }

  /// Save navbar configuration (mock implementation)
  Future<bool> saveNavbarConfig(NavbarConfigModel config) async {
    await Future.delayed(const Duration(milliseconds: 200)); // Simulate save delay
    // In a real implementation, this would save to a database or API
    return true;
  }

  /// Reset to default configuration
  Future<NavbarConfigModel> resetToDefault() async {
    await Future.delayed(const Duration(milliseconds: 150)); // Simulate reset delay
    return await getDefaultNavbarConfig();
  }
}