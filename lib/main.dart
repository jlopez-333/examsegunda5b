import 'package:flutter/material.dart';

// Definición de la clase Usuario (Requisito 6)
class Usuario {
  final String login;
  final String password;
  final String nombre;
  final String correo;

  Usuario({
    required this.login,
    required this.password,
    required this.nombre,
    required this.correo,
  });
}

// Lista global y en memoria para almacenar los usuarios (Requisito funcional)
// Se inicializa con un usuario de ejemplo para facilitar la prueba.
List<Usuario> _users = [
  Usuario(
    login: 'admin',
    password: '123',
    nombre: 'Administrador Principal',
    correo: 'admin@dominio.com',
  ),
];

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Segunda Parcial - Autenticación',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        // Color primario consistente con la maqueta
        primarySwatch: Colors.indigo,
        useMaterial3: true,
      ),
      // La pantalla inicial es la de Login
      home: LoginScreen(),
    );
  }
}

// Interfaz de Usuario: Inicio de Sesión (LoginScreen)
class LoginScreen extends StatefulWidget {
  @override
  _LoginScreenState createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  // Clave global para la validación del formulario (Requisito 7)
  final _formKey = GlobalKey<FormState>();
  
  // Controladores para obtener los valores de los TextField
  final TextEditingController _loginController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  // Mensaje de error a mostrar en la UI
  String _errorMessage = '';

  // Función de inicio de sesión (Requisito funcional)
  void _login() {
    // 1. Validar que los campos no estén vacíos
    if (_formKey.currentState!.validate()) {
      setState(() {
        _errorMessage = '';
      });

      final String inputLogin = _loginController.text;
      final String inputPassword = _passwordController.text;

      // 2. Buscar si las credenciales coinciden con algún usuario registrado (Requisito 2)
      // --- BLOQUE DE CÓDIGO CORREGIDO ---
      // Usamos .where para filtrar la lista y .firstOrNull para obtener el primer
      // resultado que coincida o null si no se encuentra ninguno.
      final Usuario? authenticatedUser = _users
          .where((user) => user.login == inputLogin && user.password == inputPassword)
          .firstOrNull; // .firstOrNull es la forma correcta en Dart moderno
      // ------------------------------------

      if (authenticatedUser != null) {
        // Credenciales correctas: Navegar a la pantalla de bienvenida (Requisito 4)
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('¡Bienvenid@, ${authenticatedUser.nombre}!')),
        );
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (context) => WelcomeScreen(user: authenticatedUser),
          ),
        );
      } else {
        // Credenciales incorrectas: Mostrar mensaje de error
        setState(() {
          _errorMessage = 'Error: Usuario o contraseña incorrectos.';
        });
      }
    }
  }

  // Navegación al registro (Requisito 5)
  void _goToRegistration() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => RegistrationScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Mi blog - Login'),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(32.0),
          // 1. Widget Column para agregar todos los widgets
          child: Form(
            key: _formKey,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                // 7. Widget Icon para icono principal
                const Icon(
                  Icons.account_circle,
                  size: 100,
                  color: Colors.indigo,
                ),
                const SizedBox(height: 30),

                // 2. Widget TextField para el ingreso de usuario (Login)
                TextFormField(
                  controller: _loginController,
                  decoration: const InputDecoration(
                    labelText: 'Usuario',
                    prefixIcon: Icon(Icons.person),
                    border: OutlineInputBorder(borderRadius: BorderRadius.all(Radius.circular(10))),
                  ),
                  // Validación de campo vacío (Requisito 7)
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Por favor, ingresa el usuario.';
                    }
                    return null;
                  },
                ),

                // 6. Widget SizedBox para separar TextField’s
                const SizedBox(height: 16),

                // 3. Widget TextField para el ingreso de contraseña
                TextFormField(
                  controller: _passwordController,
                  obscureText: true, // Para ocultar la contraseña
                  decoration: const InputDecoration(
                    labelText: 'Contraseña',
                    prefixIcon: Icon(Icons.lock),
                    border: OutlineInputBorder(borderRadius: BorderRadius.all(Radius.circular(10))),
                  ),
                  // Validación de campo vacío (Requisito 7)
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Por favor, ingresa la contraseña.';
                    }
                    return null;
                  },
                ),
                
                const SizedBox(height: 24),

                // 4. Widget ElevatedButton para darle funcionalidad botón de entrar
                ElevatedButton.icon(
                  onPressed: _login,
                  icon: const Icon(Icons.login),
                  label: const Text('Entrar', style: TextStyle(fontSize: 18, color: Colors.white)),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.indigo,
                    padding: const EdgeInsets.symmetric(vertical: 15),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),

                // Mostrar mensaje de error si existe
                if (_errorMessage.isNotEmpty)
                  Padding(
                    padding: const EdgeInsets.only(top: 16.0),
                    child: Text(
                      _errorMessage,
                      textAlign: TextAlign.center,
                      style: const TextStyle(color: Colors.red, fontWeight: FontWeight.bold),
                    ),
                  ),

                const SizedBox(height: 16),
                
                // 5. Widget TextButton para la funcionalidad “¿No tienes cuenta? regístrate aquí”
                TextButton(
                  onPressed: _goToRegistration,
                  child: const Text(
                    '¿No tienes cuenta? Regístrate aquí',
                    style: TextStyle(color: Colors.indigo),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// Interfaz de Usuario: Registro de Usuario (RegistrationScreen)
class RegistrationScreen extends StatefulWidget {
  @override
  _RegistrationScreenState createState() => _RegistrationScreenState();
}

class _RegistrationScreenState extends State<RegistrationScreen> {
  // Clave global para la validación del formulario (Requisito 7)
  final _formKey = GlobalKey<FormState>();

  // Controladores para los campos de registro
  final TextEditingController _loginController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _nombreController = TextEditingController();
  final TextEditingController _correoController = TextEditingController();

  // Función para registrar un nuevo usuario (Requisito 3)
  void _registerUser() {
    // 1. Validar que todos los campos no estén vacíos
    if (_formKey.currentState!.validate()) {
      // Crear el nuevo objeto Usuario
      final newUsuario = Usuario(
        login: _loginController.text,
        password: _passwordController.text,
        nombre: _nombreController.text,
        correo: _correoController.text,
      );

      // Agregar el usuario a la lista local (Requisito 3)
      _users.add(newUsuario);

      // Mostrar mensaje de éxito
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('¡Usuario ${newUsuario.login} registrado correctamente!'),
          backgroundColor: Colors.green,
        ),
      );

      // Regresar a la pantalla de Login
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Registro de Usuario'),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(32.0),
        // 1. Widget Column para agregar todos los widgets
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              // 4. Widget Icon para icono principal (Icono de agregar usuario)
              const Icon(
                Icons.person_add,
                size: 80,
                color: Colors.indigo,
              ),
              const SizedBox(height: 30),

              // 2. Widget TextField para ingresar información (Login)
              _buildValidatedTextField(
                controller: _loginController,
                label: 'Login',
                icon: Icons.person_outline,
                errorMsg: 'El login no puede estar vacío.',
              ),
              const SizedBox(height: 16),

              // 2. Widget TextField para ingresar información (Password)
              _buildValidatedTextField(
                controller: _passwordController,
                label: 'Password',
                icon: Icons.vpn_key_outlined,
                errorMsg: 'La contraseña no puede estar vacía.',
                isPassword: true,
              ),
              const SizedBox(height: 16),

              // 2. Widget TextField para ingresar información (Nombre completo)
              _buildValidatedTextField(
                controller: _nombreController,
                label: 'Nombre completo',
                icon: Icons.badge_outlined,
                errorMsg: 'El nombre completo no puede estar vacío.',
              ),
              const SizedBox(height: 16),

              // 2. Widget TextField para ingresar información (Correo electrónico)
              _buildValidatedTextField(
                controller: _correoController,
                label: 'Correo electrónico',
                icon: Icons.email_outlined,
                errorMsg: 'El correo electrónico no puede estar vacío.',
                keyboardType: TextInputType.emailAddress,
              ),
              const SizedBox(height: 30),

              // 3. Widget ElevatedButton para darle funcionalidad botón de agregar
              ElevatedButton.icon(
                onPressed: _registerUser,
                icon: const Icon(Icons.add, color: Colors.white),
                label: const Text('Agregar', style: TextStyle(fontSize: 18, color: Colors.white)),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.indigo,
                  padding: const EdgeInsets.symmetric(vertical: 15),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
              const SizedBox(height: 10),

              // 3. Widget ElevatedButton para darle funcionalidad botón de cancelar
              ElevatedButton.icon(
                onPressed: () => Navigator.pop(context),
                icon: const Icon(Icons.cancel, color: Colors.white),
                label: const Text('Cancelar', style: TextStyle(fontSize: 18, color: Colors.white)),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.grey,
                  padding: const EdgeInsets.symmetric(vertical: 15),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Helper para construir TextFields con validación y estilo (Requisito 7)
  Widget _buildValidatedTextField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    required String errorMsg,
    bool isPassword = false,
    TextInputType keyboardType = TextInputType.text,
  }) {
    return TextFormField(
      controller: controller,
      obscureText: isPassword,
      keyboardType: keyboardType,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon),
        border: const OutlineInputBorder(borderRadius: BorderRadius.all(Radius.circular(10))),
      ),
      validator: (value) {
        if (value == null || value.isEmpty) {
          return errorMsg;
        }
        return null;
      },
    );
  }
}

