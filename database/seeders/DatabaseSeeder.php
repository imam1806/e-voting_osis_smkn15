<?php

namespace Database\Seeders;

use App\Models\User;
use App\Models\Candidate;
use Illuminate\Database\Seeder;
use Illuminate\Support\Facades\Hash;
use Illuminate\Support\Facades\File;

class DatabaseSeeder extends Seeder
{
    public function run(): void
    {
        // 1. Buat Akun Admin
        User::updateOrCreate(
            ['nis' => 'admin'],
            [
                'name' => 'Administrator',
                'email' => 'admin@smk15.sch.id',
                'password' => Hash::make('password'),
                'role' => 'admin',
                'has_voted' => false,
            ]
        );

        // 2. Buat Kandidat
        Candidate::create(['nama' => 'Budi Santoso', 'no_urut' => '01', 'visi_misi' => 'Mewujudkan OSIS Disiplin.']);
        Candidate::create(['nama' => 'Siti Aminah', 'no_urut' => '02', 'visi_misi' => 'Sekolah Hijau & Bersih.']);
        Candidate::create(['nama' => 'Rizky Febian', 'no_urut' => '03', 'visi_misi' => 'Meningkatkan Prestasi IT.']);

        // 3. Import Data Siswa (DISESUAIKAN DENGAN FILE ANDA)
        $csvFile = database_path('data/siswa.csv');

        if (!File::exists($csvFile)) {
            $this->command->error("File siswa.csv tidak ditemukan di folder database/data/ !");
            return;
        }

        $file = fopen($csvFile, 'r');
        $this->command->info("Sedang mengimport data siswa...");

        $firstRow = true; // Penanda baris pertama

        // Ubah delimiter jadi titik koma ";"
        while (($data = fgetcsv($file, 2000, ";")) !== FALSE) {
            
            // Skip baris pertama (Judul: Nama Siswa;NISN)
            if ($firstRow) {
                $firstRow = false;
                continue;
            }

            // Pastikan data tidak kosong
            if(empty($data[0]) || empty($data[1])) continue;

            $nama = trim($data[0]); 
            $nisn = trim($data[1]);

            User::create([
                'name' => $nama,
                'nis' => $nisn,
                'password' => Hash::make('smk15'), // Password default
                'role' => 'siswa',
                'has_voted' => false,
            ]);
        }

        fclose($file);
        $this->command->info("Sukses! Data siswa berhasil diimport.");
    }
}