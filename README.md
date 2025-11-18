# cscorner_mobile

## Tugas 9
1. **Jelaskan mengapa kita perlu membuat model Dart saat mengambil/mengirim data JSON? Apa konsekuensinya jika langsung memetakan Map<String, dynamic> tanpa model (terkait validasi tipe, null-safety, maintainability)?**

    Kalau pakai Model;
    1. Tipe datanya jelas. jika field price itu angka harus diisi angka
    2. Kalau kodenya product.name dan salah ketik jadi product.nmae, kodenya akan merah di editor jadi sadar duluan sebelum di-run
    3. Kode lebih rapi dam maintainability

    Kalau pakai Map, kodenya rawan error karena key-nya manual (contoh: data['nama_barang']) kalau jadi data['nama_brang'] kodenya ga merah dan pas di-run akan crash/ datanya kosong. 

2. **Apa fungsi package http dan CookieRequest dalam tugas ini? Jelaskan perbedaan peran http vs CookieRequest.**

    http: Untuk connect ke internet, bisa POST atau GET. Tapi, setiap habis request, http akan lupa terkait request tersebut. Misal dipakai buat login, saat pindah halaman, dia lupa kalau sebelumnya udah login

    CookieRequest: Library pbp_django_auth yang sama seperti http tapi punya memori. CookieRequest bisa nyimpan Cookie dari Django setelah user login. Jadi, kalau ada request lain, akan otomatid bawa Cookie agar Django tahu bahwa user sudah login

3. **Jelaskan mengapa instance CookieRequest perlu untuk dibagikan ke semua komponen di aplikasi Flutter.**

    Untuk menjaga status login (sesi) agar tidak hilang saat pindah halaman. Saat berhasil login, Django memberikan data cookies/session ID ke aplikasi Flutter. Data ini disimpan di dalam CookieRequest. Dengan CookieRequest di main.dart menggunakan Provider, maka hanya ada satu objek CookieRequest yang dipakai oleh seluruh aplikasi. Jadi, data cookies yang didapat saat login bisa terus dipakai di halaman Home, List Produk, hingga Logout

4. **Jelaskan konfigurasi konektivitas yang diperlukan agar Flutter dapat berkomunikasi dengan Django. Mengapa kita perlu menambahkan 10.0.2.2 pada ALLOWED_HOSTS, mengaktifkan CORS dan pengaturan SameSite/cookie, dan menambahkan izin akses internet di Android? Apa yang akan terjadi jika konfigurasi tersebut tidak dilakukan dengan benar?**

    10.0.2.2 di ALLOWED_HOSTS: Untuk mengakses server di komputer host (laptop). Saat aplikasi Flutter mengirim request ke Django, header HTTP Host adalah 10.0.2.2

    CORS & SameSite: Kalau ada aplikasi (Flutter) mau minta data ke server (Django) yang beda alamat, biasanya diblokir. CORS diaktifin biar Django mengizinkan aplikasi untuk mengakses data

    Izin Internet Android: Aplikasi tidak bisa asal connect internet tanpa izin. Jadi perlu uses-permission INTERNET di AndroidManifest.xml.

5. **Jelaskan mekanisme pengiriman data mulai dari input hingga dapat ditampilkan pada Flutter.**

    1. Input dari user mengisi data di Form Flutter
    2. Convert data diubah jadi format JSON, misal saat klik tombol save
    3. Flutter mengirim (POST) JSON ke Django lewat URL, misal create-flutter/
    4. Django menerima dan disimpan datanya ke Database.
    5. User pindah ke halaman List. Flutter meminta data terbaru ke Django (GET)
    6. Django memberi data JSON -> Flutter ubah JSON jadi Object (Model) -> ditampilkan di layar dalam bentuk GridView atau Card.

6. **Jelaskan mekanisme autentikasi dari login, register, hingga logout. Mulai dari input data akun pada Flutter ke Django hingga selesainya proses autentikasi oleh Django dan tampilnya menu pada Flutter.**

    1. Login: username & password di Flutter dikirim ke Django.
    2. Django cek di database. Kalau cocok, Django membuat "Session ID" (Cookie) dan dikirim lagi ke Flutter
    3. Simpan: CookieRequest di Flutter menyimpan cookie. Simpan info user di AuthProvider agar aplikasi tahu siapa yang sedang login.4.4. Karena sudah ada cookie, user bisa mengakses halaman yang butuh login.
    5. Logout: Django menghapus sesi di server -> Flutter juga menghapus data cookie dan nama user di HP -> Kembali ke halaman login

