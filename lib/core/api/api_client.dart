import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';
import 'package:test_29_04_26/feature/auth/register/data/model/reigster_model.dart';
import '../../feature/auth/login/data/model/login_model.dart';
import '../../feature/home_main/bording_pass/data/model/boarding_pass_model.dart';
import '../../feature/home_main/home/data/model/home_model.dart';
part 'api_client.g.dart';

@RestApi(baseUrl: "http://192.168.1.243:2365/api/6")
abstract class ApiClient {
  factory ApiClient(Dio dio, {String baseUrl}) = _ApiClient;

  @POST("/travel/login")
  Future<LoginModel> login(@Body() Map<String, dynamic> body);

  @POST("/travel/signup")
  Future<RegisterModel> register(@Body() Map<String, dynamic> body);

  @GET("/travel/home")
  Future<HomeModel> home();

  @POST("/travel/flights/search")
  Future<dynamic> searchFlights(@Body() Map<String, dynamic> body);

  @GET("/travel/booking/{id}")
  Future<BoardingPassModel> getBoardingPass();

  @POST("/travel/logout")
  Future<void> logout(@Body() Map<String, dynamic> body);
}
