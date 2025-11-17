import 'package:flutter_dotenv/flutter_dotenv.dart';

class Environment {
  static initEnvironment() async {
    await dotenv.load(fileName: ".env");
  }

  static String apiRest =
      dotenv.env["API_REST"] ?? "No está configurado el API_REST";
  static String pusherKey =
      dotenv.env["PUSHER_KEY"] ?? "No está configurado el PUSHER_KEY";
  static String host =
      dotenv.env["HOST_ENV"] ?? "No está configurado el HOST_ENV";
  static String portEnv =
      dotenv.env["PORT_ENV"] ?? "No está configurado el PORT_ENV";
}
