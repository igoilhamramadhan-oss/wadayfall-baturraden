import 'package:curug/ui/user/beranda.dart';
// import 'package:curug/ui/user/brandaigo.dart';
import 'package:curug/ui/user/lupa_sandi.dart';
import 'package:flutter/material.dart';

class Login extends StatefulWidget {
  const Login({Key? key}) : super(key: key);

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  final _formKey = GlobalKey<FormState>();
  bool _isLoading = false;
  bool _isObscure = true;

  final _akunTextboxController = TextEditingController();
  final _SandiTextboxController = TextEditingController();

  @override
  void dispose() {
    _akunTextboxController.dispose();
    _SandiTextboxController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF31582B),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 30.0),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const SizedBox(height: 60),
                _logoHeader(),
                const SizedBox(height: 5),
                _judulHeader(),
                const SizedBox(height: 50),
                _akunTextField(),
                const SizedBox(height: 40),
                _SandiTextField(),
                const SizedBox(height: 10),
                _menuLupaSandi(),
                const SizedBox(height: 40),
                _buttonLogin(),
                const SizedBox(height: 40),
                _buttonGoogle(),
                const SizedBox(height: 40),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // Logo Wadayfall
  Widget _logoHeader() {
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: Container(
        height: 250,
        width: 250,
        decoration: const BoxDecoration(shape: BoxShape.circle),
        child: ClipOval(
          child: Image.asset(
            'assets/images/logo_curug.png',
            fit: BoxFit.contain,
            errorBuilder: (context, error, stackTrace) =>
                const Icon(Icons.error, color: Colors.white),
          ),
        ),
      ),
    );
  }

  // Judul Aplikasi
  Widget _judulHeader() {
    return const Text(
      'WADAYFALL\nBATURRADEN',
      textAlign: TextAlign.center,
      style: TextStyle(
        fontWeight: FontWeight.w700,
        fontSize: 40,
        color: Colors.white,
        letterSpacing: 2,
        height: 1.5,
      ),
    );
  }

  // Membuat Textbox akun (Sesuai standar dosen)
  Widget _akunTextField() {
    return SizedBox(
      width: 350,
      child: TextFormField(
        decoration: _inputDecoration(hintText: 'Akun', radius: 10),
        keyboardType: TextInputType.emailAddress,
        controller: _akunTextboxController,
        autovalidateMode: AutovalidateMode.onUserInteraction,
        validator: (value) {
          if (value!.isEmpty) {
            return "Akun harus diisi";
          }
          Pattern pattern = r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$';
          RegExp regex = RegExp(pattern.toString());
          if (!regex.hasMatch(value)) {
            return "Akun tidak valid";
          }
          return null;
        },
      ),
    );
  }

  // Membuat Textbox Sandi (Minimal 8 karakter)
  Widget _SandiTextField() {
    return SizedBox(
      width: 350,
      child: TextFormField(
        decoration: _inputDecoration(
          hintText: 'Sandi',
          radius: 12,
          suffixIcon: IconButton(
            icon: Icon(
              _isObscure ? Icons.visibility_off : Icons.visibility,
              color: Colors.black87,
            ),
            onPressed: () {
              setState(() {
                _isObscure = !_isObscure;
              });
            },
          ),
        ),
        keyboardType: TextInputType.text,
        obscureText: _isObscure,
        controller: _SandiTextboxController,
        autovalidateMode: AutovalidateMode.onUserInteraction,
        validator: (value) {
          if (value!.isEmpty) {
            return "Sandi harus diisi";
          }
          if (value.length < 8) {
            return "Sandi harus diisi minimal 8 karakter";
          }
          return null;
        },
      ),
    );
  }

  // Tautan Lupa Sandi
  Widget _menuLupaSandi() {
    return Align(
      alignment: Alignment.centerRight,
      child: Padding(
        padding: const EdgeInsets.only(right: 25.0),
        child: GestureDetector(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => LupaSandi()),
            );
          },
          child: const Text(
            'Lupa Sandi?',
            style: TextStyle(
              color: Color(0xFF00EAFF),
              fontWeight: FontWeight.w600,
              fontSize: 14,
            ),
          ),
        ),
      ),
    );
  }

  // Membuat Tombol Login
  Widget _buttonLogin() {
    return SizedBox(
      width: 350,
      height: 60,
      child: ElevatedButton(
        onPressed: () {
          var validate = _formKey.currentState!.validate();
          if (validate) {
            if (!_isLoading) _submit();
          } else {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('Harap isi akun dan kata sandi dengan benar!'),
                backgroundColor: Colors.red,
              ),
            );
          }
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFFCEEEBD),
          foregroundColor: const Color(0xFF31582B),
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(30),
          ),
        ),
        child: const Text(
          'Masuk',
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700),
        ),
      ),
    );
  }

  // Proses Submit & Navigasi ke Beranda
  void _submit() {
    _formKey.currentState!.save();
    setState(() {
      _isLoading = true;
    });

    Navigator.pushAndRemoveUntil( //harusnya pushandRemoveUntil --> ini buat cek2 biar bisa kembali 
      context,
      MaterialPageRoute(builder: (context) => const BerandaPage()),
      (Route<dynamic> route) => false, // kalo udh pushandremoveuntil ini di nyalain
    );
  }

  // Membuat Tombol Login Google
  Widget _buttonGoogle() {
    return SizedBox(
      width: 350,
      height: 60,
      child: ElevatedButton(
        onPressed: () {},
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFFFFFFFF),
          foregroundColor: const Color(0xFF31582B),
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset('assets/images/google_icon.png', width: 20, height: 20),
            const SizedBox(width: 8),
            const Text(
              'Masuk dengan  google',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700),
            ),
          ],
        ),
      ),
    );
  }

  // Dekorasi Input Form
  InputDecoration _inputDecoration({
    required String hintText,
    required double radius,
    Widget? suffixIcon,
  }) {
    return InputDecoration(
      hintText: hintText,
      hintStyle: const TextStyle(color: Colors.black87),
      filled: true,
      fillColor: Colors.white,
      suffixIcon: suffixIcon,
      errorStyle: const TextStyle(
        color: Colors.red,
        fontWeight: FontWeight.w500,
      ),
      contentPadding: const EdgeInsets.symmetric(vertical: 16, horizontal: 20),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(radius),
        borderSide: BorderSide.none,
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(radius),
        borderSide: const BorderSide(color: Colors.lightGreenAccent, width: 1),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(radius),
        borderSide: const BorderSide(color: Colors.red, width: 1),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(radius),
        borderSide: const BorderSide(color: Colors.red, width: 1),
      ),
    );
  }
}
