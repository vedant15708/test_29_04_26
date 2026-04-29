import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';
import '../../feature/auth/login/data/model/login_model.dart';
import '../../feature/home_main/home/data/model/home_model.dart';
part 'api_client.g.dart';

@RestApi(baseUrl: "http://192.168.1.243:2365/api/6")
abstract class ApiClient {
  factory ApiClient(Dio dio, {String baseUrl}) = _ApiClient;

  @POST("/travel/login")
  Future<LoginModel> login(@Body() Map<String, dynamic> body);

  @GET("/travel/home")
  Future<HomeModel> home();
}
