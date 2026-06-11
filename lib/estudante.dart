class Estudante {
  int? id;
  String nome;
  int idade;
  Estudante({
    this.id,
    required this.nome,
    required this.idade,
  });


  Map<String, dynamic> toMap() {

    return {

      'id': id,
      'nome': nome,
      'idade': idade,
    };
  }
  factory Estudante.fromMap(Map<String, dynamic> map) {
    return Estudante(
      id: map['id'],
      nome: map['nome'],
      idade: map['idade'],
    );
  }
}