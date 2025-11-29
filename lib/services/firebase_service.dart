import 'package:firebase_core/firebase_core.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
// Add this import for default Firebase options
import '../firebase_options.dart';

class FirebaseService {
  static final FirebaseService _instance = FirebaseService._internal();
  factory FirebaseService() => _instance;
  FirebaseService._internal();

  // Initialize Firebase
  Future<bool> initializeFirebase() async {
    try {
      // Check if Firebase is already initialized
      if (Firebase.apps.isNotEmpty) {
        print('Firebase already initialized with ${Firebase.apps.length} app(s)');
        print('Default app: ${Firebase.apps.first.name}');
        print('Default app options: ${Firebase.apps.first.options.projectId}');
        return true;
      }
      
      // Initialize Firebase with platform-specific options
      print('Initializing Firebase with options: ${DefaultFirebaseOptions.currentPlatform}');
      await Firebase.initializeApp(
        options: DefaultFirebaseOptions.currentPlatform,
      );
      
      print('Firebase initialized successfully');
      print('Default app: ${Firebase.apps.first.name}');
      print('Default app options: ${Firebase.apps.first.options.projectId}');
      return true;
    } on FirebaseException catch (e) {
      print('Firebase initialization error (FirebaseException): ${e.message}');
      return false;
    } catch (e) {
      print('Firebase initialization error (General): $e');
      if (kDebugMode) {
        print('Stack trace: ${StackTrace.current}');
      }
      return false;
    }
  }

  // Store login details
  Future<bool> storeLoginDetails({
    required String email,
    required String name,
    required String timestamp,
  }) async {
    try {
      // Ensure Firebase is initialized
      if (Firebase.apps.isEmpty) {
        print('Firebase not initialized, attempting to initialize...');
        bool initialized = await initializeFirebase();
        if (!initialized) {
          print('Failed to initialize Firebase for login details storage');
          return false;
        }
      }
      
      final FirebaseFirestore firestore = FirebaseFirestore.instance;
      print('Attempting to store login details for email: $email');
      final docRef = await firestore.collection('fzpay_login_details').add({
        'email': email,
        'name': name,
        'timestamp': timestamp,
        'userId': FirebaseAuth.instance.currentUser?.uid ?? 'unknown',
      });
      print('Login details stored successfully in fzpay_login_details collection for email: $email with document ID: ${docRef.id}');
      return true;
    } on FirebaseException catch (e) {
      print('Error storing login details (FirebaseException): ${e.message}');
      print('Error code: ${e.code}');
      // Handle permission denied error specifically
      if (e.code == 'permission-denied') {
        print('Permission denied error. Please check Firestore security rules.');
      }
      return false;
    } catch (e) {
      print('Error storing login details (General): $e');
      if (kDebugMode) {
        print('Stack trace: ${StackTrace.current}');
      }
      return false;
    }
  }

  // Store send money transaction details
  Future<bool> storeSendMoneyDetails({
    required String senderEmail,
    required String recipientName,
    required String recipientPhone,
    required String amount,
    required String timestamp,
  }) async {
    try {
      // Ensure Firebase is initialized
      if (Firebase.apps.isEmpty) {
        print('Firebase not initialized, attempting to initialize...');
        bool initialized = await initializeFirebase();
        if (!initialized) {
          print('Failed to initialize Firebase for send money details storage');
          return false;
        }
      }
      
      final FirebaseFirestore firestore = FirebaseFirestore.instance;
      await firestore.collection('fzpay_send_money_transactions').add({
        'sender_email': senderEmail,
        'recipient_name': recipientName,
        'recipient_phone': recipientPhone,
        'amount': amount,
        'timestamp': timestamp,
        'userId': FirebaseAuth.instance.currentUser?.uid ?? 'unknown',
      });
      print('Send money details stored successfully in fzpay_send_money_transactions collection');
      return true;
    } on FirebaseException catch (e) {
      print('Error storing send money details (FirebaseException): ${e.message}');
      print('Error code: ${e.code}');
      // Handle permission denied error specifically
      if (e.code == 'permission-denied') {
        print('Permission denied error. Please check Firestore security rules.');
      }
      return false;
    } catch (e) {
      print('Error storing send money details (General): $e');
      if (kDebugMode) {
        print('Stack trace: ${StackTrace.current}');
      }
      return false;
    }
  }
  
  // Store new collection data as requested
  Future<bool> storeNewCollectionData({
    required String dataType,
    required Map<String, dynamic> data,
    required String timestamp,
  }) async {
    try {
      // Ensure Firebase is initialized
      if (Firebase.apps.isEmpty) {
        print('Firebase not initialized, attempting to initialize...');
        bool initialized = await initializeFirebase();
        if (!initialized) {
          print('Failed to initialize Firebase for new collection data storage');
          return false;
        }
      }
      
      final FirebaseFirestore firestore = FirebaseFirestore.instance;
      await firestore.collection('fzpay_new_data').add({
        'data_type': dataType,
        'data': data,
        'timestamp': timestamp,
        'userId': FirebaseAuth.instance.currentUser?.uid ?? 'unknown',
      });
      print('New collection data stored successfully in fzpay_new_data collection');
      return true;
    } on FirebaseException catch (e) {
      print('Error storing new collection data (FirebaseException): ${e.message}');
      print('Error code: ${e.code}');
      // Handle permission denied error specifically
      if (e.code == 'permission-denied') {
        print('Permission denied error. Please check Firestore security rules.');
      }
      return false;
    } catch (e) {
      print('Error storing new collection data (General): $e');
      if (kDebugMode) {
        print('Stack trace: ${StackTrace.current}');
      }
      return false;
    }
  }
  
