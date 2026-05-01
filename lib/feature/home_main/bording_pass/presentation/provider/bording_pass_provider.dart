import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../../core/api/Dioclient.dart';
import '../../../../../core/api/exception/app_exception.dart';
import '../../../../../core/api/exception/dio_exception_util.dart';
import '../../data/model/boarding_pass_model.dart';

final boardingPassProvider = FutureProvider.autoDispose<BoardingPassModel>((
  ref,
) async {
  try {
    final client = DioClient.getClient();
    return await client.getBoardingPass();
  } on DioException catch (e) {
    throw DioExceptionUtil.handleError(e);
  } catch (e) {
    throw AppException(e.toString());
  }
});
