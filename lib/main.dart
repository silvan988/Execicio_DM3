import 'package:flutter/material.dart';
import 'package:english_words/english_words.dart';
void main() => runApp( MyApp() );
class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Aula de Listas',
      home: RandomWords(),
    );
  }
}
// Teremos 2 classes:
//     RandomWords:      o stateful widget
//     RandonWordsState: o estado de RandomWords
// Classe RandomWords (StatefulWidget):
//     Aqui apenas criamos o objeto RandomWordsState,
//     sobreescrevendo o método createState(),
//     que é o responsável por criar o objeto que vai
//     manter o estado (state) deste Widget.
class RandomWords extends StatefulWidget {
  @override
  State createState() => RandomWordsState();
}
// Classe RandomWordsState:
// Representa o estado do objeto RandomWords.
//
//     - Herda de State<..o stateful widget..>.
//     - A maior parte da lógica do app estará aqui.
//     - Esta classe armazena a lista de pares gerados, que crescerá
//       "infinitamente" conforme o usuário role a lista.
class RandomWordsState extends State<RandomWords> {
  // Criando uma lista para armazenar objetos WordPair.
  // Por default, listas são de inteiros. P.Ex. [1,2,3].
  // Se a lista é de outro tipo, precisa indicar.
  // Neste caso, uma lista de "WordPair", vazia:  <WordPair>[]
  List<WordPair> _suggestions = <WordPair>[];
  // Criando um widget que representa um tamanho de fonte.
  TextStyle _biggerFont = TextStyle(fontSize: 18);
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar( title: Text('Aula de Listas') ),
      body: _buildSuggestions(),
    );
  }
  // Função que monta uma linha da lista
  Widget _buildRow(WordPair pair) {
    return ListTile(
      title: Text(
        pair.asPascalCase,
        style: _biggerFont,
      ),
      onTap: () {
        // Find the ScaffoldMessenger in the widget tree
        // and use it to show a SnackBar.
        ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                pair.asPascalCase,
                style:
                TextStyle(fontSize: 20),
              ),
              duration: Duration(milliseconds: 1500),
              width:
              180.0, // Width of the SnackBar.
              padding: EdgeInsets.all(16.0),
              behavior: SnackBarBehavior.floating,
              shape:
              RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10.0),
              ),
            )
        );
      },
    );
  }
  // Função que retorna a própria lista:
  Widget _buildSuggestions() {
    return ListView.builder(
        padding: EdgeInsets.all(16),
        // A função definida em itemBuilder (callback function) é chamada para cada linha
        // a ser montada na lista. Nas linhas pares, vai ser exibido um item de lista,
        // com o WordPair. Nas linhas ímpares, vai ser exibido uma linha divisória.
        itemBuilder: (BuildContext _context, int i) {
          // Se o número da linha (i) for ímpar, exibe uma linha divisória.
          if (i.isOdd) { return Divider(); }
          // Se for par, gera uma variável index com a relação entre o
          // número da linha na lista e o índice na lista de WordPairs.
          // i     - 0 1 2 3 4 5 6 7 8 9 ...
          // index - 0   1   2   3   4   ...
          int index = i ~/ 2;
// divisão inteira
          // Se index é maior que os WordPairs disponíveis na lista...
          if (index >= _suggestions.length) {
            // ... geramos mais 10 WordPairs na lista.
            _suggestions.addAll(generateWordPairs().take(10));
          }
          // Chama _buildRow para construir o item da lista, passando o WordPair correto.
          return _buildRow( _suggestions[index] );
        }
    );
  }
}