  // Test method to verify Firebase connection and data storage
  Future<bool> testFirebaseDataStorage() async {
    try {
      // Ensure Firebase is initialized
      if (Firebase.apps.isEmpty) {
        print('Firebase not initialized, attempting to initialize...');
        bool initialized = await initializeFirebase();
        if (!initialized) {
          print('Failed to initialize Firebase for test data storage');
          return false;
        }
      }
      
      final FirebaseFirestore firestore = FirebaseFirestore.instance;
      print('Attempting to store test data in fzpay_test collection');
      // Try to write a test document
      final docRef = await firestore.collection('fzpay_test').add({
        'test_message': 'Firebase connection and data storage successful',
        'timestamp': DateTime.now().toIso8601String(),
        'userId': FirebaseAuth.instance.currentUser?.uid ?? 'unknown',
      });
      print('Firebase data storage test successful - data stored in fzpay_test collection with ID: ${docRef.id}');
      return true;
    } on FirebaseException catch (e) {
      print('Firebase data storage test failed (FirebaseException): ${e.message}');
      print('Error code: ${e.code}');
      // Handle permission denied error specifically
      if (e.code == 'permission-denied') {
        print('Permission denied error. Please check Firestore security rules.');
        print('You may need to update the Firestore security rules in the Firebase Console to allow read/write access.');
      } else if (e.code == 'unavailable') {
        print('Firestore service unavailable. Please check your network connection.');
      }
      return false;
    } catch (e) {
      print('Firebase data storage test failed (General): $e');
      if (kDebugMode) {
        print('Stack trace: ${StackTrace.current}');
      }
      return false;
    }
  }

  // Method to retrieve and print stored login details
  Future<void> printLoginDetails() async {
    try {
      if (Firebase.apps.isEmpty) {
        print('Firebase not initialized');
        return;
      }
      
      final FirebaseFirestore firestore = FirebaseFirestore.instance;
      print('Attempting to retrieve login details from fzpay_login_details collection');
      final snapshot = await firestore.collection('fzpay_login_details').get();
      
      print('Login details count: ${snapshot.docs.length}');
      for (var doc in snapshot.docs) {
        print('Login detail: ${doc.data()}');
      }
      if (snapshot.docs.isEmpty) {
        print('No login details found in the collection');
      }
    } on FirebaseException catch (e) {
      print('Error retrieving login details (FirebaseException): ${e.message}');
      print('Error code: ${e.code}');
      // Handle permission denied error specifically
      if (e.code == 'permission-denied') {
        print('Permission denied error. Please check Firestore security rules.');
      }
    } catch (e) {
      print('Error retrieving login details (General): $e');
    }
  }

  // Method to retrieve and print send money transactions
  Future<void> printSendMoneyTransactions() async {
    try {
      if (Firebase.apps.isEmpty) {
        print('Firebase not initialized');
        return;
      }
      
      final FirebaseFirestore firestore = FirebaseFirestore.instance;
      print('Attempting to retrieve send money transactions from fzpay_send_money_transactions collection');
      final snapshot = await firestore.collection('fzpay_send_money_transactions').get();
      
      print('Send money transactions count: ${snapshot.docs.length}');
      for (var doc in snapshot.docs) {
        print('Send money transaction: ${doc.data()}');
      }
    } on FirebaseException catch (e) {
      print('Error retrieving send money transactions (FirebaseException): ${e.message}');
      print('Error code: ${e.code}');
      // Handle permission denied error specifically
      if (e.code == 'permission-denied') {
        print('Permission denied error. Please check Firestore security rules.');
      }
    } catch (e) {
      print('Error retrieving send money transactions (General): $e');
    }
  }

  // Test method to verify Firebase connection
  Future<bool> testFirebaseConnection() async {
    try {
      // Ensure Firebase is initialized
      if (Firebase.apps.isEmpty) {
        print('Firebase not initialized, attempting to initialize...');
        bool initialized = await initializeFirebase();
        if (!initialized) {
          print('Failed to initialize Firebase for connection test');
          return false;
        }
      }
      
      // Test if we can access Firestore
      final FirebaseFirestore firestore = FirebaseFirestore.instance;
      // Perform a simple operation to verify connection
      await firestore.collection('fzpay_test_connection').limit(1).get();
      
      print('Firebase connection test successful');
      return true;
    } on FirebaseException catch (e) {
      print('Firebase connection test failed (FirebaseException): ${e.message}');
      print('Error code: ${e.code}');
      // Handle permission denied error specifically
      if (e.code == 'permission-denied') {
        print('Permission denied error. Please check Firestore security rules.');
      }
      return false;
    } catch (e) {
      print('Firebase connection test failed (General): $e');
      if (kDebugMode) {
        print('Stack trace: ${StackTrace.current}');
      }
      return false;
    }
  }
}