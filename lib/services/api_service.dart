import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';
import '../models/chat_message.dart';

part 'api_service.g.dart';

@RestApi()
abstract class ApiService {
  factory ApiService(Dio dio, {String baseUrl}) = _ApiService;

  @POST('/chat')
  Future<ChatResponse> sendMessage(@Body() ChatRequest request);
}

