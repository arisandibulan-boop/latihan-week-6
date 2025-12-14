import 'package:flutter/material.dart';

class MyLogin extends StatefulWidget {
  const MyLogin({super.key});

  @override
  State<MyLogin> createState() => _MyLoginState();
}

class _MyLoginState extends State<MyLogin> {
  final emailCtrl = TextEditingController();
  final passCtrl = TextEditingController();

  // @override
  // // Dispose controllers saat widget dihapus
  // void dispose() {
  //   emailCtrl.dispose();
  //   passCtrl.dispose();
  //   super.dispose();
  // }

  //Fungsi Private _showSnackBar
  // void _showSnackBar(String message, Color color) {
  //   if (mounted) {
  //     ScaffoldMessenger.of(context).showSnackBar(
  //       SnackBar(
  //         content: Text(message),
  //         backgroundColor: color,
  //         duration: const Duration(seconds: 2),
  //       ),
  //     );
  //   }
  // }

  // // Implementasi fungsi login
  // void _login() {
    // Ambil nilai dari TextEditingController
    // final String email = emailCtrl.text.trim();
    // final String password = passCtrl.text;

    // Validasi input sederhana
    // if (email.isEmpty || password.isEmpty) {
      // Mengganti print() dengan _showSnackBar untuk feedback UI
      // print("Email dan Password tidak boleh kosong.");
      // _showSnackBar("Email dan Password tidak boleh kosong.", Colors.red);

    // } else {
    //   debugPrint("Mencoba login dengan:"); 
    //   debugPrint("Email: $email");
    //   // print("Login berhasil! Email: $email");

      _showSnackBar("Login berhasil! Email: $email", Colors.green);
      // Lanjutkan dengan logika autentikasi Firebase di sini
      
  //   }
  // }

  // // Implementasi build method (Contoh Sederhana)
  // @override
  // Widget build(BuildContext context) {
  //   return Scaffold(
  //     appBar: AppBar(title: const Text('Halaman Login')),
  //     body: Builder(
  //       builder: (BuildContext innerContext) {
  //         return Padding(
  //           padding: const EdgeInsets.all(16.0),
  //           child: Column(
  //             children: <Widget>[
  //               TextField(
  //                 controller: emailCtrl,
  //                 decoration: const InputDecoration(labelText: 'Email'),
  //                 keyboardType: TextInputType.emailAddress,
  //               ),
  //               TextField(
  //                 controller: passCtrl,
  //                 decoration: const InputDecoration(labelText: 'Password'),
  //                 obscureText: true,
  //               ),
  //               const SizedBox(height: 20),
  //               ElevatedButton(
                  // Panggil fungsi _login saat tombol ditekan
                  onPressed: _login,
                  child: const Text('Login'),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}