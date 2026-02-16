import 'package:flutter/material.dart';
import 'package:project_pertama/model/produk_model.dart';
import 'package:project_pertama/service/api_service.dart';
import 'package:project_pertama/ui/produk_form.dart';
import 'package:project_pertama/ui/produk_detail.dart';

class ProdukPage extends StatefulWidget {
  const ProdukPage({super.key});

  @override
  State<ProdukPage> createState() => _ProdukPageState();
}

class _ProdukPageState extends State<ProdukPage> {
  // Future untuk menyimpan data produk dari API
  late Future<List<Produk>> _futureProducts;

  @override
  void initState() {
    super.initState();
    _futureProducts = ApiService.getProducts();
  }

  // Method untuk refresh data
  void _refreshData() {
    setState(() {
      _futureProducts = ApiService.getProducts();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Data Produk'),
        backgroundColor: const Color(0xFF0056D2),
        foregroundColor: Colors.white,
        elevation: 0,
        actions: [
          IconButton(icon: const Icon(Icons.refresh), onPressed: _refreshData),
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: () async {
              // Buka form tambah produk, lalu refresh jika kembali
              final result = await Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const ProdukForm()),
              );
              if (result == true) {
                _refreshData();
              }
            },
          ),
        ],
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFF0056D2), Color(0xFFF2F6FF)],
          ),
        ),
        child: FutureBuilder<List<Produk>>(
          future: _futureProducts,
          builder: (context, snapshot) {
            // State: Loading
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(
                child: CircularProgressIndicator(color: Colors.white),
              );
            }

            // State: Error
            if (snapshot.hasError) {
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(
                      Icons.error_outline,
                      size: 60,
                      color: Colors.white70,
                    ),
                    const SizedBox(height: 16),
                    Text(
                      'Gagal memuat data.\n${snapshot.error}',
                      textAlign: TextAlign.center,
                      style: const TextStyle(color: Colors.white70),
                    ),
                    const SizedBox(height: 16),
                    ElevatedButton(
                      onPressed: _refreshData,
                      child: const Text('Coba Lagi'),
                    ),
                  ],
                ),
              );
            }

            // State: Data kosong
            final products = snapshot.data ?? [];
            if (products.isEmpty) {
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.inbox, size: 60, color: Colors.white70),
                    const SizedBox(height: 16),
                    const Text(
                      'Belum ada produk.',
                      style: TextStyle(color: Colors.white70, fontSize: 16),
                    ),
                    const SizedBox(height: 16),
                    ElevatedButton.icon(
                      onPressed: () async {
                        final result = await Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const ProdukForm(),
                          ),
                        );
                        if (result == true) _refreshData();
                      },
                      icon: const Icon(Icons.add),
                      label: const Text('Tambah Produk'),
                    ),
                  ],
                ),
              );
            }

            // State: Data berhasil dimuat
            return RefreshIndicator(
              onRefresh: () async => _refreshData(),
              child: ListView.builder(
                padding: const EdgeInsets.all(16.0),
                itemCount: products.length,
                itemBuilder: (context, index) {
                  return ItemProduk(
                    produk: products[index],
                    onRefresh: _refreshData,
                  );
                },
              ),
            );
          },
        ),
      ),
    );
  }
}

// ============================================================
// Widget Item Produk (Card di dalam list)
// ============================================================
class ItemProduk extends StatelessWidget {
  final Produk produk;
  final VoidCallback onRefresh;

  const ItemProduk({super.key, required this.produk, required this.onRefresh});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () async {
        // Buka detail, lalu refresh list jika ada perubahan
        final result = await Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => ProdukDetail(produk: produk)),
        );
        if (result == true) {
          onRefresh();
        }
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 12.0),
        padding: const EdgeInsets.all(12.0),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(10.0),
          boxShadow: [
            BoxShadow(
              // ignore: deprecated_member_use
              color: Colors.black.withOpacity(0.1),
              spreadRadius: 1,
              blurRadius: 5,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Row(
          children: [
            // Icon placeholder
            Container(
              width: 60,
              height: 60,
              decoration: BoxDecoration(
                color: Colors.blue[50],
                borderRadius: BorderRadius.circular(8.0),
              ),
              child: const Icon(Icons.inventory_2, color: Colors.blue),
            ),
            const SizedBox(width: 16),

            // Info produk
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    produk.namaProduk ?? '-',
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16.0,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Stok: ${produk.stok ?? 0}',
                    style: TextStyle(color: Colors.grey[600], fontSize: 12.0),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Rp ${produk.harga ?? 0}',
                    style: const TextStyle(
                      color: Colors.green,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),

            const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey),
          ],
        ),
      ),
    );
  }
}
