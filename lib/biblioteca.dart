import 'dart:io';
import 'usuario.dart';
import 'libro.dart';
import 'movimiento.dart';

class Biblioteca {

  List<Libro> biblioteca = [];
  List<Usuario> usuarios = [];
  List<Movimiento> historial = [];
  Map<String, Libro> tablaHash = {};

  void agregarLibro(){
    stdout.write('Ingrese la cantidad de libros que desee agregar: ');
    int cantidad = int.parse(stdin.readLineSync()!);

    if (cantidad > 0) {
      for (int i = 0; i < cantidad; i++) {
        stdout.write('Ingrese el identificador único (id) del libro: ');
        String id = (stdin.readLineSync()!);
        if (id.isEmpty) {
          print('El identificador no puede estar vacío\n\n');
          i--;
          continue;
        }

        bool existe = tablaHash.containsKey(id);
        if (existe) {
          print('Ya existe un libro con el mismo identificador\n\n');
          i--;
          continue;
        }
        
        stdout.write('Ingresa el título del libro: ');
        String titulo = (stdin.readLineSync()!);

        stdout.write('Ingresa el nombre del autor del libro: ');
        String autor = (stdin.readLineSync()!);

        print('El libro "$titulo" (id: $id), escrito por el autor $autor, ha sido agregado correctamente\n\n');
        
        Libro nuevoLibro = Libro(id, titulo, autor);
        biblioteca.add(nuevoLibro);
        tablaHash[id] = nuevoLibro;

        registroMovimiento('Agregar Libro', 'Se agregó el libro $titulo con el id "$id", del autor $autor');
      }
    } else {
      print('La cantidad de libros para agregar debe ser mayor a 0\n\n');
    }
  }

  void registrarUsuario() {

    stdout.write('Ingresa la matrícula del usuario: ');
    int matricula = int.parse(stdin.readLineSync()!);

    for (var usuario in usuarios) {
      if (usuario.matricula == matricula) {
        print('Esta matrícula ya ha sido registrada');
      }
    }

    stdout.write('Ingresa el nombre del usuario: ');
    String nombre = stdin.readLineSync()!;

    stdout.write('Ingresa el correo del usuario: ');
    String correo = stdin.readLineSync()!;

    usuarios.add(Usuario(matricula, nombre, correo));

    registroMovimiento('Registro Usuario', 'Se registró el usuario $nombre con matrícula "$matricula"');

    print('El usuario $nombre ha sido registrado correctamente\n\n');
  }

  void buscarLibro(){
    if (biblioteca.isEmpty) {
      print('No hay libros en la biblioteca, agrega tu primer libro :D\n\n');
    } else{
      stdout.write('¿Cómo desea buscar el libro? \n1) Id \n2) Título \n3) Autor \n\nIngrese su respuesta: ');
      int busqueda = int.parse(stdin.readLineSync()!);

      if (busqueda == 1) {
        stdout.write('Ingresa el identificador (id) del libro que deseas: ');
        String id = stdin.readLineSync()!;

        Libro? libro = tablaHash[id];

        if (libro != null) {
          print('El libro con el identificador $id ha sido encontrado\n\n');
          registroMovimiento('Busqueda por id', 'Se buscó un libro con el id "$id"');
          print('Id: ${libro.id}');
          print('Título: ${libro.titulo}');
          print('Autor: ${libro.autor}');

          if (libro.disponible) {
            print('El libro está disponible\n\n');
          } else{
            print('El libro ha sido prestado\n\n');
          }
        }
        print('El libro con el identificador $id no se ha encontrado en la base de datos\n\n');

      } else if (busqueda == 2) {
        stdout.write('Ingresa el título del libro que deseas: ');
        String titulo = stdin.readLineSync()!;

        for (var libro in biblioteca) {
          if (libro.titulo == titulo) {
            print('Se han encontrado coincidencias con el título $titulo\n\n');
            registroMovimiento('Busqueda por titulo', 'Se buscó un libro con el título "$titulo"');
            print('Id: ${libro.id}');
            print('Título: ${libro.titulo}');
            print('Autor: ${libro.autor}');

            if (libro.disponible) {
              print('El libro está disponible\n\n');
            } else{
              print('El libro ha sido prestado\n\n');
            }
          }
        }
        print('El libro con título $titulo no se ha encontrado en la base de datos\n\n');
        
      } else if (busqueda == 3) {
        stdout.write('Ingresa el nombre del autor del libro que deseas: ');
        String autor = stdin.readLineSync()!;

        for (var libro in biblioteca) {
          if (libro.autor == autor) {
            print('Se han encontrado coincidencias con el Autor $autor\n\n');
            registroMovimiento('Busqueda por autor', 'Se buscó un libro del autor "$autor"');
            print('Id: ${libro.id}');
            print('Título: ${libro.titulo}');
            print('Autor: ${libro.autor}');

            if (libro.disponible) {
              print('El libro está disponible\n\n');
            } else{
              print('El libro ha sido prestado\n\n');
            }
          }else{
            print('El libro con el autor $autor no se ha encontrado en la base de datos\n\n');
          }
        }
      } else {
        print('Favor de ingresar un método de búsqueda válido');
      }
    }
  }

