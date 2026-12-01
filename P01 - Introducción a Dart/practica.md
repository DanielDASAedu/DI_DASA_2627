## Build your first app
Para comprobar la versión de dart
```
dart --version
```
Para crear un nuevo proyecto dart dentro de una carpeta llamada dartpedia
```
mkdir dartpedia
cd dartpedia
dart create cli
```
Para ejecutar el proyecto dart
```
dart run
```
Se modifica el código por defecto por el siguiente
```import 'package:cli/cli.dart' as cli; // Delete this entire line
void main(List<String> arguments) {
  print('Hello, Dart!');
  }
```
