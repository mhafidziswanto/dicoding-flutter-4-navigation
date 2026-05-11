import 'package:flutter/material.dart';

class ListViewSeparatedWidget extends StatelessWidget {
  const ListViewSeparatedWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView.separated(
        itemCount: 50,
        // 1. Membangun konten utama
        itemBuilder: (context, index) => ListTile(
          title: Text("Berita Hari Ini #$index"),
          leading: Icon(Icons.article),
        ),
        // 2. Membangun pemisah di antara item (tapi tidak dipaling atas/bawah)
        separatorBuilder: (context, index) {
          if ((index + 1) % 15 == 0) {
            return Container(
              height: 100,
              color: Colors.amber[100],
              margin: const EdgeInsets.symmetric(vertical: 8),
              child: const Center(
                child: Text(
                  'Iklan Ads banner',
                  style: TextStyle(
                    color: Colors.black54,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            );
          } else {
            return Divider(height: 1, color: Colors.grey[300], indent: 50);
          }
        },
      ),
    );
  }
}