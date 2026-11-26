import 'package:flutter/material.dart';

enum CharacterGender { male, female }

class DiagnoseProvider extends ChangeNotifier {
  static const List<String> recommendedNames = [
    'Shadow Hunter',
    'Gilgamesh',
    'Kusabimaru',
    'Voyager 2',
    'This Flamingo',
    'Lunar Eclipse',
    'Mystic Breau',
    'Emerald Enforcer 3',
    'C_Tyz',
  ];

  static const List<String> strongReasons = [
    'Kesehatan Mental',
    'Fokus Belajar / Kerja',
    'Ibadah & Spiritual',
    'Kepercayaan Diri',
    'Energi & Fisik',
    'Hubungan & Keluarga',
    'Masa Depan Cerah',
    'Kendali Diri',
  ];

  String _displayName = '';
  CharacterGender? _gender;
  String _selectedCharacterId = 'char_1';
  final Set<String> _selectedReasons = {};
  bool _isOnboarded = false;

  String get displayName => _displayName;
  CharacterGender? get gender => _gender;
  String get selectedCharacterId => _selectedCharacterId;
  Set<String> get selectedReasons => Set.unmodifiable(_selectedReasons);
  bool get isOnboarded => _isOnboarded;

  bool get isNameValid {
    final trimmed = _displayName.trim();
    return trimmed.length >= 3 && trimmed.length <= 20;
  }

  bool get isGenderSelected => _gender != null;
  bool get isCharacterSelected => _selectedCharacterId.isNotEmpty;
  bool get isReasonsValid => _selectedReasons.isNotEmpty;

  String get characterAssetPath =>
      'assets/images/character/$_selectedCharacterId.svg';

  String get severityLevel {
    final count = _selectedReasons.length;
    if (count >= 5) return 'severe';
    if (count >= 3) return 'moderate';
    return 'mild';
  }

  int get recommendedGoalDays {
    switch (severityLevel) {
      case 'severe':
        return 3;
      case 'moderate':
        return 14;
      case 'mild':
      default:
        return 7;
    }
  }

  void setDisplayName(String value) {
    if (_displayName == value) return;
    _displayName = value;
    notifyListeners();
  }

  void setGender(CharacterGender gender) {
    _gender = gender;
    _selectedCharacterId =
        gender == CharacterGender.female ? 'char_2' : 'char_1';
    notifyListeners();
  }

  void selectCharacter(String characterId) {
    if (_selectedCharacterId == characterId) return;
    _selectedCharacterId = characterId;
    notifyListeners();
  }

  void toggleReason(String reason) {
    if (_selectedReasons.contains(reason)) {
      _selectedReasons.remove(reason);
    } else {
      _selectedReasons.add(reason);
    }
    notifyListeners();
  }

  void completeOnboarding() {
    _isOnboarded = true;
    notifyListeners();
  }

  void reset() {
    _displayName = '';
    _gender = null;
    _selectedCharacterId = 'char_1';
    _selectedReasons.clear();
    _isOnboarded = false;
    notifyListeners();
  }
}
