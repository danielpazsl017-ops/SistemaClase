import 'package:flutter/material.dart';
import 'estudante.dart';
import 'estudante_dao.dart';
import 'disciplina.dart';
import 'disciplina_dao.dart';
import 'cursando.dart';
import 'cursando_dao.dart';

class Pag1 extends StatefulWidget {
  const Pag1({super.key});

  @override
  State<Pag1> createState() => _Pag1State();
}

class _Pag1State extends State<Pag1> {

  final nomeController = TextEditingController();
  final idadeController = TextEditingController();
  final disciplinaController = TextEditingController();
  final professorController = TextEditingController();
  final EstudanteDao estudanteDao = EstudanteDao();
  final DisciplinaDao disciplinaDao = DisciplinaDao();
  final CursandoDao cursandoDao = CursandoDao();

  List<Estudante> estudantes = [];
  List<Disciplina> disciplinas = [];
  List<Map<String, dynamic>> matriculas = [];

  int? estudanteId;
  int? disciplinaId;

  Estudante? estudanteSelecionado;
  Disciplina? disciplinaSelecionada;

  @override
  void initState() {
    super.initState();
    carregarDados();
  }

  Future<void> carregarDados() async {
    estudantes = await estudanteDao.listarEstudantes();
    disciplinas = await disciplinaDao.listarDisciplinas();
    matriculas = await cursandoDao.listarCursandoJoin();

    setState(() {});
  }

  Future<void> salvarEstudante() async {
    final estudante = Estudante(
      id: estudanteId,
      nome: nomeController.text,
      idade: int.parse(idadeController.text),
    );

    if (estudanteId == null) {
      await estudanteDao.inserirEstudante(estudante);
    } else {
      await estudanteDao.editarEstudante(estudante);
    }

    nomeController.clear();
    idadeController.clear();
    estudanteId = null;
    carregarDados();
  }

  Future<void> salvarDisciplina() async {
    final disciplina = Disciplina(
      id: disciplinaId,
      nome: disciplinaController.text,
      professor: professorController.text,
    );

    if (disciplinaId == null) {
      await disciplinaDao.inserirDisciplina(disciplina);
    } else {
      await disciplinaDao.editarDisciplina(disciplina);
    }

    disciplinaController.clear();
    professorController.clear();

    disciplinaId = null;

    carregarDados();
  }

  Future<void> salvarMatricula() async {
    if (estudanteSelecionado == null || disciplinaSelecionada == null) {
      return;
    }
    await cursandoDao.inserirCursando(
      Cursando(
        estudanteId: estudanteSelecionado!.id!,
        disciplinaId: disciplinaSelecionada!.id!,
      ),
    );
    carregarDados();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Sistema Escolar")),

      body: Padding(
        padding: const EdgeInsets.all(16),

        child: SingleChildScrollView(
          child: Column(
            children: [
              // ESTUDANTES
              const Text(
                "Estudantes",
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: nomeController,
                decoration: const InputDecoration(labelText: "Nome"),
              ),

              const SizedBox(height: 10),
              TextField(
                controller: idadeController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(labelText: "Idade"),
              ),

              const SizedBox(height: 10),
              ElevatedButton(
                onPressed: salvarEstudante,
                child: const Text("Salvar Estudante"),
              ),
              const SizedBox(height: 20),
              ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: estudantes.length,
                itemBuilder: (context, index) {
                  final e = estudantes[index];

                  return Card(
                    child: ListTile(
                      title: Text(e.nome),
                      subtitle: Text("Idade: ${e.idade}"),

                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          IconButton(
                            icon: const Icon(Icons.edit),
                            onPressed: () {
                              setState(() {
                                estudanteId = e.id;
                                nomeController.text = e.nome;
                                idadeController.text = e.idade.toString();
                              });
                            },
                          ),
                          IconButton(
                            icon: const Icon(Icons.delete),
                            onPressed: () async {
                              await estudanteDao.deleteEstudante(e.id!);
                              carregarDados();
                            },
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
              const SizedBox(height: 30),
              const Divider(),

              const Text(
                "Disciplinas",
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),

              const SizedBox(height: 10),

              TextField(
                controller: disciplinaController,
                decoration: const InputDecoration(labelText: "Disciplina"),
              ),

              const SizedBox(height: 10),

              TextField(
                controller: professorController,
                decoration: const InputDecoration(labelText: "Professor"),
              ),

              const SizedBox(height: 10),

              ElevatedButton(
                onPressed: salvarDisciplina,
                child: const Text("Salvar Disciplina"),
              ),

              const SizedBox(height: 20),

              ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: disciplinas.length,
                itemBuilder: (context, index) {
                  final d = disciplinas[index];
                  return Card(
                    child: ListTile(
                      title: Text(d.nome),
                      subtitle: Text(d.professor),
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          IconButton(
                            icon: const Icon(Icons.edit),
                            onPressed: () {
                              setState(() {
                                disciplinaId = d.id;
                                disciplinaController.text = d.nome;
                                professorController.text = d.professor;
                              });
                            },
                          ),

                          IconButton(
                            icon: const Icon(Icons.delete),
                            onPressed: () async {
                              await disciplinaDao.deleteDisciplina(d.id!);

                              carregarDados();
                            },
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
              const SizedBox(height: 30),
              const Divider(),

              const Text(
                "Cursando",
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),

              const SizedBox(height: 15),
              DropdownButton<Estudante>(
                value: estudanteSelecionado,
                isExpanded: true,
                hint: const Text("Selecione um Estudante"),
                items: estudantes.map((e) {
                  return DropdownMenuItem<Estudante>(
                    value: e,
                    child: Text(e.nome),
                  );
                }).toList(),
                onChanged: (valor) {
                  setState(() {
                    estudanteSelecionado = valor;
                  });
                },
              ),

              const SizedBox(height: 15),

              DropdownButton<Disciplina>(
                value: disciplinaSelecionada,
                isExpanded: true,
                hint: const Text("Selecione uma Disciplina"),
                items: disciplinas.map((d) {
                  return DropdownMenuItem<Disciplina>(
                    value: d,
                    child: Text(d.nome),
                  );
                }).toList(),
                onChanged: (valor) {
                  setState(() {
                    disciplinaSelecionada = valor;
                  });
                },
              ),
              const SizedBox(height: 15),
              ElevatedButton(
                onPressed: salvarMatricula,
                child: const Text("Matricular"),
              ),

              const SizedBox(height: 20),

              ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: matriculas.length,
                itemBuilder: (context, index) {
                  final m = matriculas[index];
                  return Card(
                    child: ListTile(
                      leading: const Icon(Icons.school),
                      title: Text(m['estudante']),
                      subtitle: Text(m['disciplina']),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}