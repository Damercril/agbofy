import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/onboarding_data.dart';

class OnboardingService {
  static const String _onboardingDataKey = 'onboarding_data';
  
  // Singleton pattern
  static final OnboardingService _instance = OnboardingService._internal();
  factory OnboardingService() => _instance;
  OnboardingService._internal();
  
  // Données d'onboarding en mémoire
  OnboardingData _data = OnboardingData();
  
  // Getter pour les données
  OnboardingData get data => _data;
  
  // Initialiser le service
  Future<void> initialize() async {
    await _loadData();
  }
  
  // Charger les données depuis le stockage local
  Future<void> _loadData() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final String? jsonData = prefs.getString(_onboardingDataKey);
      
      if (jsonData != null && jsonData.isNotEmpty) {
        _data = OnboardingData.fromJson(json.decode(jsonData));
      }
    } catch (e) {
      print('Erreur lors du chargement des données d\'onboarding: $e');
    }
  }
  
  // Sauvegarder les données dans le stockage local
  Future<bool> saveData() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(_onboardingDataKey, json.encode(_data.toJson()));
      return true;
    } catch (e) {
      print('Erreur lors de la sauvegarde des données d\'onboarding: $e');
      return false;
    }
  }
  
  // Mettre à jour le numéro de téléphone
  Future<bool> updatePhoneNumber(String phoneNumber) async {
    _data.phoneNumber = phoneNumber;
    return await saveData();
  }
  
  // Mettre à jour le code PIN
  Future<bool> updatePinCode(String pinCode) async {
    _data.pinCode = pinCode;
    return await saveData();
  }
  
  // Mettre à jour le secteur d'activité
  Future<bool> updateBusinessSector(String sector) async {
    _data.businessSector = sector;
    return await saveData();
  }
  
  // Mettre à jour les informations de la boutique
  Future<bool> updateShopInfo(ShopInfo shopInfo) async {
    _data.shopInfo = shopInfo;
    return await saveData();
  }
  
  // Ajouter un produit
  Future<bool> addProduct(Product product) async {
    _data.products.add(product);
    return await saveData();
  }
  
  // Mettre à jour un produit
  Future<bool> updateProduct(int index, Product product) async {
    if (index >= 0 && index < _data.products.length) {
      _data.products[index] = product;
      return await saveData();
    }
    return false;
  }
  
  // Supprimer un produit
  Future<bool> removeProduct(int index) async {
    if (index >= 0 && index < _data.products.length) {
      _data.products.removeAt(index);
      return await saveData();
    }
    return false;
  }
  
  // Marquer la boutique comme finalisée et enregistrer les détails du plan
  Future<bool> finalizeShop(String planName, double planPrice) async {
    _data.isShopFinalized = true;
    _data.planName = planName;
    _data.planPrice = planPrice;
    return await saveData();
  }
  
  // Marquer le paiement comme effectué
  Future<bool> completePayment(bool hasCompleted) async {
    _data.hasCompletedPayment = hasCompleted;
    return await saveData();
  }
  
  // Traiter le paiement
  Future<bool> processPayment(String paymentMethod, String phoneNumber) async {
    _data.paymentMethod = paymentMethod;
    _data.hasCompletedPayment = true;
    return await saveData();
  }
  
  // Réinitialiser les données
  Future<bool> resetData() async {
    _data = OnboardingData();
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.remove(_onboardingDataKey);
      return true;
    } catch (e) {
      print('Erreur lors de la réinitialisation des données: $e');
      return false;
    }
  }
}
