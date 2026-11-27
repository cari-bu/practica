//import 'usuario_model.dart';
import '../registro/usuario_model.dart';


class RegistroController {
  // Lista en memoria donde se guardan los usuarios registrados
  static final List<Usuario> usuarios = [];

  void agregarUsuario(String nombre, String email) {
    usuarios.add(Usuario(nombre: nombre, email: email));
  }

  void eliminarUsuario(int index) {
    usuarios.removeAt(index);
  }
}