7. **Jelaskan bagaimana cara kamu mengimplementasikan checklist di atas secara step-by-step! (bukan hanya sekadar mengikuti tutorial).**

    1. Bikin app authentication, install cors-headers, atur settings.py biar bisa diakses emulator, dan bikin fungsi View buat Login, Register, dan Logout yang return JSON
    2. Tambahin library provider dan pbp_django_auth. Terus setting AndroidManifest
    3. Bikin model dengan ambil data JSON terus masukin ke Quicktype biar jadi file Dart (product.dart). Dibenerin dikit biar aman kalau ada data kosong (null safety).
    4. Bikin auth_provider.dart buat menyimpan data yang lagi login biar mudah diakses di mana aja
    5. Bikin halaman Login dan Register. Disambungin tombolnya pake request.postJson ke URL Django
    6. Bikin halaman ProductList buat menampilkan semua barang. Terus bikin ProductDetail buat melihat info lengkap produk
    7. Halaman ProductForm yang udah ada aku edit biar pas tombol Save dipencet, dia beneran ngirim data ke Django, bukan cuma pop-up
    8. Bikin halaman yang cuma nampilin produk punya user yang lagi login, pakai filter di Flutter (.where()).


## Tugas 8
1. Jelaskan perbedaan antara Navigator.push() dan Navigator.pushReplacement() pada Flutter. Dalam kasus apa sebaiknya masing-masing digunakan pada aplikasi Football Shop kamu?

    ````Navigator.push()``` itu saat klik link dan buka tab baru, tab lama masih ada di belakangnya. Kasusnya: di halaman home dan saat klik tombol "Create Product" itu pakai ```push()``` biar halaman add product muncul diatas halaman home. setelah submit form, itu bakal balik ke halaman home

    ```Navigator.pushReplacement()``` itu saat klik link tapi tab yang sekarang ditutup dan diganti tab baru, jadi ga bisa balik ke halaman lama. Kasusnya: di drawer, kalo lagi di halaman add product terus klik "Home" di drawer itu pakai ```pushReplacement()``` biar pindah ke halaman home, bukan numpuk halaman home diatas halaman add product
`
2. Bagaimana kamu memanfaatkan hierarchy widget seperti Scaffold, AppBar, dan Drawer untuk membangun struktur halaman yang konsisten di seluruh aplikasi?

    Daripada tiap halaman baru seperti menu.dart dan product_form.dart bikin lagi dari nol, tinggal panggil ```Scaffold```.

    Di menu.dart, panggil ```Scaffold(appBar: ..., drawer: LeftDrawer(), body: ...)```

    Di product_form.dart, panggil ```Scaffold(appBar: ..., drawer: LeftDrawer(), body: ...)```

    Jadinya, semua halaman di aplikasi otomatis punya AppBar dan Drawer yang sama jadinya aplikasi terlihat rapi

3. Dalam konteks desain antarmuka, apa kelebihan menggunakan layout widget seperti Padding, SingleChildScrollView, dan ListView saat menampilkan elemen-elemen form? Berikan contoh penggunaannya dari aplikasi kamu.

    Padding:
    - Kelebihan: kasih jarak antar text field satu sama lain
    - Contoh: di product_form.dart, tiap ```TextFormField``` dan ```DropdownButtonFormField``` pakai ```Padding(padding: const EdgeInsets.symmetric(vertical: 8.0), ...)``` yang artinya beri jarak vertikal 8 poin di atas dan bawah tiap elemen form

    SingleChildScrollView:
    - Kelebihan: Jika isi halaman kepanjangan, halamannya otomatis bisa di scroll ke atas dan ke bawah
    - Contoh: semua Column yang berisi form itu pakai SingleChildScrollView. Jadi ga ada error overflow

    ListView:
    - Kelebihan: Mirip SingleChildScrollView, tapi lebih efisien buat data yang banyak dan berulang
    - Contoh: di left_drawer.dart, pakai ListView bikin menu-menu otomatis bisa di scroll. karena bisa jadi bakal ada belasan menu di drawer tersebut

4. Bagaimana kamu menyesuaikan warna tema agar aplikasi Football Shop memiliki identitas visual yang konsisten dengan brand toko?

    Warna diatur secara terpusat di main.dart. Jadi, aku tentuin dulu warna di main.dart yaitu      ```pastelBlue``` dan ```pastelRed```. Lalu, setting ```ThemeData``` dan ```appBarTheme```. Di file dart lain, hapus kode warna yang spesifik dan biarin widget ngikutin ```ThemeData```

## Tugas 7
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