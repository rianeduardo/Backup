class Nota {
  // Atributos
  final int? id;
  final String titulo;
  final String conteudo;

  // Construtor
  Nota({this.id, required this.titulo, required this.conteudo});

  // Serialização [FROMMAP & TOMAP]
  Map<String, dynamic> toMap() {
    return {"id": id, "titulo": titulo, "conteudo": conteudo};
  }

  factory Nota.fromMap(Map<String, dynamic> map) {
    return Nota(
      id: map['id'] as int?,
      titulo: map['titulo'] as String,
      conteudo: map['conteudo'] as String,
    );
  }
}
