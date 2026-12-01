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

## Add interactivity to your app
Se modifica el código para que se muestre la versión indicada
```
const version = '0.0.1'; // Add this line

void main(List<String> arguments) {
  if (arguments.isEmpty) {
    print('Hello, Dart!');
  } else if (arguments.first == 'version') {
    print('Dartpedia CLI version $version');
  }
}
```

Se ejectua la aplicación con el argumento version para comprobar que esta se ha cambiado correctamente
```
dart bin/cli.dart version
```

Posteriormente, se implementa un método que muestra información de ayuda
```
 void printUsage() {
    // Add this new function
    print(
      "The following commands are valid: 'help', 'version', 'search <ARTICLE-TITLE>'",
    );
  }
```
En el código principal, se emplea if para que se muestre la ayuda en caso de que se ejecute la aplicación con el argumento "help" o sin este.
En caso de que se pase "version" como argumento, se mostrará la versión de la app.
```
const version = '0.0.1'; // Add this line

void main(List<String> arguments) {
  if (arguments.isEmpty || arguments.first == 'help') {
    printUsage(); // 
  } else if (arguments.first == 'version') {
    print('Dartpedia CLI version $version');
  } else {
    printUsage(); 
  }
}

```

Se agrega una función llamada searchWikipedia, la cuál imprimirá una lista de cadenas
```// ... (your existing main function)
void searchWikipedia(List<String>? arguments) { // Add this new function and add ? to arguments type
  print('searchWikipedia received arguments: $arguments');
}
```
En el código principal, se módifica el código para agregar un nuevo caso que ejecutará el método searchWikipedia
```
else if (arguments.first == 'search') {
    // Add this new block:
    final inputArgs = arguments.length > 1 ? arguments.sublist(1) : null;
    searchWikipedia(inputArgs);
  } 
```

Se agrega una nueva libreria para utilizar el método "stdin.readLineSync"

Una vez importada, se modifica el método para que el usuario escriba en caso de que no pase nada por parámetro. Además, se agregan un mensajes para simular que ha encontrado el articulo

```
import 'dart:io'; 

void searchWikipedia(List<String>? arguments) {
  final String articleTitle;

  // If the user didn't pass in arguments, request an article title.
  if (arguments == null || arguments.isEmpty) {
    print('Please provide an article title.');
    // Await input and provide a default empty string if the input is null.
    articleTitle = stdin.readLineSync() ?? '';
  } else {
    // Otherwise, join the arguments into a single string.
    articleTitle = arguments.join(' ');
  }

  print('Looking up articles about "$articleTitle". Please wait.');
  print('Here ya go!');
  print('(Pretend this is an article about "$articleTitle")');
}
```