Future<String> fetchGreeting(String name) async {
   await Future.delayed(const Duration(milliseconds: 100));
   return 'Hello, $name!';
}

void main() async {
   final names = <String?>['Alice', null, 'Bob'];
   final results = names.map((n) => n?.toLowerCase() ?? 'friend');
   await for (final r in results) {
      final msg = await fetchGreeting(r);
      print(msg);
   }
}
