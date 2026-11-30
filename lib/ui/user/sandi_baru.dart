import 'package:curug/ui/user/login_page.dart';
import 'package:flutter/material.dart';

class SandiBaru extends StatefulWidget {
  const SandiBaru({Key? key}) : super(key: key);

  @override
  State<SandiBaru> createState() => _SandiBaruState();
}

class _SandiBaruState extends State<SandiBaru> {
  final _formKey = GlobalKey<FormState>();

  // Penamaan controller sesuai standar dosen (...TextboxController)
  final _sandiBaruTextboxController = TextEditingController();
  final _konfirmasiSandiTextboxController = TextEditingController();

  // State untuk ikon mata masing-masing kolom sandi
  bool _isSandiBaruObscure = true;
  bool _isKonfirmasiSandiObscure = true;

  @override
  void dispose() {
    _sandiBaruTextboxController.dispose();
    _konfirmasiSandiTextboxController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF31582B),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 30.0, vertical: 20.0),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const SizedBox(height: 20),

                // Logo
                Container(
                  height: 180,
                  width: 180,
                  decoration: const BoxDecoration(shape: BoxShape.circle),
                  child: ClipOval(
                    child: Image.asset(
                      'assets/images/logo_curug.png',
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) =>
                          const Icon(Icons.image, color: Colors.white, size: 60),
                    ),
                  ),
                ),
                const SizedBox(height: 20),

                // Judul
                const Text(
                  'WADAYFALL\nBATURRADEN',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontWeight: FontWeight.w700,
                    fontSize: 40,
                    color: Colors.white,
                    letterSpacing: 2,
                    height: 1.5,
                  ),
                ),
                const SizedBox(height: 20),

                // Divider
                const Divider(color: Colors.white, thickness: 1),
                const SizedBox(height: 20),

                // Subjudul
                const Text(
                  'BUAT KATA SANDI BARU',
                  style: TextStyle(
                    fontWeight: FontWeight.w700,
                    fontSize: 20,
                    color: Colors.white,
                    letterSpacing: 1,
                  ),
                ),
                const SizedBox(height: 30),

                // Input Kata Sandi Baru
                const SizedBox(
                  width: 270,
                  child: Text(
                    'Masukkan Kata Sandi Baru',
                    style: TextStyle(color: Colors.white, fontSize: 16),
                  ),
                ),
                const SizedBox(height: 10),
                _sandiBaruTextField(),
                const SizedBox(height: 20),

                // Input Konfirmasi Kata Sandi Baru
                const SizedBox(
                  width: 270,
                  child: Text(
                    'Konfirmasi Kata Sandi Baru',
                    style: TextStyle(color: Colors.white, fontSize: 16),
                  ),
                ),
                const SizedBox(height: 10),
                _konfirmasiSandiTextField(),
                const SizedBox(height: 40),

                // Tombol Konfirmasi
                _buttonKonfirmasi(),
                const SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // Membuat Textbox Kata Sandi Baru (Minimal 8 karakter)
  Widget _sandiBaruTextField() {
    return SizedBox(
      width: 300,
      child: TextFormField(
        controller: _sandiBaruTextboxController,
        keyboardType: TextInputType.text,
        obscureText: _isSandiBaruObscure,
        autovalidateMode: AutovalidateMode.onUserInteraction,
        decoration: _inputDecoration(
          suffixIcon: IconButton(
            icon: Icon(
              _isSandiBaruObscure ? Icons.visibility_off : Icons.visibility,
              color: Colors.grey,
            ),
            onPressed: () {
              setState(() {
                _isSandiBaruObscure = !_isSandiBaruObscure;
              });
            },
          ),
        ),
        validator: (value) {
          if (value!.isEmpty) {
            return "Password baru harus diisi";
          }
          if (value.length < 8) {
            return "Password harus diisi minimal 8 karakter";
          }
          return null;
        },
      ),
    );
  }

  // Membuat Textbox Konfirmasi Kata Sandi Baru
  Widget _konfirmasiSandiTextField() {
    return SizedBox(
      width: 300,
      child: TextFormField(
        controller: _konfirmasiSandiTextboxController,
        keyboardType: TextInputType.text,
        obscureText: _isKonfirmasiSandiObscure,
        autovalidateMode: AutovalidateMode.onUserInteraction,
        decoration: _inputDecoration(
          suffixIcon: IconButton(
            icon: Icon(
              _isKonfirmasiSandiObscure
                  ? Icons.visibility_off
                  : Icons.visibility,
              color: Colors.grey,
            ),
            onPressed: () {
              setState(() {
                _isKonfirmasiSandiObscure = !_isKonfirmasiSandiObscure;
              });
            },
          ),
        ),
        validator: (value) {
          if (value!.isEmpty) {
            return "Konfirmasi password harus diisi";
          }
          if (value != _sandiBaruTextboxController.text) {
            return "Konfirmasi Password tidak sama";
          }
          return null;
        },
      ),
    );
  }

  // Membuat Tombol Konfirmasi
  Widget _buttonKonfirmasi() {
    return SizedBox(
      width: 300,
      height: 50,
      child: ElevatedButton(
        onPressed: () {
          var validate = _formKey.currentState!.validate();
          if (validate) {
            _showSuccessDialog();
          }
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFFCEEEBD),
          foregroundColor: Colors.black,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(40),
          ),
        ),
        child: const Text(
          'Konfirmasi',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }

  // Dekorasi Border Input agar seragam dan error terbaca jelas di background hijau
  InputDecoration _inputDecoration({Widget? suffixIcon}) {
    return InputDecoration(
      filled: true,
      fillColor: Colors.white,
      suffixIcon: suffixIcon,
      errorStyle: const TextStyle(
        color: Color(0xFFFF8A80),
        fontWeight: FontWeight.w500,
      ),
      contentPadding: const EdgeInsets.symmetric(
        vertical: 16,
        horizontal: 20,
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: BorderSide.none,
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: const BorderSide(color: Color(0xFFCEEEBD), width: 1.5),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: const BorderSide(color: Color(0xFFFF8A80), width: 1.5),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: const BorderSide(color: Color(0xFFFF8A80), width: 1.5),
      ),
    );
  }

  // Pop-Up Kata Sandi Berhasil Diperbarui
  void _showSuccessDialog() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) {
        return Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
          backgroundColor: Colors.white,
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: const BoxDecoration(
                    color: Color(0xFF90EE90),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.check,
                    color: Colors.white,
                    size: 40,
                  ),
                ),
                const SizedBox(height: 20),
                const Text(
                  'Kata sandi berhasil diperbarui.',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),
                const SizedBox(height: 12),
                const Text(
                  'Silahkan masuk kembali dengan kata sandi baru anda.',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 20,
                    color: Colors.black,
                    height: 1.5,
                  ),
                ),
                const SizedBox(height: 24),
                SizedBox(
                  width: double.infinity,
                  height: 48,
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.pushAndRemoveUntil(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const Login(),
                        ),
                        (Route<dynamic> route) => false,
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFFCEEEBD),
                      foregroundColor: Colors.black,
                      elevation: 2,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    child: const Text(
                      'Login',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}