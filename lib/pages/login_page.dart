// import 'package:flutter/material.dart';

// class Login extends StatefulWidget {
//   const Login({super.key});

//   @override
//   State<Login> createState() => _LoginState();
// }

// class _LoginState extends State<Login> {
//   // Variabel yang hilang (dinyatakan di awal kelas State)
//   bool _isloading = false;
//   String? _eror; // Menggunakan ejaan yang sama dengan yang ada di body

//   // Variabel Controller
//   late TextEditingController emailCtrl;
//   late TextEditingController passwordCtrl;

//   @override
//   void initState() {
//     super.initState();
//     // 1. Inisialisasi kedua Controller di sini
//     emailCtrl = TextEditingController();
//     passwordCtrl = TextEditingController();
//     // Bagian kode di bawah ini ('TextField', 'passwordCtrl.dispose', dll.)
//     // SALAH penempatannya dan telah dihapus dari initState.
//   }

//   // Fungsi yang hilang (ditambahkan)
//   void _login() async {
//     // Simulasi proses loading
//     setState(() {
//       _isloading = true;
//       _eror = null;
//     });

//     // Simulasi penundaan (misalnya, menunggu respons API)
//     await Future.delayed(const Duration(seconds: 2));

//     // Contoh sederhana validasi/error
//     if (emailCtrl.text == 'error@test.com') {
//       setState(() {
//         _eror = 'Email tidak ditemukan.';
//         _isloading = false;
//       });
//       return;
//     }

//     setState(() {
//       _isloading = false;
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(content: Text('Login Berhasil untuk ${emailCtrl.text}')),
//       );
//       // Di sini seharusnya ada navigasi ke halaman berikutnya
//     });
//   }

//   @override
//   void dispose() {
//     // 2. Memanggil dispose untuk kedua Controller di sini
//     emailCtrl.dispose();
//     passwordCtrl.dispose();
//     super.dispose();
//     // Bagian kode 'passwordCtrl.dispose()' dan 'super.dispose()'
//     // dipindah dari initState ke sini, dan ditambahkan 'emailCtrl.dispose()'.
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: const Text('Halaman Login')),
//       body: Padding(
//         padding: const EdgeInsets.all(16.0),
//         child: Column(
//           children: [
//             // TextField Email
//             TextField(
//               controller: emailCtrl,
//               decoration: const InputDecoration(labelText: 'Email'),
//               keyboardType: TextInputType.emailAddress,
//             ),

//             const SizedBox(height: 8), // Tambahkan spasi
//             // TextField Password
//             // 3. Memperbaiki sintaks TextField Password
//             TextField(
//               controller: passwordCtrl,
//               decoration: const InputDecoration(labelText: 'Password'),
//               obscureText: true, // Dipindah ke dalam properti TextField
//             ),

//             const SizedBox(height: 16),

//             // Tampilan Error (jika _eror tidak null)
//             if (_eror != null) ...[
//               Text(_eror!, style: const TextStyle(color: Colors.red)),
//               const SizedBox(height: 8),
//             ],

//             // Tombol Login
//             ElevatedButton(
//               onPressed: _isloading ? null : _login,
//               // Memperbaiki tampilan loading agar tidak terlihat aneh di dalam tombol
//               child: _isloading
//                   ? const SizedBox(
//                       width: 20,
//                       height: 20,
//                       child: CircularProgressIndicator(
//                         strokeWidth: 2,
//                         color: Colors.white,
//                       ),
//                     )
//                   : const Text('Login'),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