  void prestarLibro(){
    if (biblioteca.isEmpty) {
      print('No hay libros en la biblioteca, agrega tu primer libro :D');
    } else{
      stdout.write('Ingrese el identificador (id) del líbro que desea prestar: ');
      String id = stdin.readLineSync()!;

      for (var libro in biblioteca) {
        if (libro.id == id) {
          if (libro.disponible) {
            libro.disponible = false;
            print('El libro ha sido prestado con éxito\n\n');
            registroMovimiento('Prestamo de Libro', 'El libro ${libro.titulo} con el id "$id" fue prestado\n\n');
          } else{
            print('El libro no está disponible\n\n');
          }
          return;
        }
      }
      print('El libro no existe en la base de datos\n\n');
    }
  }

  void devolucion() {
    if (biblioteca.isEmpty) {
      print('No hay libros en la biblioteca\n\n');
    } else {
      stdout.write('Ingrese el identificador (id) del libro que desea devolver: ');
      String id = stdin.readLineSync()!;
      for (var libro in biblioteca) {
        if (libro.id == id) {
          if (libro.disponible == false) {
            libro.disponible = true;
            print('El libro "${libro.titulo}" ha sido devuelto correctamente\n\n');
            registroMovimiento('Devolución de Libro', 'El libro ${libro.titulo} con el id "$id" fue devuelto');
          } else {
            print('Este libro no se encuentra prestado\n\n');
          }
          return;
        }
      }
      print('No existe un libro con ese identificador\n\n');
    }
  }

  void quitarLibro(){
    if (biblioteca.isEmpty) {
      print('No hay libros en la biblioteca para eliminar\n\n');
    } else{
      stdout.write('Ingresa el identificador (id) del líbro que desee eliminar: ');
      String id = stdin.readLineSync()!;

      Libro? libro = tablaHash[id];

      if (libro != null) {

        biblioteca.remove(libro);
        tablaHash.remove(id);
          
        registroMovimiento('Eliminación de Libro', 'El libro ${libro.titulo} con el id "$id" fue eliminado');

        print('El libro ${libro.titulo} con el identificador: "$id", ha sido eliminado con éxito\n\n');
      } else {
        print('No existe ningun libro con el identificador "$id"\n\n');
      }
    }
  }

  void inverntario(){
    if(biblioteca.isEmpty){
      print('No hay libros en existencia');
    }else {
      for (var e in biblioteca) {
        if (e.disponible) {
        print('${e.id} - ${e.titulo} - ${e.autor} - Disponible');
        } else{
        print('${e.id} - ${e.titulo} - ${e.autor} - Prestado');
        }
      }
    }
  }

  void ordenarBurbuja() {
    for (int i = 0; i < biblioteca.length - 1; i++) {
      for (int j = 0; j < biblioteca.length - 1 - i; j++) {
        if (biblioteca[j].titulo.toLowerCase().compareTo(biblioteca[j + 1].titulo.toLowerCase()) > 0) {
          Libro temporal = biblioteca[j];
          biblioteca[j] = biblioteca[j + 1];
          biblioteca[j + 1] = temporal;
        }
      }
    }
    print('Libros ordenados alfabéticamente por título');
    inverntario();
    registroMovimiento('Ordenación Alfabeticamente (Bubble Sort)', 'Se realizó una ordenación mediante método Bubble Sort');
  }

  void ordenarSeleccion() {
    for (int i = 0; i < biblioteca.length - 1; i++) {
      int menor = i;

      for (int j = i + 1; j < biblioteca.length; j++) {

        if (biblioteca[j].id.compareTo(biblioteca[menor].id) < 0) {
          menor = j;
        }
      }

      Libro temporal = biblioteca[i];
      biblioteca[i] = biblioteca[menor];
      biblioteca[menor] = temporal;
    }

    print('Libros ordenados por identificador');
    inverntario();
    registroMovimiento('Ordenación por ID (Select Sort)', 'Se realizó una ordenación mediante método Select Sort');
  }

  void registroMovimiento (String tipo, String descripcion){
    historial.add(Movimiento(tipo, descripcion));
  }

  void mostrarHistorial() {
    if (historial.isEmpty) {
      print('No hay movimientos registrados');
    } else {
      for (var movimiento in historial) {

        print('Tipo: ${movimiento.tipo}');
        print('Descripción: ${movimiento.descripcion}');
        print('Fecha: ${movimiento.fecha}');
      }
    }
  }
}