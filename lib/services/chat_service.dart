import 'package:dio/dio.dart';
import 'api_service.dart';
import '../models/chat_message.dart';

class ChatService {
  late final ApiService _apiService;
  final Dio _dio;

  ChatService() : _dio = Dio() {
    // Configuration de base pour l'API
    // Pour une API simulée, on peut utiliser un mock ou une vraie API
    _dio.options.baseUrl = 'https://api.example.com';
    _dio.options.connectTimeout = const Duration(seconds: 10);
    _dio.options.receiveTimeout = const Duration(seconds: 10);
    
    _apiService = ApiService(_dio);
  }

  Future<String> sendMessage(String question) async {
    try {
      final request = ChatRequest(question: question);
      final response = await _apiService.sendMessage(request);
      return response.response;
    } catch (e) {
      // En cas d'erreur (API non disponible), on retourne une réponse simulée
      return _getSimulatedResponse(question);
    }
  }

  // Réponse simulée pour le développement
  String _getSimulatedResponse(String question) {
    final lowerQuestion = question.toLowerCase();
    
    if (lowerQuestion.contains('bonjour') || lowerQuestion.contains('salut')) {
      return 'Bonjour ! Je suis votre assistant étudiant. Comment puis-je vous aider aujourd\'hui ?';
    } else if (lowerQuestion.contains('aide') || lowerQuestion.contains('help')) {
      return 'Je peux vous aider avec vos questions académiques, vos cours, vos devoirs et bien plus encore. Que souhaitez-vous savoir ?';
    } else if (lowerQuestion.contains('cours') || lowerQuestion.contains('matière')) {
      return 'Pour vos cours, je recommande de consulter votre emploi du temps et de préparer vos supports de cours à l\'avance.';
    } else if (lowerQuestion.contains('devoir') || lowerQuestion.contains('travail')) {
      return 'Pour vos devoirs, organisez-vous avec un planning et n\'hésitez pas à demander de l\'aide à vos professeurs si nécessaire.';
    } else {
      return 'Merci pour votre question. Je traite votre demande et vous fournirai une réponse détaillée. En attendant, n\'hésitez pas à explorer les autres sections de l\'application.';
    }
  }
}