// Interfaz de Usuario: Bienvenid@ (WelcomeScreen)
class WelcomeScreen extends StatelessWidget {
  final Usuario user;

  const WelcomeScreen({Key? key, required this.user}) : super(key: key);

  void _logout(BuildContext context) {
    // Regresar a la pantalla de Login y eliminar el historial de navegación
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (context) => LoginScreen()),
      (Route<dynamic> route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Bienvenido'),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
        automaticallyImplyLeading: false, // Ocultar botón de retroceso
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Card(
            elevation: 8,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
            child: Padding(
              padding: const EdgeInsets.all(30.0),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: <Widget>[
                  // Icono del usuario
                  const Icon(
                    Icons.person_pin,
                    size: 100,
                    color: Colors.indigo,
                  ),
                  const SizedBox(height: 20),

                  // Nombre completo del usuario (Requisito 4)
                  Text(
                    user.nombre,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.indigo,
                    ),
                  ),
                  const SizedBox(height: 10),

                  // Información adicional del usuario (Requisito 4)
                  Text(
                    'Login: ${user.login}',
                    style: const TextStyle(fontSize: 16, color: Colors.black54),
                  ),
                  Text(
                    'Correo: ${user.correo}',
                    style: const TextStyle(fontSize: 16, color: Colors.black54),
                  ),
                  const SizedBox(height: 40),

                  // Botón para cerrar sesión
                  ElevatedButton.icon(
                    onPressed: () => _logout(context),
                    icon: const Icon(Icons.logout, color: Colors.white),
                    label: const Text('Cerrar Sesión', style: TextStyle(fontSize: 18, color: Colors.white)),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.redAccent,
                      padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 15),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
