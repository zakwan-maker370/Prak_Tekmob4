import 'package:flutter/material.dart';
import '../models/product_model.dart';
import '../services/api_services.dart';

class ApiPage extends StatelessWidget {
  const ApiPage({super.key});

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: const Color(0xffF4F6FB),

      appBar: AppBar(
        backgroundColor: Colors.deepPurple,
        elevation: 0,
        title: const Text(
          'Data Produk',
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      body: FutureBuilder<List<ProductModel>>(
        future: ApiService.fetchProducts(),

        builder: (context, snapshot) {

          // LOADING
          if (snapshot.connectionState ==
              ConnectionState.waiting) {

            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          // ERROR
          if (snapshot.hasError) {

            return Center(
              child: Text(
                'Error: ${snapshot.error}',
                style: const TextStyle(
                  fontSize: 16,
                ),
              ),
            );
          }

          // DATA KOSONG
          if (!snapshot.hasData ||
              snapshot.data!.isEmpty) {

            return const Center(
              child: Text(
                'Data kosong',
                style: TextStyle(
                  fontSize: 18,
                ),
              ),
            );
          }

          final products = snapshot.data!;

          return ListView.builder(
            padding: const EdgeInsets.all(15),

            itemCount: products.length,

            itemBuilder: (context, index) {

              final product = products[index];

              return Container(
                margin: const EdgeInsets.only(bottom: 20),

                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(22),

                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.withOpacity(0.15),
                      blurRadius: 10,
                      offset: const Offset(0, 5),
                    ),
                  ],
                ),

                child: Column(
                  crossAxisAlignment:
                      CrossAxisAlignment.start,

                  children: [

                    // FOTO PRODUK
                    ClipRRect(
                      borderRadius: const BorderRadius.only(
                        topLeft: Radius.circular(22),
                        topRight: Radius.circular(22),
                      ),

                      child: Image.network(
                        product.gambar,
                        height: 220,
                        width: double.infinity,
                        fit: BoxFit.cover,

                        // JIKA GAMBAR ERROR
                        errorBuilder: (
                          context,
                          error,
                          stackTrace,
                        ) {

                          return Container(
                            height: 220,
                            width: double.infinity,
                            color: Colors.grey[300],

                            child: const Center(
                              child: Icon(
                                Icons.broken_image,
                                size: 60,
                                color: Colors.grey,
                              ),
                            ),
                          );
                        },
                      ),
                    ),

                    Padding(
                      padding: const EdgeInsets.all(18),

                      child: Column(
                        crossAxisAlignment:
                            CrossAxisAlignment.start,

                        children: [

                          // NAMA PRODUK
                          Text(
                            product.nama,
                            style: const TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                            ),
                          ),

                          const SizedBox(height: 12),

                          // HARGA
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 14,
                              vertical: 8,
                            ),

                            decoration: BoxDecoration(
                              color: Colors.green
                                  .withOpacity(0.1),

                              borderRadius:
                                  BorderRadius.circular(12),
                            ),

                            child: Row(
                              mainAxisSize:
                                  MainAxisSize.min,

                              children: [

                                Text(
                                  product.harga,
                                  style: const TextStyle(
                                    fontSize: 18,
                                    color: Colors.green,
                                    fontWeight:
                                        FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ),

                          const SizedBox(height: 15),

                          // BUTTON DETAIL
                          SizedBox(
                            width: double.infinity,

                            child: ElevatedButton.icon(
                              style:
                                  ElevatedButton.styleFrom(
                                backgroundColor:
                                    Colors.deepPurple,

                                padding:
                                    const EdgeInsets.symmetric(
                                  vertical: 14,
                                ),

                                shape:
                                    RoundedRectangleBorder(
                                  borderRadius:
                                      BorderRadius.circular(
                                          15),
                                ),
                              ),

                              onPressed: () {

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

                                      title: Text(
                                        product.nama,
                                      ),

                                      content: Text(
                                        'Rp ${product.harga}',
                                      ),

                                      actions: [

                                        TextButton(
                                          onPressed: () {
                                            Navigator.pop(
                                                context);
                                          },

                                          child: const Text(
                                            'Tutup',
                                          ),
                                        ),
                                      ],
                                    );
                                  },
                                );
                              },

                              icon: const Icon(
                                Icons.visibility,
                                color: Colors.white,
                              ),

                              label: const Text(
                                'Lihat Detail',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 16,
                                  fontWeight:
                                      FontWeight.bold,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              );
            },
          );
        },
      ),
    );
  }
}