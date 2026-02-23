class Message {
  final String text;

  Message({required this.text});

  Map<String, dynamic> toJson() => {"text": text};
}
