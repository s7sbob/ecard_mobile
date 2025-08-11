import 'package:flutter/material.dart';
import '../models/user_model.dart';
import '../models/card_model.dart';
import '../models/contact_model.dart';
import '../services/storage_service.dart';

class AppProvider extends ChangeNotifier {
  // User data
  UserModel? _user;
  UserModel? get user => _user;

  // Cards data
  List<CardModel> _cards = [];
  List<CardModel> get cards => _cards;

  // Contacts data
  List<ContactModel> _contacts = [];
  List<ContactModel> get contacts => _contacts;

  // UI states
  bool _isLoading = false;
  bool get isLoading => _isLoading;

  // Theme colors (matching React app)
  Map<String, String> _userColors = {
    'btn-primary': '#006BE3',
    'btn-primary-hover': '#0056be',
    'btn-secondary': '#7EDDB9',
    'btn-secondary-hover': '#65c4a1',
    'alert-warning': '#FACC15',
    'alert-warning-hover': '#e0b900',
    'bg-primary': '#FFFFFF',
    'bg-secondary': '#EDEDED',
    'text-primary': '#2D2D2D',
    'text-secondary': '#444444',
  };

  Map<String, String> get userColors => _userColors;

  // Initialize app data
  Future<void> initializeApp() async {
    _isLoading = true;
    notifyListeners();

    try {
      // Load user data
      await _loadUserData();
      
      // Load cards data
      await _loadCardsData();
      
      // Load contacts data
      await _loadContactsData();
      
      // Load user colors
      await _loadUserColors();
    } catch (e) {
      debugPrint('Error initializing app: $e');
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // User methods
  Future<void> _loadUserData() async {
    final userData = await StorageService.getUser();
    if (userData != null) {
      _user = UserModel.fromJson(userData);
      notifyListeners();
    }
  }

  Future<void> updateUser(UserModel user) async {
    _user = user;
    await StorageService.saveUser(user.toJson());
    notifyListeners();
  }

  // Cards methods
  Future<void> _loadCardsData() async {
    final cardsData = await StorageService.getCards();
    _cards = cardsData.map((data) => CardModel.fromJson(data)).toList();
    notifyListeners();
  }

  Future<void> addCard(CardModel card) async {
    _cards.add(card);
    await _saveCardsData();
    notifyListeners();
  }

  Future<void> updateCard(CardModel card) async {
    final index = _cards.indexWhere((c) => c.id == card.id);
    if (index != -1) {
      _cards[index] = card;
      await _saveCardsData();
      notifyListeners();
    }
  }

  Future<void> deleteCard(String cardId) async {
    _cards.removeWhere((card) => card.id == cardId);
    await _saveCardsData();
    notifyListeners();
  }

  Future<void> _saveCardsData() async {
    final cardsData = _cards.map((card) => card.toJson()).toList();
    await StorageService.saveCards(cardsData);
  }

  // Contacts methods
  Future<void> _loadContactsData() async {
    final contactsData = await StorageService.getContacts();
    _contacts = contactsData.map((data) => ContactModel.fromJson(data)).toList();
    notifyListeners();
  }

  Future<void> addContact(ContactModel contact) async {
    _contacts.add(contact);
    await _saveContactsData();
    notifyListeners();
  }

  Future<void> updateContact(ContactModel contact) async {
    final index = _contacts.indexWhere((c) => c.id == contact.id);
    if (index != -1) {
      _contacts[index] = contact;
      await _saveContactsData();
      notifyListeners();
    }
  }

  Future<void> deleteContact(String contactId) async {
    _contacts.removeWhere((contact) => contact.id == contactId);
    await _saveContactsData();
    notifyListeners();
  }

  Future<void> _saveContactsData() async {
    final contactsData = _contacts.map((contact) => contact.toJson()).toList();
    await StorageService.saveContacts(contactsData);
  }

  // Theme colors methods
  Future<void> _loadUserColors() async {
    final savedColors = await StorageService.getUserColors();
    if (savedColors.isNotEmpty) {
      _userColors = savedColors;
      notifyListeners();
    }
  }

  Future<void> updateUserColors(Map<String, String> colors) async {
    _userColors = colors;
    await StorageService.saveUserColors(colors);
    notifyListeners();
  }

  // Utility methods
  void setLoading(bool loading) {
    _isLoading = loading;
    notifyListeners();
  }
}
