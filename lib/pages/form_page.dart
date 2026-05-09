import 'package:flutter/material.dart';

class FormPage extends StatefulWidget {
  const FormPage({super.key});

  @override
  State<FormPage> createState() => _FormPageState();
}

class _FormPageState extends State<FormPage> {

  final _formKey = GlobalKey<FormState>();

  final TextEditingController namaController =
      TextEditingController();

  final TextEditingController emailController =
      TextEditingController();

  final TextEditingController noHpController =
      TextEditingController();

  String selectedGender = 'Laki-laki';

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: const Color(0xffF4F6FB),

      appBar: AppBar(
        backgroundColor: Colors.deepPurple,
        elevation: 0,
        centerTitle: true,

        title: const Text(
          'Form Mahasiswa',
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),

        child: Form(
          key: _formKey,

          child: Column(
            crossAxisAlignment:
                CrossAxisAlignment.start,

            children: [

              // HEADER CARD
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(25),

                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [
                      Colors.deepPurple,
                      Colors.purple,
                    ],
                  ),

                  borderRadius: BorderRadius.circular(25),

                  boxShadow: [
                    BoxShadow(
                      color: Colors.deepPurple
                          .withOpacity(0.3),
                      blurRadius: 10,
                      offset: const Offset(0, 5),
                    ),
                  ],
                ),

                child: const Column(
                  crossAxisAlignment:
                      CrossAxisAlignment.start,

                  children: [

                    Icon(
                      Icons.person_add_alt_1,
                      color: Colors.white,
                      size: 45,
                    ),

                    SizedBox(height: 15),

                    Text(
                      'Isi Data Diri',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    SizedBox(height: 10),

                    Text(
                      'Silahkan lengkapi form dibawah ini.',
                      style: TextStyle(
                        color: Colors.white70,
                        fontSize: 16,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 30),

              // NAMA
              const Text(
                'Nama Lengkap',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 10),

              TextFormField(
                controller: namaController,

                decoration: InputDecoration(
                  hintText: 'Masukkan nama lengkap',

                  prefixIcon: const Icon(
                    Icons.person,
                  ),

                  filled: true,
                  fillColor: Colors.white,

                  border: OutlineInputBorder(
                    borderRadius:
                        BorderRadius.circular(18),

                    borderSide: BorderSide.none,
                  ),
                ),

                validator: (value) {

                  if (value == null ||
                      value.isEmpty) {

                    return 'Nama tidak boleh kosong';
                  }

                  return null;
                },
              ),

              const SizedBox(height: 25),

              // EMAIL
              const Text(
                'Email',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 10),

              TextFormField(
                controller: emailController,

                decoration: InputDecoration(
                  hintText: 'Masukkan email',

                  prefixIcon: const Icon(
                    Icons.email,
                  ),

                  filled: true,
                  fillColor: Colors.white,

                  border: OutlineInputBorder(
                    borderRadius:
                        BorderRadius.circular(18),

                    borderSide: BorderSide.none,
                  ),
                ),

                validator: (value) {

                  if (value == null ||
                      value.isEmpty) {

                    return 'Email tidak boleh kosong';
                  }

                  if (!value.contains('@')) {

                    return 'Format email tidak valid';
                  }

                  return null;
                },
              ),

              const SizedBox(height: 25),

              // NOMOR HP
              const Text(
                'Nomor HP',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 10),

              TextFormField(
                controller: noHpController,

                keyboardType: TextInputType.phone,

                decoration: InputDecoration(
                  hintText: 'Masukkan nomor HP',

                  prefixIcon: const Icon(
                    Icons.phone,
                  ),

                  filled: true,
                  fillColor: Colors.white,

                  border: OutlineInputBorder(
                    borderRadius:
                        BorderRadius.circular(18),

                    borderSide: BorderSide.none,
                  ),
                ),

                validator: (value) {

                  if (value == null ||
                      value.isEmpty) {

                    return 'Nomor HP tidak boleh kosong';
                  }

                  return null;
                },
              ),

              const SizedBox(height: 25),

              // DROPDOWN
              const Text(
                'Jenis Kelamin',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 10),

              Container(
                padding:
                    const EdgeInsets.symmetric(
                  horizontal: 15,
                ),

                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius:
                      BorderRadius.circular(18),
                ),

                child: DropdownButtonHideUnderline(
                  child: DropdownButton<String>(
                    value: selectedGender,
                    isExpanded: true,

                    items: const [

                      DropdownMenuItem(
                        value: 'Laki-laki',
                        child: Text('Laki-laki'),
                      ),

                      DropdownMenuItem(
                        value: 'Perempuan',
                        child: Text('Perempuan'),
                      ),
                    ],

                    onChanged: (value) {

                      setState(() {
                        selectedGender = value!;
                      });
                    },
                  ),
                ),
              ),

              const SizedBox(height: 35),

              // BUTTON
              SizedBox(
                width: double.infinity,

                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.deepPurple,

                    padding:
                        const EdgeInsets.symmetric(
                      vertical: 18,
                    ),

                    shape: RoundedRectangleBorder(
                      borderRadius:
                          BorderRadius.circular(18),
                    ),
                  ),

                  onPressed: () {

                    if (_formKey.currentState!
                        .validate()) {

                      showDialog(
                        context: context,

                        builder: (context) {

                          return AlertDialog(

                            shape:
                                RoundedRectangleBorder(
                              borderRadius:
                                  BorderRadius.circular(
                                      20),
                            ),

                            title: const Text(
                              'Berhasil Menyimpan Data',
                            ),

                            content: Text(
                              'Data ${namaController.text} berhasil disimpan.',
                            ),

                            actions: [

                              TextButton(
                                onPressed: () {
                                  Navigator.pop(
                                      context);
                                },

                                child: const Text(
                                  'OK',
                                ),
                              ),
                            ],
                          );
                        },
                      );
                    }
                  },

                  child: const Text(
                    'Simpan Data',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}