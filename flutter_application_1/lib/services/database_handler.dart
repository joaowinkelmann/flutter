import 'package:crypto/crypto.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:postgres/postgres.dart';
import 'dart:convert';
import 'dart:math';

class DatabaseHandler {
  final PostgreSQLConnection connection;

  DatabaseHandler._({
    required String host,
    required int port,
    required String databaseName,
    required String username,
    required String password,
  }) : connection = PostgreSQLConnection(
          host,
          port,
          databaseName,
          username: username,
          password: password,
        );

  static Future<DatabaseHandler> createInstance() async {
    await dotenv.load();

    final host = dotenv.env['HOST']!;
    final port = int.parse(dotenv.env['PORT']!);
    final databaseName = dotenv.env['DATABASE_NAME']!;
    final username = dotenv.env['USERNAME']!;
    final password = dotenv.env['PASSWORD']!;

    return DatabaseHandler._(
      host: host,
      port: port,
      databaseName: databaseName,
      username: username,
      password: password,
    );
  }

  Future<void> connect() async {
    await connection.open();
    print('target acquired :)');
  }

  Future<void> disconnect() async {
    await connection.close();
    print('shutting down');
  }

  Future<bool> verifyCredentials(String email, String password) async {
    try {
      await connect();
      final results = await connection.query(
        'SELECT * FROM user_credentials WHERE email = @email',
        substitutionValues: {'email': email},
      );

      if (results.isEmpty) {
        return false;
      }

      print(jsonEncode(results));

      final storedPasswordHash = results[0][1] as String;
      final salt = results[0][2] as String;

      final passwordHash = _hashPassword(password, salt);

      print(storedPasswordHash == passwordHash);
      return storedPasswordHash == passwordHash;
    } catch (e) {
      print('query error: $e');
      return false;
    } finally {
      disconnect();
    }
  }

  String _hashPassword(String password, String salt) {
    final key = utf8.encode(password);
    final saltBytes = utf8.encode(salt);
    final hmacSha256 = Hmac(sha256, saltBytes);
    final hash = hmacSha256.convert(key);
    return hash.toString();
  }

  Future<bool> registerUser(String email, String password) async {
    try {
      await connect();
      final usuarioExiste = await connection.query(
        'SELECT * FROM user_credentials WHERE email = @email',
        substitutionValues: {'email': email},
      );

      if (usuarioExiste.isNotEmpty) {
        return false;
      }

      final salt = _generateSalt();
      final passwordHash = _hashPassword(password, salt);

      await connection.query(
        'INSERT INTO user_credentials (email, password, salt) VALUES (@email, @password, @salt)',
        substitutionValues: {
          'email': email,
          'password': passwordHash,
          'salt': salt
        },
      );

      return true;
    } catch (e) {
      print('query error: $e');
      return false;
    } finally {
      disconnect();
    }
  }

  String _generateSalt() {
    final random = Random.secure();
    final saltBytes = List<int>.generate(16, (index) => random.nextInt(256));
    return base64Url.encode(saltBytes);
  }
}

void main() async {
  final databaseHandler = await DatabaseHandler.createInstance();
  await databaseHandler.connect();
  await databaseHandler.disconnect();
}
