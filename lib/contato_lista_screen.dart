import 'package:flutter/material.dart';
import 'package:flutter_application_1/contato.dart';

class ContatoListaScreen extends StatefulWidget {
  const ContatoListaScreen({super.key});

  @override
  State<ContatoListaScreen> createState() => _ContatoListaScreenState();
}

class _ContatoListaScreenState extends State<ContatoListaScreen> {
  List<Contato> contatos = [
    Contato(id: 1, nome: "Hugo", sobrenome: "Contreras"),
    Contato(id: 2, nome: "Hugo", sobrenome: "Contrera"),
    Contato(id: 3, nome: "Hugo", sobrenome: "Contrer"),
    Contato(id: 4, nome: "Hugo", sobrenome: "Contre"),
    Contato(id: 5, nome: "Hugo", sobrenome: "Contr"),
    Contato(id: 6, nome: "Hugo", sobrenome: "Cont"),
    Contato(id: 7, nome: "Hugo", sobrenome: "Con"),
    Contato(id: 8, nome: "Hugo", sobrenome: "Co"),
    Contato(id: 9, nome: "Hugo", sobrenome: "C"),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blueAccent,
        foregroundColor: Colors.white,
        title: Center(child: Text("Contato lista")),
      ),
      body: Column(
        children: contatos.map((contato) {
          return Container(
            width: double.infinity,
            height: 40,
            decoration: BoxDecoration(
              color: Colors.amber,
              border: Border.all(color: Colors.black, width: 1),
            ),
            child: Row(
              children: [
                Expanded(flex: 1, child: Text(contato.id.toString())),
                Expanded(
                  flex: 5,
                  child: Text('${contato.nome} ${contato.sobrenome}'),
                ),
                Expanded(
                  flex: 1,
                  child: IconButton(onPressed: () {}, icon: Icon(Icons.delete)),
                ),
              ],
            ),
          );
        }).toList(),
      ),
    );
  }
}
