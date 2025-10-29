# cscorner_mobile

## Tugas 6
1. Jelaskan apa itu widget tree pada Flutter dan bagaimana hubungan parent-child (induk-anak) bekerja antar widget.
- ```Widget tree``` adalah representasi semua widget yang menyusun user interface. Parent adalah widget yang menampung widget lain. Child adalah widget yang berada di dalam widget lain
- Hubungan parent-child: Parent bertanggung jawab atas child-nya. Jika terjadi perubahan state (data) di parent, ini  memicu parent dan "anak yang terlibat" (child involved) untuk dibangun ulang (rebuild)

2. Sebutkan semua widget yang kamu gunakan dalam proyek ini dan jelaskan fungsinya.
- ```MaterialApp```: Widget pembungkus utama seluruh aplikasi
- ```Scaffold```: Kerangka dasar halaman
- ```AppBar```: yang ada di bagian atas aplikasi
- ```RichText```: Widget teks yang memberi style berbeda untuk teks
- ```Center```: Widget tata letak yang membuat child-nya berada persis di tengah
- ```Padding```: Widget tata letak yang memberi jarak di sekeliling child-nya
- ```Row```: Widget tata letak yang menyusun children secara horizontal
- ```Expanded```: Widget yang anaknya mengisi semua ruang kosong yang tersedia di Row atau Column
- ```SizedBox```: Kotak kosong yang ga terlihat untuk memberi jarak antar tombol
- ```ElevatedButton.icon```: Tombol persegi panjang dengan ikon dan label
- ```Icon```: Untuk menampilkan ikon
- ```Text```: Untuk menampilkan teks
- ```ScaffoldMessenger``` & ```SnackBar```: Pasangan widget untuk memunculkan notifikasi pop-up dari bawah layar

3. Apa fungsi dari widget MaterialApp? Jelaskan mengapa widget ini sering digunakan sebagai widget root.
- ```MaterialApp``` adalah widget pembungkus utama untuk seluruh aplikasi. ```MaterialApp``` sebagai widget yang dikembalikan oleh MyApp, yang merupakan root dari widget tree
- ```MaterialApp``` sering digunakan sebagai root karena menyediakan semua fungsionalitas inti yang diperlukan aplikasi. Ini termasuk hal-hal seperti navigasi (perpindahan antar halaman), tema (skema warna dan font), dan pengaturan home (halaman pertama yang muncul). Tanpa ```MaterialApp```, widget-widget seperti Scaffold dan AppBar tidak akan berfungsi dengan benar

4. Jelaskan perbedaan antara StatelessWidget dan StatefulWidget. Kapan kamu memilih salah satunya?

    ```StatelessWidget``` 
- Adalah widget yang tidak punya state (data) internal
- Tampilannya hanya berubah jika input data dari parent-nya berubah Begitu dibuat, propertinya bersifat tidak bisa diubah dari dalam
- Contoh: Icon, Text

    ```StatefulWidget```
- Adalah widget yang bisa berubah secara dinamis selama lifetime-nya
- Punya State class yang bertugas menyimpan data (state) internalnya
- Tampilannya berubah jika input data dari parent-nya berubah, atau jika state internal-nya berubah
- Contoh: Counter, checkbox, atau form input teks.

    Kapan memilih salah satunya:
- Pilih ```StatelessWidget``` jika tampilan widget tidak akan pernah berubah setelah dibuat (statis)
- Pilih ```StatefulWidget``` jika perlu memperbarui tampilan widget kapan saja berdasarkan interaksi pengguna atau data baru (dinamis)

5. Apa itu BuildContext dan mengapa penting di Flutter? Bagaimana penggunaannya di metode build?
- ```BuildContext``` adalah lokasi sebuah widget di dalam Widget Tree
- Setiap metode build pasti menerima ```BuildContext context``` sebagai parameter. context ini memberi tahu widget-nya ada di mana
- Penggunaannya untuk mencari widget lain di atasnya. Misalnya, saat memanggil ```Theme.of(context)```, kita sebenarnya memerintahkan Flutter untuk pakai context ini dan cari widget Theme terdekat di atas dan berikan datanya. Begitu juga saat memanggil ```ScaffoldMessenger.of(context)``` untuk menampilkan SnackBar

6. Jelaskan konsep "hot reload" di Flutter dan bagaimana bedanya dengan "hot restart".

    Hot Reload
- Memuat perubahan kode ke VM dan membangun ulang widget tree
- State aplikasi tetap terjaga (tidak hilang)
- Jika sedang mengisi form di halaman ketiga, setelah hot reload, akan tetap di halaman ketiga dan form itu masih terisi

    Hot Restart
- Memuat perubahan kode ke VM, tapi me-restart seluruh aplikasi Flutter
- State aplikasi hilang (hilang)
- Akan kembali ke halaman awal aplikasi, seperti baru membukanya

## Getting Started

This project is a starting point for a Flutter application.

A few resources to get you started if this is your first Flutter project:

- [Lab: Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Cookbook: Useful Flutter samples](https://docs.flutter.dev/cookbook)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.