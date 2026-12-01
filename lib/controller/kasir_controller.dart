  import 'package:flutter/material.dart';
    import 'package:get/get.dart';
    import '../models/kasir_model.dart';

    class KasirController extends GetxController {
      var listMenu = <ProdukModel>[].obs;

      final txtJumlah = TextEditingController(text: '1');
      var subtotal = 0.0.obs;
      var ppn = 0.0.obs;
      var totalBayar = 0.0.obs;
      var sudahDihitung = false.obs;

      @override
      void onInit() {
        super.onInit();
        loadStaticProduk();
      }

      void loadStaticProduk() {
        listMenu.assignAll([
          ProdukModel(
            id: 1,
            namaProduk: "Nasi Goreng Spesial",
            harga: 25000,
            description: "Nasi goreng bumbu rempah dengan telur mata sapi, ayam suwir, dan kerupuk.",
            imageUrl: "https://shared.fastly.steamstatic.com/store_item_assets/steam/apps/730/header.jpg", // atau path asset lokal
          ),
          ProdukModel(
            id: 2,
            namaProduk: "Ayam Bakar Madu",
            harga: 30000,
            description: "Ayam bakar olesan madu murni lengkap dengan sambal terasi dan lalapan.",
            imageUrl: "https://shared.fastly.steamstatic.com/store_item_assets/steam/apps/730/header.jpg",
          ),
          ProdukModel(
            id: 3,
            namaProduk: "Sate Ayam Madura",
            harga: 28000,
            description: "10 tusuk sate ayam daging pilihan dengan siraman bumbu kacang kental.",
            imageUrl: "https://shared.fastly.steamstatic.com/store_item_assets/steam/apps/730/header.jpg",
          ),
          ProdukModel(
            id: 4,
            namaProduk: "Mie Ayam Bakso",
            harga: 20000,
            description: "Mie kenyal dengan topping ayam kecap, sawi hijau, dan 2 butir bakso sapi.",
            imageUrl: "https://shared.fastly.steamstatic.com/store_item_assets/steam/apps/730/header.jpg",
          ),
          ProdukModel(
            id: 5,
            namaProduk: "Es Teh Manis Jumbo",
            harga: 8000,
            description: "Minuman teh melati segar dengan gula asli dan es batu kristal.",
            imageUrl: "https://shared.fastly.steamstatic.com/store_item_assets/steam/apps/730/header.jpg",
          ),
        ]);
      }

      void resetTransaksi() {
        txtJumlah.text = '1';
        subtotal.value = 0.0;
        ppn.value = 0.0;
        totalBayar.value = 0.0;
        sudahDihitung.value = false;
      }

      bool hitungBayar(ProdukModel produk) {
        final jumlah = int.tryParse(txtJumlah.text.trim()) ?? 0;
        
        if (jumlah <= 0) {
          Get.snackbar("Peringatan", "Masukkan jumlah makanan yang valid (minimal 1)");
          return false;
        }
        subtotal.value = (produk.harga * jumlah).toDouble();
        ppn.value = subtotal.value * 0.05; // PPN 5%
        totalBayar.value = subtotal.value + ppn.value;
        sudahDihitung.value = true;
        return true;
      }

      @override
      void onClose() {
        txtJumlah.dispose();
        super.onClose();
      }
    }
