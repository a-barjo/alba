import 'dart:io';
import 'dart:convert';
import 'package:http/http.dart' as http;

@immutable
class User {
    final String name;
    final int age;
    final bool isActive;

    const User({
        required this.name,
        required this.age,
        this.isActive = false,
    });

    User fromJson(Map<String, dynamic> json) {
        return User(
            name: json['name'] as String,
            age: json['age'] as int,
            isActive: json['isActive'] as bool,
        );
    }
}

Future<void> fetchUsers() async {
    final uri = Uri.parse('https://api.example.com/users');
    final response = await http.get(uri);
    if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        // process data
    }
}
