# WA Manager PRO
Dashboard pribadi untuk mencatat nomor WhatsApp, tanggal registrasi, nama, nomor, status, device, tanggal berakhir, filter, pencarian, ekspor CSV, dan pengingat masa berlaku.

## Setup
1. Buat project Supabase.
2. Jalankan `supabase/schema.sql` di SQL Editor.
3. Nonaktifkan public signups di Authentication Settings.
4. Buat akun admin melalui Authentication > Users > Add user. Gunakan password BARU; jangan gunakan password yang pernah dibagikan di chat.
5. Salin Project URL dan Publishable/anon key dari Project Settings > API.
6. Tambahkan environment variables `VITE_SUPABASE_URL` dan `VITE_SUPABASE_ANON_KEY` di hosting.
7. Deploy sebagai Vite app: build `npm run build`, output `dist`.

Jangan pernah memasukkan service_role key atau password admin ke source code/GitHub. Pengingat tampil saat dashboard dibuka; notifikasi browser memerlukan izin dan website tetap terbuka. Tidak ada pengiriman pesan WhatsApp.
