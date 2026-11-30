import 'dart:io';
import 'package:sistema_de_gestion/biblioteca.dart';

void main() {
  Biblioteca biblioteca = Biblioteca();

  bool salir = false;

  while (salir == false) {
    stdout.write('Bienvenido a la Biblioteca');
    stdout.write('\n1) Agregar libro \n2) Agregar Usuario \n3) Buscar libro \n4) Prestar libro \n5) Quitar libro \n6) Inventario \n7) Ordenamiento \n8) Devolver Libro \n9) Historial de Movimientos \n10)Salir \n\nSeleccione la opción que desee realizar: ');
    int accion = int.parse(stdin.readLineSync()!);

    switch (accion) {
      case 1:
        biblioteca.agregarLibro();
        break;
      case 2:
        biblioteca.registrarUsuario();
        break;
      case 3:
        biblioteca.buscarLibro();
        break;
      case 4:
        biblioteca.prestarLibro();
        break;
      case 5:
        biblioteca.quitarLibro();
        break;
      case 6:
        biblioteca.inverntario();
        break;
      case 7:
        stdout.write('Elija el tipo de ordenamiento: \n1) Bubble Sort (Alfabéticamente)\n2) Selection Sort (Por ID)\n-> ');
        int tipo = int.parse(stdin.readLineSync()!);
        if (tipo == 1) {
          biblioteca.ordenarBurbuja();
        } else if (tipo == 2) {
          biblioteca.ordenarSeleccion();
        } else {
          print('Favor de ingresar una opción válida');
        }
        break;
      case 8:
        biblioteca.devolucion();
        break;
      case 9:
        biblioteca.mostrarHistorial();
        break;
      case 10:
        print('Saliendo del programa....');
        salir = true;
      default:
        print('Favor de ingresar una opción válida');
    }
  }
}
