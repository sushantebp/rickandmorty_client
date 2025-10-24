import 'package:ferry/ferry.dart';
import 'package:gql_dio_link/gql_dio_link.dart';

import 'package:rickandmorty_client/core/config/app_config.dart';
import 'package:rickandmorty_client/core/services/dio_service.dart';

class GraphQLClient {
  static late final Client client;

  static void init() {
    final dioLink = DioLink(AppConfig.apiUrl, client: DioService.dio);
    final link = Link.from([dioLink]);

    client = Client(link: link, cache: Cache());
  }

  Stream<OperationResponse<T, dynamic>> request<T>(
    OperationRequest<T, dynamic> request,
  ) {
    return client.request(request);
  }
}
